# Flutter theme code

Read existing theme owners first: code tokens win over gallery guesses. Record each generated role and its DESIGN.md rule; change the existing owner rather than introduce a parallel palette. Values below belong to the invented Pulse example, not universal defaults. Save the complete template as `lib/theme.dart` and register Inter in pubspec.yaml.

```dart
import 'dart:ui' show lerpDouble;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

enum Personality { calm, snappy, playful, nativeIos, material3 }

@immutable
class UiTokens extends ThemeExtension<UiTokens> {
  const UiTokens({required this.muted, this.space = 8, this.radius = 20,
    this.personality = Personality.snappy});
  final Color muted;
  final double space, radius;
  final Personality personality;
  // micro / short / medium / long, milliseconds; m=1, k, damping ratio.
  static const profiles = [
    [120, 200, 320, 450, 225.0, 1.0],
    [80, 140, 220, 300, 625.0, 0.9],
    [120, 200, 320, 500, 400.0, 0.65],
    [100, 180, 300, 500, 157.913670417, 1.0],
    [100, 200, 300, 500, 700.0, 0.9],
  ];
  Duration duration(int tier, {bool reduced = false}) => Duration(
    milliseconds: reduced ? 0 : profiles[personality.index][tier].toInt());
  SpringDescription get spring => SpringDescription.withDampingRatio(
    mass: 1, stiffness: profiles[personality.index][4].toDouble(),
    ratio: profiles[personality.index][5].toDouble());
  Curve get entry => switch (personality) {
    Personality.calm => const Cubic(0.2, 0, 0, 1),
    Personality.snappy || Personality.playful => const Cubic(0.23, 1, 0.32, 1),
    Personality.nativeIos => const Cubic(0.32, 0.72, 0, 1),
    Personality.material3 => const Cubic(0.1, 0.7, 0.1, 1),
  };
  @override
  UiTokens copyWith({Color? muted, double? space, double? radius,
    Personality? personality}) => UiTokens(muted: muted ?? this.muted,
      space: space ?? this.space, radius: radius ?? this.radius,
      personality: personality ?? this.personality);
  @override
  UiTokens lerp(covariant UiTokens? other, double t) => other == null ? this
    : UiTokens(muted: Color.lerp(muted, other.muted, t)!,
      space: lerpDouble(space, other.space, t)!,
      radius: lerpDouble(radius, other.radius, t)!,
      personality: t < .5 ? personality : other.personality);
}

ThemeData pulseTheme({bool dark = false,
  Personality personality = Personality.snappy}) {
  final scheme = ColorScheme.fromSeed(seedColor: const Color(0xff436850),
    brightness: dark ? Brightness.dark : Brightness.light);
  return ThemeData(useMaterial3: true, colorScheme: scheme, fontFamily: 'Inter',
    scaffoldBackgroundColor: dark ? const Color(0xff151c17) : const Color(0xfff5f6f0),
    extensions: [UiTokens(muted: scheme.onSurfaceVariant, personality: personality)],
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 24, height: 1.25, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(fontSize: 14, height: 1.5)),
    bottomSheetTheme: BottomSheetThemeData(backgroundColor: scheme.surface,
      shape: const RoundedRectangleBorder(borderRadius:
        BorderRadius.vertical(top: Radius.circular(20)))),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
      minimumSize: const Size(48, 48), shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12)))),
  );
}
```

Use `Theme.of(context).extension<UiTokens>()!` in shared components; use `space * 3` for a 24-unit inset, `radius` for the sheet, `muted` for supporting text. Put app-specific colour roles in the same extension when ColorScheme has no semantic equivalent. Use `MaterialApp(theme: pulseTheme(), darkTheme: pulseTheme(dark: true), themeMode: ThemeMode.system)` and verify both independently.

Use `duration(2)` plus `entry` for a custom sheet's open and `duration(1)` for close. For gesture settlement feed `spring` to `SpringSimulation` and an `AnimationController.unbounded().animateWith(...)`; pass measured release velocity in the same coordinate units. Physics does not end at the tween duration. Use nonovershooting tween opacity. Prefer platform sheet/navigation owners, especially native-ios and material-3. Material custom compatibility open/close is 400/200 ms with Cubic(.1,.7,.1,1)/Cubic(.3,0,.8,.2); the general medium token remains 300 ms.

Branch on `MediaQuery.disableAnimationsOf(context)`: immediately update layout, omit scale/stagger, optionally fade for 80 ms (snappy), 100 ms (others). Keep feedback and focus. The five profiles are proposed mappings from [the research](../research/motion-interaction-notes.md); native-ios physics is a derived equivalent, not a replacement for native navigation. Inspect transition frames and interruption on a device; endpoint PNGs only validate appearance.
