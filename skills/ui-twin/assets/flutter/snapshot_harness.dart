// Copy into test/ui_snapshots/. Requires only Flutter and flutter_test.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Optional google_fonts adapter: assign this to its internal assetManifest.
/// See verify-flutter.md. Keep the adapter version-pinned: it uses a src API.
class SnapshotFontManifest implements AssetManifest {
  SnapshotFontManifest(this.files);
  final Map<String, String> files;
  @override
  List<String> listAssets() => files.keys.toList();
  @override
  List<AssetMetadata>? getAssetVariants(String key) => null;
}

/// Register bundled families (including icon fonts) and serve optional offline
/// google_fonts assets. Call in setUp, outside testWidgets' fake async zone.
/// Keys are e.g. google_fonts/Inter-SemiBold.ttf; values are local file names.
/// Do not substitute weights: missing weights should be discovered by review.
Future<void> loadAppFonts({
  Map<String, String> googleFontFiles = const {},
  String fontsDir = 'test/fonts',
}) async {
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  messenger.setMockMessageHandler('flutter/assets', (message) async {
    if (message == null) return null;
    final key = utf8.decode(
      message.buffer.asUint8List(message.offsetInBytes, message.lengthInBytes),
    );
    final local = googleFontFiles[key];
    final file = File(
      local == null ? 'build/unit_test_assets/$key' : '$fontsDir/$local',
    );
    if (!file.existsSync()) return null;
    return ByteData.sublistView(await file.readAsBytes());
  });
  // Each test installs its own handler. No global loaded flag: test bindings
  // reset mocks, and separate suites can have different manifests.
  addTearDown(() => messenger.setMockMessageHandler('flutter/assets', null));
  rootBundle.evict('FontManifest.json');
  final manifest =
      jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final entry in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(entry['family'] as String);
    for (final font in (entry['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
}

/// Render the whole navigator, including overlays, at a logical phone size.
/// [open] must launch synchronously; do not await a sheet's dismissal Future.
/// [interact] can enter text, tap controls, or scroll before the settled capture.
/// Returns a PNG path; this is a capture helper, not a visual assertion.
Future<String> snapshot(
  WidgetTester tester,
  String name, {
  required void Function(BuildContext context) open,
  Future<void> Function(WidgetTester tester)? interact,
  Widget? background,
  ThemeData? theme,
  Size size = const Size(393, 852),
  double pixelRatio = 2,
}) async {
  if (!RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(name)) {
    throw ArgumentError.value(name, 'name', 'Use a plain file stem');
  }
  if (size.isEmpty || pixelRatio <= 0 || !pixelRatio.isFinite) {
    throw ArgumentError('Use a positive size and finite positive pixelRatio');
  }
  tester.view.physicalSize = size * pixelRatio;
  tester.view.devicePixelRatio = pixelRatio;
  addTearDown(tester.view.reset);
  final key = GlobalKey();
  BuildContext? hostContext;
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: theme,
        home: Builder(
          builder: (context) {
            hostContext = context;
            return Scaffold(body: background ?? const SizedBox.expand());
          },
        ),
      ),
    ),
  );
  open(hostContext!);
  await tester.pumpAndSettle();
  // Real I/O/font decoding must finish outside fake async. Preload all used
  // google_fonts styles and await pendingFonts in setUp; see verify-flutter.md.
  if (interact != null) await interact(tester);
  await tester.pumpAndSettle();
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final path = 'build/ui_snapshots/$name.png';
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    try {
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      await Directory('build/ui_snapshots').create(recursive: true);
      await File(path).writeAsBytes(
        bytes!.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
      );
    } finally {
      image.dispose();
    }
  });
  return path;
}
