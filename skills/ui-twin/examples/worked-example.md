# Pulse: gallery to real Flutter PNGs

Pulse is an invented habit tracker. This example was built and rendered on Windows on 2026-12-02, using Flutter **3.41.7**, Dart **3.11.5**, Inter **5.3.0**, and the harness shipped with this skill. All inspiration images are original programmatic placeholders. No real app screenshots, private app code or font binaries are included.

![Six invented Pulse gallery images](img/pulse-gallery.png)

## 1. Make a disposable app and gallery

Outside this repository, run `flutter create --platforms=android --project-name pulse_sample <your-projects>/pulse_sample`. The app, downloaded fonts, `.design/gallery/`, extracted documents and build output stay there. Only the walkthrough and three small evidence PNGs belong in this skill.

I generated six 393×852 PNGs with Pillow 13.0.0 and real Inter fonts. Each has a pale canvas, compact 24-unit title, 24-unit content inset, three quiet habit cards and a single bottom action; the third has an invented sheet. These are deliberately simple design stimuli, not a benchmark that an agent must reproduce pixel for pixel. The committed montage is a contact sheet of those six files.

The local `.design/gallery/INDEX.md` records:

| ID | File | Screen/state | Borrow |
| --- | --- | --- | --- |
| pulse-01 | 01-today.png | Today, idle | Content inset, compact title |
| pulse-02 | 02-your-habits.png | Habit list, idle | Label/supporting-text hierarchy |
| pulse-03 | 03-log-a-habit.png | Log sheet, filled | Quiet header, one action |
| pulse-04 | 04-a-little-progress.png | Progress placeholder | Restrained surfaces |
| pulse-05 | 05-weekly-rhythm.png | Weekly placeholder | Spacing rhythm |
| pulse-06 | 06-preferences.png | Settings placeholder | Repeated row language |

The progress/settings images intentionally use the same placeholder geometry; they do not establish real interaction behavior. A compact generator for the same visual vocabulary (run after fetching the fonts) is:

```python
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont
p = Path('.design/gallery'); p.mkdir(parents=True, exist_ok=True)
body = ImageFont.truetype('test/fonts/Inter-Regular.ttf', 14)
title = ImageFont.truetype('test/fonts/Inter-SemiBold.ttf', 24)
names = ['Today', 'Your habits', 'Log a habit', 'A little progress',
         'Weekly rhythm', 'Preferences']
for i, name in enumerate(names, 1):
    im = Image.new('RGB', (393, 852), '#f5f6f0'); d = ImageDraw.Draw(im)
    d.text((24,54), 'PULSE', font=body, fill='#436850')
    d.text((24,94), name, font=title, fill='#1b211b')
    d.text((24,136), 'Small steps. Steady days.', font=body, fill='#566356')
    for j, label in enumerate(['Drink water','Walk outside','Read a chapter']):
        y = 200 + j*100
        d.rounded_rectangle((24,y,369,y+80), radius=20, fill='white')
        d.ellipse((40,y+24,72,y+56), fill='#d4e6d6')
        d.text((88,y+20), label, font=body, fill='#1b211b')
        d.text((88,y+44), 'Every day', font=body, fill='#566356')
    if i == 3:
        d.rounded_rectangle((0,440,392,875), radius=20, fill='white')
        d.text((24,484), 'Log a habit', font=title, fill='#1b211b')
        d.text((24,532), 'Every small step counts.', font=body, fill='#566356')
        d.rounded_rectangle((24,582,369,638), radius=12, outline='#566356')
        d.text((40,600), 'Drink water', font=body, fill='#1b211b')
    d.rounded_rectangle((24,730,369,778), radius=12, fill='#436850')
    d.text((150,744), 'Continue', font=body, fill='white')
    im.save(p / f'{i:02d}-{name.lower().replace(" ","-")}.png', optimize=True)
```

## 2. Distill, keeping provenance

There was no preexisting code theme in this new sample. In an existing app its tokens would win. The resulting local DESIGN.md excerpt:

```text
D1 Typography: Inter. Title 24/30 SemiBold; row title 16/24 SemiBold;
   body/support 14/21 Regular. Evidence: pulse-01, pulse-02, pulse-03.
D2 Geometry: spacing base 8; content inset 24; control radius 12;
   sheet radius 20. Evidence: repeated gallery geometry.
D3 Roles: pale green canvas, quiet surface, forest primary;
   generate semantic light/dark ColorScheme roles. Dark needs its own review.
D4 Sheet: left-aligned compact title, visible close, one primary action.
   Do not invent new decorative controls.
D5 Twin: HabitRow owns the label/support hierarchy; new sheet shares
   the type roles and 24-unit inset language.
```

MOTION.md selects **snappy**, independently of static screenshots:

```text
Provenance: ui-twin research preset; proposed custom-motion values.
micro / short / medium / long: 80 / 140 / 220 / 300 ms.
Spatial spring: mass 1, stiffness 625, damping ratio 0.9.
Entry cubic: (0.23,1,0.32,1).
Native Material sheet owns presentation/drag in this example.
Reduced motion: immediate spatial update; optional 80 ms fade;
preserve status and focus. PNGs do not verify motion or haptics.
```

## 3. Generate theme and real widgets

