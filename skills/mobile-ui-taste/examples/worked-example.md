# Pulse: a gallery distilled into a mobile UI

Start in the disposable mobile app repo with `mobile-ui-taste setup`. It detects
Flutter and the theme owners, creates and ignores `.design/gallery/`, and adds
the mandatory marked block to `CLAUDE.md` (and `AGENTS.md` for Codex or other
agents). With no contracts yet, its next steps are `mobile-ui-taste gallery`
and `mobile-ui-taste distill snappy`. Setup changes no UI code and fetches nothing.

Pulse is an invented habit tracker. Six original programmatic screens establish its visual vocabulary; the final Flutter UI carries that vocabulary into real, font-loaded renders. Built and inspected on Windows on 2026-12-02 with **Flutter 3.41.7 / Dart 3.11.5 / Inter 5.3.0**. No real app art or font binaries are shipped.

![Pulse: today, habit detail, log sheet, onboarding, stats and settings](img/pulse-gallery.png)

## 1. Make six different references

Create a disposable app **outside this repository**: `flutter create --platforms=android --project-name pulse_sample <your-projects>/pulse_sample`. Keep the local gallery, extracted documents, downloaded fonts and builds in that sample. Only this guide, its reusable fixture/theme and three evidence images are public.

I generated six 393×852 screens with Pillow 13.0.0, real Inter and simple geometry. The progress ring, streak calendar, chart bars and onboarding illustration are original drawing primitives. The gallery's shared language is a lilac canvas, deep ink panels, violet controls, lime progress accents, confident type and generous radii. Each screen has different content and anatomy.

The local `.design/gallery/INDEX.md` records:

| ID | File | Screen / evidence |
| --- | --- | --- |
| pulse-01 | 01-today.png | Home: momentum ring, ink summary card, icon-circle habit rows |
| pulse-02 | 02-habit-detail.png | Detail: large streak count and selected calendar days |
| pulse-03 | 03-log-sheet.png | Floating log panel: icon summary, rhythm chips, primary pill |
| pulse-04 | 04-onboarding.png | Onboarding: original ring illustration and expressive type |
| pulse-05 | 05-stats.png | Stats: metric tiles and a weekly bar chart |
| pulse-06 | 06-settings.png | Settings: profile card and grouped preferences |

These static references propose appearance. They do not prove motion, interactions or real app data. The complete programmatic gallery generator is below; run it from the sample root after downloading fonts. The committed contact sheet uses a 128-colour palette to stay compact.

<details>
<summary>Original gallery generator (Pillow)</summary>

