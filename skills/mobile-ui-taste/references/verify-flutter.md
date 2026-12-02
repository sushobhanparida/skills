# Flutter render, compare, fix

Generate `lib/theme.dart` from the complete [Flutter token template](tokens-flutter.md), then copy [snapshot_harness.dart](../assets/flutter/snapshot_harness.dart) and [example_snapshot_test.dart](../assets/flutter/example_snapshot_test.dart) to `test/ui_snapshots/` in the app. The example imports that generated theme by relative path and contains the full Pulse showcase fixture. The base harness requires only SDK `flutter_test`; it imports no app theme and accepts `theme:`. In existing apps, import production widgets/theme owners rather than duplicate the example fixture. Tested here on Windows with Flutter 3.41.7 / Dart 3.11.5; [Pulse proof](../examples/worked-example.md).

Fetch real fonts as in [fonts setup](../assets/flutter/fonts/README.md). Add to the existing pubspec `flutter:` section, preserving existing assets:

```yaml
flutter:
  uses-material-design: true
  fonts:
    - family: Inter
      fonts:
        - asset: test/fonts/Inter-Regular.ttf
          weight: 400
        - asset: test/fonts/Inter-Medium.ttf
          weight: 500
        - asset: test/fonts/Inter-SemiBold.ttf
          weight: 600
        - asset: test/fonts/Inter-Bold.ttf
          weight: 700
```

Call `TestWidgetsFlutterBinding.ensureInitialized()` in main and `setUp(() async => loadAppFonts())` before testWidgets. It reads FontManifest.json and registers all families, including MaterialIcons and package icons. In the sample this produces actual text and icon glyphs. Run:

```sh
flutter pub get
flutter test test/ui_snapshots --reporter expanded
```

Default capture is 393×852 logical pixels at 2x, hence 786×1704 PNGs under `build/ui_snapshots/`. Open every PNG with an image viewer. Print and report the actual absolute paths. The helper writes evidence; a passing widget test does **not** assert similarity.

## Optional google_fonts offline adapter

If production uses `GoogleFonts.inter`, retain the base harness and add these imports/setup to your test. Pin the package in pubspec/lockfile; this `src` dependency is intentionally isolated and may break on upgrade. Tested here with google_fonts 8.2.1, offline fetching disabled, actual 400/600 fonts and pendingFonts awaited.

```dart
import 'package:google_fonts/google_fonts.dart';
// ignore: implementation_imports
import 'package:google_fonts/src/google_fonts_base.dart' as gf;

const files = {
  'google_fonts/Inter-Regular.ttf': 'Inter-Regular.ttf',
  'google_fonts/Inter-SemiBold.ttf': 'Inter-SemiBold.ttf',
};
// In setUp, before building any GoogleFonts styles:
// GoogleFonts.config.allowRuntimeFetching = false;
// gf.assetManifest = SnapshotFontManifest(files);
// await loadAppFonts(googleFontFiles: files, fontsDir: 'test/fonts');
// Preload every used style in this same setUp (outside fake async):
// GoogleFonts.inter();
// GoogleFonts.inter(fontWeight: FontWeight.w600);
// await GoogleFonts.pendingFonts();
```

The harness mocks `flutter/assets` to serve map entries from disk and all other assets from `build/unit_test_assets`. Replacing google_fonts' assetManifest tells the package those disk fonts exist as assets; mocking the channel alone is insufficient. Preload every family/weight/style before testWidgets: awaiting pendingFonts after a load has already started in fake async can hang because the originating Future needs that zone to advance. For dynamically discovered styles, initiate and await them inside runAsync before pumping the widget. Restore any preexisting custom asset handler when integrating with a suite that owns one; this helper clears its own handler in teardown. Avoid concurrent mutation of global google_fonts configuration within a test isolate. Use the app's real weights, not nearest-weight stand-ins. Missing fonts should fail, not access the network.

## Acceptance loop

1. Identify the closest existing twin screen/component using find-the-twin; record its rule IDs, state, route, commit and source. Capture it with the same size, density, text scale, locale, theme and content. A gallery image can establish direction, but is not a same-app regression baseline.
2. Capture the changed production widget in idle, filled, selected, loading, error and disabled states as relevant. `open:` presents an overlay synchronously; don't await its dismissal. `interact:` enters text/taps/scrolls. Use explicit test fixtures.
3. Open twin and candidate side by side, then overlay at 50% opacity or create a difference image in your image tool. Inspect header style, row height, horizontal/vertical padding, corner radii, orphan wraps, clipped text, invented elements, and visual hierarchy. Check typography weight, icon family, surface roles and primary action placement. Log each mismatch with rule, owner and correction. Pixel thresholds must be accepted project values, never fabricated universal cutoffs.
4. Fix the shared owner/theme, rerender affected states, and reopen PNGs. Keep before/after evidence when a correction is material. Only approve a baseline after visual review; never update a golden just to make tests green. If a golden already exists, use `matchesGoldenFile` as an additional regression assertion.
5. Report paths, compared twin, viewport, themes/states inspected, deviations fixed and specific unverified coverage. Require enlarged text, dark mode and long labels in real-app work. The shipped Pulse proof covers light normal text only.

## Caveats

- `Image.file` decoding can hang under fake async. Read/precache the actual fixture in `tester.runAsync`, pump again, then assert the image is present; use a controlled asset/MemoryImage fixture when appropriate. A blank picture is not a verified image state.
- Font I/O and `RepaintBoundary.toImage` need real async. Await fonts explicitly, repaint, then capture; do not rely on an arbitrary sleep. Check the PNG for boxes and missing icons.
- Indeterminate spinners, repeating controllers and blinking caret can prevent pumpAndSettle. Inject a deterministic clock/state or pump a specified documented duration, and dismiss focus before a settled capture. The helper targets settled states, not perpetual animation.
- The boundary wraps MaterialApp so navigator overlays and scrims are included. This synthetic host has no physical device cutout, keyboard, system bars or native platform views; validate safe areas/IME/platform content with integration captures separately.
- Static PNGs cannot prove motion, gesture cancellation, predictive back, accessibility focus or haptics. Record intermediate/interrupted/reversed transitions and test hardware before claiming those passes. Keep reduced motion feedback visible.