I extracted the complete Dart block from [tokens-flutter.md](../references/tokens-flutter.md) into the sample's `lib/theme.dart`, without changing its values. It generates `ThemeData`, light/dark schemes, the `UiTokens` ThemeExtension and all five personalities. The app selects `pulseTheme()` and `pulseTheme(dark: true)` through MaterialApp. The accepted sheet uses the radius/button/type theme; its 24-unit inset is `UiTokens.space * 3`, and the row reads the same spacing and title/body roles.

Copy the two [Flutter assets](../assets/flutter/) to `test/ui_snapshots/`. In the sample I moved HabitRow/HabitSheet into `lib/habits.dart` and imported those production widgets in the snapshot test. Replace the asset's `exampleTheme()` calls with `pulseTheme()` and import `package:pulse_sample/theme.dart`. Its sheet test opens the real Material bottom sheet, enters “Drink water” through `interact`, dismisses text focus and captures the navigator, sheet and scrim. Its row test captures the existing twin on the same phone canvas. The running sample also has a button that presents this same HabitSheet; a widget test checks presentation and dismissal.

Download Inter 400/500/600/700 using the [font instructions](../assets/flutter/fonts/README.md), with the pinned URL `https://cdn.jsdelivr.net/fontsource/fonts/inter@5.3.0/latin-400-normal.ttf` (change weight for the other files). Register Inter-Regular/Medium/SemiBold/Bold in pubspec with their actual weights. Keep OFL.txt beside them. Regular SHA-256: `7c7c718a62e315a83fb5b5b0b086028bae10fc153701cf0f0b168e5f5a0c28f9`; SemiBold: `fb6efb6500fe6531b73c7a06d025ceaefc562ee03e9d840c76d48ee11e85b998`.

## 4. Render, inspect, correct, render again

Run `flutter test test/ui_snapshots --reporter expanded` from the sample. The harness uses **393×852 logical pixels at 2x**, yielding **786×1704** PNGs. I opened the sheet and row PNGs and inspected actual glyphs and Material icons: neither uses placeholder boxes.

The first inspection found the row's outer padding plus ListTile padding produced a **32-unit** inset and the inherited title weight was weaker than D1. I removed the outer padding, gave the row a single **24-unit** inset, and applied `textTheme.titleMedium` and `bodyMedium`. I rerendered and reopened the output. The corrected row now shares the sheet's inset language and its title is visibly stronger than supporting text. This is a rule-driven comparison to an existing owner, not a claim that the full sheet and full row images should have zero pixel difference.

| Check | Inspected result |
| --- | --- |
| Header style / hierarchy | 24/30 SemiBold sheet title, visible close, clear primary action |
| Row height / padding | Content-driven row, 16-unit vertical padding, single 24-unit horizontal inset |
| Radii | 20-unit sheet top corners, 12-unit primary control |
| Orphan wraps / clipped text | None in these English, normal-scale fixtures |
| Invented elements | Only the brief's handle, dismiss control, field and primary action |
| Typography / icons | Real Inter weights, outlined Material icons; checked by opening PNGs |
| Twin relationship | Row and sheet share theme/type/inset owners; sheet keeps native modal structure |

![Rendered Pulse habit row](img/pulse-row.png)

![Rendered Pulse filled bottom sheet](img/pulse-sheet.png)

I also added an independent **google_fonts 8.2.1** offline probe in the sample. It replaces the package's assetManifest with `SnapshotFontManifest`, mocks flutter/assets through `loadAppFonts(googleFontFiles: ...)`, disables runtime fetching, and loads Regular/600 **in setUp before fake async**. Awaiting pendingFonts only after starting the load during a widget pump initially hung; preloading fixed it. I opened that probe's PNG and confirmed real Regular and SemiBold glyphs too. The optional adapter is documented in [verify-flutter.md](../references/verify-flutter.md); the shipped harness itself has no google_fonts import.

Final full-suite run, `flutter test --reporter expanded`, passed the two snapshots, offline font probe and sheet open/close check (four tests). The output ended with:

```text
00:01 +3: .../test/widget_test.dart: habit sheet opens and closes
00:01 +4: All tests passed!
```

## Evidence and limits

Sample output paths, relative to its root: `build/ui_snapshots/habit_row.png`, `build/ui_snapshots/habit_sheet.png`, `build/ui_snapshots/offline_font_probe.png`. Public copies: [pulse-row.png](img/pulse-row.png) (21,482 bytes), [pulse-sheet.png](img/pulse-sheet.png) (39,744 bytes), [pulse-gallery.png](img/pulse-gallery.png) (29,473 bytes). All are under 150 KB. The full-size row PNG intentionally retains the phone canvas so its dimensions match the sheet capture; the montage is 471×682.

Verified here: light theme, normal text scale, English, settled row and filled sheet, shared production widgets, real bundled fonts/icons, offline google_fonts serving, and widget-level modal opening/closing. **Untested here**: RN, SwiftUI and Compose toolchains/recipes; device safe areas and keyboard; dark/enlarged/RTL states; actual spring timing/interruption/reversal; accessibility focus/screen readers; hardware haptics. The code exposes dark and motion variants but these static captures do not validate them. No automated visual similarity threshold was asserted. For a real build, continue the [Flutter comparison loop](../references/verify-flutter.md) for required states before calling it complete.