```python
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont
import math

ROOT = Path(__file__).parent
OUT = ROOT / '.design/gallery'
OUT.mkdir(parents=True, exist_ok=True)
INK, MUTED, BG, WHITE = '#252039', '#777086', '#F5F3FA', '#FFFFFF'
PURPLE, SOFT, LIME, NIGHT = '#7054D5', '#EDE7FD', '#D9F29D', '#302647'
def font(size, weight='Regular'):
    return ImageFont.truetype(str(ROOT / f'test/fonts/Inter-{weight}.ttf'), size)
def text(d, xy, value, size=14, fill=INK, weight='Regular'):
    d.text(xy, value, font=font(size,weight), fill=fill)
def box(d, bounds, fill=WHITE, radius=24):
    d.rounded_rectangle(bounds, radius=radius, fill=fill)
def pill(d, bounds, value, fill=PURPLE, color=WHITE, size=14):
    box(d,bounds,fill,28)
    x1,y1,x2,y2=bounds
    f=font(size,'SemiBold'); w=d.textlength(value,font=f)
    d.text(((x1+x2-w)/2,(y1+y2-size)/2-2),value,font=f,fill=color)
def circle(d, xy, size, fill): d.ellipse((*xy,xy[0]+size,xy[1]+size),fill=fill)
def ring(d, xy, size, value, color=PURPLE, track=SOFT, width=10):
    b=(*xy,xy[0]+size,xy[1]+size)
    d.arc(b,0,360,fill=track,width=width)
    d.arc(b,-90,-90+360*value,fill=color,width=width)
def habit(d,y,title='Drink water',sub='Daily / 2 of 3 glasses',icon='W'):
    box(d,(24,y,369,y+88))
    circle(d,(40,y+20),48,SOFT)
    text(d,(56,y+33),icon,17,PURPLE,'SemiBold')
    text(d,(102,y+21),title,16,INK,'SemiBold')
    text(d,(102,y+48),sub,12,MUTED)
    ring(d,(326,y+29),26,.67,width=3)
def header(d,eyebrow,title,sub):
    text(d,(24,45),eyebrow,11,PURPLE,'SemiBold')
    text(d,(24,78),title,30,INK,'Bold')
    text(d,(24,124),sub,13,MUTED)
def nav(d):
    box(d,(24,764,369,824),WHITE,30)
    pill(d,(36,774,136,814),'Today',SOFT,PURPLE,12)
    text(d,(165,787),'Explore',12,MUTED)
    text(d,(280,787),'You',12,MUTED)

names=['today','habit-detail','log-sheet','onboarding','stats','settings']
for i,name in enumerate(names,1):
    im=Image.new('RGB',(393,852),BG); d=ImageDraw.Draw(im)
    if i==1:
        header(d,'PULSE / MONDAY, DEC 02','Find your rhythm.','Small steps. A little more you.')
        box(d,(24,176,369,366),NIGHT,28)
        text(d,(46,200),'YOUR DAILY MOMENTUM',10,LIME,'SemiBold')
        text(d,(46,237),'A good day\nis taking shape.',23,WHITE,'SemiBold')
        text(d,(46,320),'3 of 5 habits complete',12,'#C3BBD2')
        ring(d,(258,224),84,.6,LIME,'#514563',8)
        text(d,(281,253),'60%',18,WHITE,'SemiBold')
        text(d,(24,403),'Your habits',20,INK,'SemiBold')
        text(d,(321,410),'+ Add',12,PURPLE,'SemiBold')
        habit(d,447); habit(d,547,'Step outside','Daily / 15 mindful minutes','S')
        nav(d)
    elif i==2:
        header(d,'YOUR HABIT','Keep showing up.','Drink water / a little, often')
        box(d,(24,179,369,344),NIGHT,28)
        text(d,(46,204),'CURRENT STREAK',10,LIME,'SemiBold')
        text(d,(46,239),'12',64,WHITE,'SemiBold')
        text(d,(145,281),'days in a row',16,'#D0C7DF')
        text(d,(24,384),'December rhythm',20,INK,'SemiBold')
        box(d,(24,428,369,694))
        for j,day in enumerate('MTWTFSS'): text(d,(48+j*43,450),day,11,MUTED)
        for n in range(28):
            x=40+(n%7)*43;y=486+(n//7)*43
            if n<12: circle(d,(x,y),32,PURPLE)
            text(d,(x+9,y+8),str(n+1),11,WHITE if n<12 else MUTED)
        pill(d,(24,744,369,800),'Log today')
    elif i==3:
        # Original modal mock: backdrop context plus inset floating panel.
        header(d,'PULSE / MONDAY','Find your rhythm.','Small steps. A little more you.')
        box(d,(24,175,369,324),NIGHT,28)
        text(d,(48,205),'Your daily momentum',18,WHITE,'SemiBold')
        overlay=Image.new('RGBA',im.size,(37,32,57,110))
        im=Image.alpha_composite(im.convert('RGBA'),overlay).convert('RGB');d=ImageDraw.Draw(im)
        box(d,(12,286,381,840),WHITE,32)
        box(d,(174,300,219,304),'#DDD7E8',2)
        text(d,(36,333),'MAKE IT COUNT',10,PURPLE,'SemiBold')
        text(d,(36,361),'Log a habit',28,INK,'Bold')
        text(d,(36,405),'A small promise to yourself.',13,MUTED)
        circle(d,(36,448),48,SOFT);text(d,(52,462),'W',16,PURPLE,'SemiBold')
        text(d,(98,449),'Drink water',17,INK,'SemiBold');text(d,(98,475),'Hydrate. Reset. Repeat.',12,MUTED)
        text(d,(36,523),'HABIT NAME',10,MUTED,'SemiBold')
        box(d,(36,546,357,600),BG,18);text(d,(53,563),'Drink water',15)
        text(d,(36,626),'Your rhythm',14,INK,'SemiBold')
        pill(d,(36,654,145,692),'Every day',SOFT,PURPLE,12)
        pill(d,(153,654,260,692),'Weekdays',BG,MUTED,12)
        pill(d,(268,654,357,692),'Custom',BG,MUTED,12)
        pill(d,(36,730,357,786),'Log habit  +')
    elif i==4:
        text(d,(24,48),'PULSE',12,PURPLE,'Bold')
        text(d,(314,48),'Skip',12,MUTED)
        circle(d,(75,172),244,SOFT)
        ring(d,(123,221),148,.78,PURPLE,'#D9D0F1',16)
        circle(d,(166,263),62,WHITE);text(d,(185,280),'+',27,PURPLE,'SemiBold')
        box(d,(40,373,191,427),WHITE,18);text(d,(58,391),'One small step',12,PURPLE,'SemiBold')
        text(d,(24,485),'Better days,\nbuilt by you.',36,INK,'Bold')
        text(d,(24,595),'Make space for the habits that feel good.\nStart small. Grow at your own pace.',14,MUTED)
        for j in range(3): circle(d,(25+j*18,693),6,PURPLE if j==0 else '#D9D1E8')
        pill(d,(24,744,369,800),'Find my rhythm  >')
    elif i==5:
        header(d,'YOUR PROGRESS','Little wins add up.','A week of showing up for yourself.')
        box(d,(24,177,190,294));box(d,(202,177,369,294),SOFT)
        text(d,(42,199),'COMPLETION',10,MUTED,'SemiBold');text(d,(42,234),'84%',36,INK,'SemiBold')
        text(d,(220,199),'BEST STREAK',10,PURPLE,'SemiBold');text(d,(220,234),'12 days',30,PURPLE,'SemiBold')
        box(d,(24,319,369,638))
        text(d,(44,343),'This week',20,INK,'SemiBold');text(d,(44,381),'Consistency over perfection.',12,MUTED)
        for j,h in enumerate([88,140,110,172,150,192,125]):
            x=48+j*43
            box(d,(x,584-h,x+25,584),PURPLE if j==5 else SOFT,10)
            text(d,(x+7,600),'MTWTFSS'[j],11,MUTED)
        text(d,(24,679),'You made time for you.',18,INK,'SemiBold')
        text(d,(24,710),'That is worth celebrating.',13,MUTED);nav(d)
    else:
        header(d,'MAKE IT YOURS','Your space.','A rhythm that fits your life.')
        box(d,(24,178,369,282));circle(d,(44,199),62,SOFT)
        text(d,(63,215),'J',25,PURPLE,'SemiBold');text(d,(124,205),'Jamie Chen',18,INK,'SemiBold')
        text(d,(124,236),'Growing, one day at a time',12,MUTED)
        text(d,(24,324),'PREFERENCES',10,MUTED,'SemiBold')
        for j,(a,b) in enumerate([('Daily reminder','8:00 AM'),('Appearance','Light'),('Week starts','Monday')]):
            y=358+j*76;box(d,(24,y,369,y+66),WHITE,18)
            text(d,(44,y+23),a,14,INK,'Medium');text(d,(260,y+24),b,12,PURPLE)
        box(d,(24,620,369,712),SOFT,24)
        text(d,(44,642),'Progress, at your pace.',17,PURPLE,'SemiBold')
        text(d,(44,673),'Your habits belong to you.',12,MUTED);nav(d)
    im.save(OUT/f'{i:02d}-{name}.png',optimize=True)

entries=[('Today','Progress ring, dark momentum card, icon rows'),
 ('Habit detail','Streak numeral and selected calendar days'),
 ('Log sheet','Floating panel, quick-pick rhythm chips, primary pill'),
 ('Onboarding','Original geometric ring illustration and large type'),
 ('Stats','Bars, metric tiles, restrained accent'),
 ('Settings','Profile card and grouped preference rows')]
(OUT/'INDEX.md').write_text('# Pulse original gallery\n\nAll images are original programmatic mockups; static appearance only.\n\n| ID | File | Screen | Borrow |\n| --- | --- | --- | --- |\n'+ '\n'.join(f'| pulse-{i:02d} | {i:02d}-{names[i-1]}.png | {title} | {borrow} |' for i,(title,borrow) in enumerate(entries,1))+'\n',encoding='utf-8')
contact=Image.new('RGB',(708,1024),'#E8E2F1')
for i,name in enumerate(names):
    im=Image.open(OUT/f'{i+1:02d}-{name}.png').resize((236,512),Image.Resampling.LANCZOS)
    contact.paste(im,((i%3)*236,(i//3)*512))
contact.quantize(colors=128).save(ROOT/'build/ui_snapshots/pulse-gallery.png', optimize=True)
```

</details>

## 2. Distill observations and proposals separately

No theme existed before this gallery. In an existing app, implemented code tokens would win. Initial DESIGN.md entries therefore remain **Provisional**, including their exact numbers:

```text
D1 Provisional (source: pulse-01, pulse-03, pulse-04).
   Observation: compact eyebrows, confident titles, quieter supporting text.
   Proposed exact values: Inter 30/34.5 home title, 28/33 sheet title,
   16/20.8 row title, 14/21 body, 12/16.8 support, 10/13 eyebrow.
D2 Provisional (source: pulse-01, pulse-03, pulse-06).
   Observation: generous card corners and an inset floating modal.
   Proposed exact values: spacing unit 8, page/panel padding 24, modal
   outer inset 12, sheet radius 32, card radius 24, field radius 18, pill CTA.
D3 Provisional (source: pulse-01 through pulse-06).
   Observation: lilac canvas, white surfaces, violet actions, ink contrast
   panels, occasional lime progress accents. Proposed exact roles:
   canvas #F5F3FA, ink #252039, primary #7054D5, primaryContainer #EDE7FD,
   inverseSurface #302647, secondary #D9F29D, muted #777086.
D4 Provisional (source: pulse-03).
   Observation: icon-circle habit summary, quick-pick rhythm chips,
   visible dismiss control and one full-width primary pill.
   Proposed exact values: 48-unit icon circle, 56-unit CTA, content-driven
   panel height; rhythm options Every day / Weekdays / Custom.
D5 Provisional (source: pulse-01, pulse-02, pulse-03).
   Observation: repeated title/support hierarchy and circular progress motifs.
   Proposed owner: one HabitRow and shared theme roles, reused by Today;
   sheet reuses the same icon-circle/type/palette vocabulary.
```

MOTION.md selects **snappy** from the researched personality, independently of screenshots:

```text
Provisional (source: mobile-ui-taste snappy research preset; custom-motion proposal).
micro / short / medium / long = 80 / 140 / 220 / 300 ms.
Spatial spring: mass 1, stiffness 625, damping ratio 0.9.
Entry cubic: (0.23,1,0.32,1).
Native Material modal route owns presentation, dismissal and scrim here.
Reduced motion: immediate custom travel; optional 80 ms fade; preserve status.
```

## 3. Generate code, then promote the contract

Copy the complete [Flutter token template](../references/tokens-flutter.md) to **`lib/theme.dart`**. It contains the exact showcase palette, type scale, input/button themes and UiTokens, including the five motion profiles. `UiTokens.space * 3` gives 24-unit content padding; `radius` gives the 32-unit panel and `radius - 8` the 24-unit cards. ColorScheme roles carry the violet icon circles, ink momentum card and lime progress ring. Native modal routing remains responsible for motion; the panel's inset geometry is app-owned.

Once those owners exist, explicitly promote the accepted entries:

```text
D1 Defined (source: lib/theme.dart -> pulseTheme.textTheme).
D2 Defined (source: lib/theme.dart -> UiTokens / inputDecorationTheme /
   filledButtonTheme; lib/showcase.dart -> openHabitSheet / HabitSheet).
D3 Defined (source: lib/theme.dart -> pulseTheme.colorScheme).
D4 Defined (source: lib/showcase.dart -> HabitSheet).
D5 Defined (source: lib/showcase.dart -> HabitRow / TodayScreen).
M1 Motion profile Defined (source: lib/theme.dart -> UiTokens.profiles / entry).
Verification status: light/normal/English settled captures inspected;
dark, enlarged text, device motion and hardware remain unverified.
```

Defined identifies a code-backed decision; it does not certify every theme or interaction. The panel and home use the same type/colour/radius owners. Frequency chips are justified by pulse-03; they were not invented while implementing the sheet.

For a copyable proof, put the [complete fixture](../assets/flutter/example_snapshot_test.dart) and [harness](../assets/flutter/snapshot_harness.dart) in `test/ui_snapshots/`. The fixture imports `../../lib/theme.dart` and renders the complete Today screen plus the log sheet. In the running sample I keep these same widgets in **`lib/showcase.dart`**, imported by the app and its tests, rather than define separate production copies. The public fixture intentionally includes them so the example can be rerun without access to that throwaway app.

Download Inter 400/500/600/700 using the [font setup](../assets/flutter/fonts/README.md), pinning URLs such as `https://cdn.jsdelivr.net/fontsource/fonts/inter@5.3.0/latin-400-normal.ttf`. Register the true weights and include OFL.txt beside them. Regular SHA-256: `7c7c718a62e315a83fb5b5b0b086028bae10fc153701cf0f0b168e5f5a0c28f9`; SemiBold: `fb6efb6500fe6531b73c7a06d025ceaefc562ee03e9d840c76d48ee11e85b998`.

## 4. Render, inspect and fix

Run `flutter test test/ui_snapshots --reporter expanded`. Captures are **393×852 logical at 2x**, producing **786×1704** PNGs. The sheet test opens the actual modal route, enters “Drink water”, removes text focus and captures its panel, scrim and underlying Today screen. The row capture shows the production HabitRow in its home context rather than isolated on a blank canvas.

![Pulse Today with the shared habit row and progress card](img/pulse-row.png)

![Pulse filled floating Log a habit sheet](img/pulse-sheet.png)

I opened the final PNGs and compared the row/sheet to the gallery and accepted code rules. The sheet repeats the row's violet icon circle, title/support hierarchy and surface roles while using its own floating modal anatomy. Gallery-versus-render comparison checks direction and rules, not zero pixel difference between different screen types. The first compact-height widget run exposed a home Column overflow; the home now scrolls in short viewports, while the sheet independently scrolls its content. I rerendered after the fix.

| Check | Inspected result |
| --- | --- |
| Header / hierarchy | Violet eyebrow, 28-unit bold sheet title, quieter support, clear dismiss |
| Row / padding | 48-unit icon circle; 16-unit card padding; shared 24-unit page/panel padding |
| Radius scale | 32-unit floating panel, 24-unit row cards, 18-unit field, primary pill |
| Palette | Lilac canvas, white surfaces, violet action/icon roles, ink and lime progress |
| Orphan wraps / clipping | None in the shown English normal-scale fixtures |
| Added elements | Rhythm chips trace to pulse-03; ring/card vocabulary traces to pulse-01/02/05 |
| Typography / icons | Real Inter weights and Material icon glyphs; no placeholder boxes |
| Twin | Existing HabitRow and new sheet share theme owners and icon/type language |

The independent **google_fonts 8.2.1** probe also remains passing: offline manifest replacement plus flutter/assets mocking serves actual Regular/600 files. It preloads in setUp before fake async and awaits pendingFonts. The [verification guide](../references/verify-flutter.md) explains why starting font I/O during a widget pump and then awaiting it in runAsync can hang.

The final sample `flutter test --reporter expanded` passes **four tests**: home/row snapshot, filled-sheet snapshot, offline font probe, and modal open/close with rhythm-chip selection. The public copyable fixture was separately executed and its two snapshots also passed.

```text
00:01 +3: .../test/widget_test.dart: habit sheet opens and closes
00:02 +4: All tests passed!
```

## Evidence and limits

The `mobile-ui-taste build a log habit sheet` report includes the contract
updates made after rendering and comparing:

```text
Mode / outcome: build / rendered light, normal-scale fixtures; wider coverage unverified
Contract changes: DESIGN.md → D1–D5 promoted to Defined; MOTION.md → M1 profile updated to Defined
Twin compared: TodayScreen / HabitRow, lib/showcase.dart
PNG paths: build/ui_snapshots/habit_sheet.png, build/ui_snapshots/habit_row.png
Checks run / unverified checks: four sample tests passed; device motion and remaining variants unverified
```

The motion entry M1 cites `lib/theme.dart → UiTokens.profiles / entry`; its
Defined status identifies a code owner, while timing and device checks remain
unverified. The build's contract update records these decisions in the same change.

Sample paths: `build/ui_snapshots/habit_row.png`, `build/ui_snapshots/habit_sheet.png`, `build/ui_snapshots/offline_font_probe.png`. Public images: [pulse-row.png](img/pulse-row.png), [pulse-sheet.png](img/pulse-sheet.png), [pulse-gallery.png](img/pulse-gallery.png). Each is under **150 KB**; the gallery montage is **708×1024** and each actual Flutter render is **786×1704**.

Verified here: light theme, normal text scale, English, settled Today/row and filled sheet, real bundled fonts/icons, offline google_fonts, modal opening/closing, and a chip's selected state. The polished fixture demonstrates a design system; it is not a finished habit-tracking product and its save action does not persist data. **Untested here**: RN/SwiftUI/Compose toolchains, device safe areas and keyboard, dark/enlarged/RTL layouts, real spring timing/interruption/reversal, screen-reader focus and hardware haptics. No automated visual similarity threshold is claimed. Continue the [Flutter comparison loop](../references/verify-flutter.md) for the project's required states before accepting a real build.
