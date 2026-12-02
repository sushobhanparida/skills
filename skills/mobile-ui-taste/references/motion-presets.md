# Motion personalities

Motion describes state, direction, and object identity. It must remain
interruptible, reversible, and subordinate to input. A screenshot supplies no
timing or physics. **All profile assignments and numbers below are proposed
mobile-ui-taste policy unless explicitly labelled verified or derived.** Validate on
devices before adopting them. Durations are milliseconds; spring response is
seconds. Spring settling time is not a tween duration.

## Provenance and adapters

Verified definitions: Material standard easing is `(0.2,0,0,1)`, standard
decelerate `(0,0,0,1)`, standard accelerate `(0.3,0,1,1)`; current Android token
emphasized decelerate is `(0.1,0.7,0.1,1)` and emphasized accelerate
`(0.3,0,0.8,0.2)`. The emphasized path is
`M 0,0 C 0.05,0 0.133333,0.06 0.166666,0.4 C 0.208333,0.82 0.25,1 1,1`.
It is not one cubic. Source: [Material Android tokens](https://github.com/material-components/material-components-android/blob/master/lib/java/com/google/android/material/motion/res/values/tokens.xml).
Pin the source revision in the app; upstream branch links can change.

Custom cubic control points map to Flutter `Cubic`, Reanimated `Easing.bezier`,
SwiftUI `Animation.timingCurve`, and Compose `CubicBezierEasing`. A multi-segment
path needs custom easing or an explicitly recorded approximation. Curves
`(0.23,1,0.32,1)`, `(0.77,0,0.175,1)`, and `(0.32,0.72,0,1)` are craft recipes
from [Emil Kowalski](https://github.com/emilkowalski/skills/tree/f2a50de0df80919bea4a498af1c7d2b38bce5ebf/skills/improve-animations), not platform constants.

Each profile uses mass `m=1`, stiffness `k`, damping ratio `z`. Proposed adapters:

| Platform | Explicit spring configuration |
| --- | --- |
| Flutter | `SpringDescription.withDampingRatio(mass: m, stiffness: k, ratio: z)` then `SpringSimulation` from current position and release velocity |
| React Native / Reanimated | `withSpring(target, {mass:m, stiffness:k, damping:2*z*Math.sqrt(m*k), reduceMotion:ReduceMotion.System})`; use physics configuration, not mixed duration/physics options |
| SwiftUI | `.spring(response: 2*pi/sqrt(k/m), dampingFraction: z, blendDuration: 0)`; response mapping is proposed physical equivalence, not proof of identical settling |
| Compose | `spring(dampingRatio=z, stiffness=k)` with normalized mass; use an interruptible state owner such as `Animatable` |

The coefficient formula `c=2*z*sqrt(m*k)` is verified in [Flutter's constructor](https://api.flutter.dev/flutter/physics/SpringDescription/SpringDescription.withDampingRatio.html).
Preserve current velocity on interruption. A bezier cannot reproduce this
behavior. Keep opacity and colour on nonovershooting effects transitions.
Specify values across Reanimated versions; their defaults differ.

| Personality | micro / short / medium / long | Spring k / z | Derived coefficient c | SwiftUI response expression |
| --- | --- | --- | --- | --- |
| calm | 120 / 200 / 320 / 450 | 225 / 1 | 30 | `2*pi/15` |
| snappy | 80 / 140 / 220 / 300 | 625 / 0.9 | 45 | `2*pi/25` |
| playful | 120 / 200 / 320 / 500 | 400 / 0.65 | 26 | `2*pi/20` |
| native-ios | 100 / 180 / 300 / 500 | `4*pi*pi/(0.5*0.5)` / 1 | `8*pi` | `0.5` |
| material-3 | 100 / 200 / 300 / 500 | 700 / 0.9 | `1.8*sqrt(700)` | `2*pi/sqrt(700)` |

These tables plus each profile below form the full preset. Native components
own their transitions; custom fallback tokens do not retime system sheets.

## calm

For focused reading and quiet task flows. Entry/feedback uses Material standard;
on-screen movement uses `(0.4,0,0.2,1)`. Gesture settlement uses the profile's
critically damped spring.

| Pattern | Proposed behavior |
| --- | --- |
| Sheet | Medium open from lower edge; short close; scrim in parallel; direct drag and spring settle/cancel |
| Page | Medium directional hierarchy transition; short dissolve between unrelated destinations; interactive back preserved |
| Shared element | Long bounds transition for a clearly identical image/container; keep text stationary; omit ambiguous identity |
| List stagger | Off; optional first-entry starts 30 ms apart, total start delay capped at 90 ms |
| Press | Micro colour/elevation feedback; no scale; restore on release/cancel |
| Skeleton → content | Short crossfade in reserved bounds; no shimmer or cascade by default |
| Haptics | Selection on committed value changes; optional soft impact on object snap; semantic success/warning/error only for outcomes |
| Reduced motion | Immediate position/layout updates; optional 100 ms opacity; remove spatial springs, stagger, shimmer; preserve announcements |

## snappy

For frequent task completion. Entry/feedback uses `(0.23,1,0.32,1)`; on-screen
movement uses Material standard. Gesture settlement uses the stiff profile spring.

| Pattern | Proposed behavior |
| --- | --- |
| Sheet | Medium open, short close; long only for a large custom surface with a stated readability reason; parallel scrim |
| Page | Medium push/pop, short destination replacement; input remains available |
| Shared element | Long tween budget for explicit morphs; skip a morph that delays repetitive work |
| List stagger | Off in recurring lists; optional first arrival 20 ms apart, capped at 60 ms total start delay |
| Press | Immediate colour state; scale 0.98 over micro; spring restore; no activated-looking disabled state |
| Skeleton → content | Short dissolve with fixed content bounds and no artificial minimum loading wait |
| Haptics | Selection for committed selection; light/rigid impact for meaningful snap; notifications for outcomes; none for typing/navigation |
| Reduced motion | Immediate position change; optional 80 ms fade/colour; remove scale, travel, stagger, shimmer; retain focus/status |

## playful

For occasional expressive consumer moments. Entry uses `(0.23,1,0.32,1)`;
on-screen morph uses `(0.77,0,0.175,1)`. The profile spring belongs on isolated
spatial objects, never text, alpha, or colour.

| Pattern | Proposed behavior |
| --- | --- |
| Sheet | Medium open, short close; dragged surface spring-settles without repeated edge overshoot |
| Page | Medium routine navigation; long rare onboarding/completion; no routine back bounce |
| Shared element | Profile spring bounds/image morph; synchronized nonovershooting content fade; long is a pacing reference, not spring cutoff |
| List stagger | First entry only, 40 ms apart, capped at 160 ms total start delay; scrolling/selection remain active |
| Press | Scale 0.96 over micro; spring release; transform only the control |
| Skeleton → content | Short fade; optional medium emphasis on one completed item; stable paragraph layout |
| Haptics | Light deliberate press, selection for stepping, medium for substantial snap; notifications for outcomes; heavy only for a weighty collision metaphor |
| Reduced motion | Remove bounce, parallax, shake, morph, cascade; optional 100 ms opacity/colour; static success state and announcement |

## native-ios

Prefer system navigation, controls, gestures, and sheets. Verified SwiftUI
named defaults are `.smooth(duration:0.5)` with bounce 0, `.snappy(duration:0.5)`
with base bounce 0.15, and `.bouncy(duration:0.5)` with base bounce 0.3:
[smooth](https://developer.apple.com/documentation/swiftui/animation/smooth(duration:extrabounce:)),
[snappy](https://developer.apple.com/documentation/swiftui/animation/snappy(duration:extrabounce:)),
[bouncy](https://developer.apple.com/documentation/swiftui/animation/bouncy(duration:extrabounce:)).
Use smooth for neutral custom movement, snappy for compact spatial feedback,
and bouncy only for rare emphasis. Those roles are proposals. Do not equate the
legacy spring default dampingFraction 0.825 with smooth.

Flutter's [duration/bounce conversion](https://api.flutter.dev/flutter/physics/SpringDescription/SpringDescription.withDurationAndBounce.html)
gives derived cross-platform targets: response 0.5 and ratios 1 / 0.85 / 0.7
for smooth/snappy/bouncy. Apple runtime conversion remains unverified here;
the native-ios table uses only the neutral equivalent. Inspect on supported SDKs.

| Pattern | Proposed behavior |
| --- | --- |
| Sheet | Native sheet; medium/large detents only if content needs both; custom fallback medium open / short close with `(0.32,0.72,0,1)`; this curve is not an Apple constant |
| Page | Native push/pop and edge back; custom fallback medium directional; no second overlay animation |
| Shared element | Supported system navigation transition or matched geometry with long spring pace; preserve identity and accessibility focus |
| List stagger | None in native lists; optional rare custom onboarding 30 ms apart, capped at 90 ms total start delay |
| Press | Standard button state; custom micro highlight, optional scale 0.98 and snappy restore |
| Skeleton → content | Short crossfade, stable bounds, loading announcement; no artificial wait |
| Haptics | System controls first; custom selection for values, soft/light impact for snap, notification for outcomes; no duplicate feedback on sheet open |
| Reduced motion | Trust native behavior and branch custom motion on the system setting; immediate layout or optional 100 ms fade; keep dismiss/back |

## material-3

Select the **standard** scheme; expressive requires a documented override.
The default spatial pair `k=700,z=0.9` and effects pair `k=1600,z=1` are
verified in [Material Android motion tokens](https://github.com/material-components/material-components-android/blob/master/lib/java/com/google/android/material/motion/res/values/tokens.xml);
their selection here is proposed. Use native scheme tokens when supported.
Compatibility tweens use standard and the emphasized definitions above.

| Pattern | Proposed behavior |
| --- | --- |
| Sheet | Native Material component/scheme; custom fallback 400 ms emphasized decelerate open / 200 ms emphasized accelerate close; nonovershooting scrim; back dismissal |
| Page | Shared axis for related ordered steps, reverse on return; fade-through for unrelated destinations; medium compatibility tween; preserve predictive back |
| Shared element | Container transform of coherent bounds, shape, elevation, content; long compatibility tween |
| List stagger | None in standard lists; optional first entry 30 ms apart, capped at 120 ms total start delay |
| Press | Native ripple/state layer; micro effects; no competing scale pulse |
| Skeleton → content | Short dissolve/fade-through in reserved bounds; no alpha spring; retain useful content during refresh |
| Haptics | Supported semantic selection/threshold/confirm/reject; long press only for actual activation; no buzz for every ripple |
| Reduced motion | Remove custom shared-axis movement, scale, stagger; optional 100 ms fade or immediate swap; verify sheet/navigation behavior with motion disabled |

## Haptics and verification

Expose semantic events: selection, objectSnap, success, warning, error,
longPress. Respect hardware capabilities and user settings independently of
reduced motion. iOS uses selection/impact/notification generators; soft/rigid
describe material feel, not a simple intensity ladder. See [Apple haptics](https://developer.apple.com/design/human-interface-guidelines/playing-haptics).
Android uses supported platform semantic feedback. Flutter simple haptics may
need a platform adapter for richer outcomes; React Native needs a native adapter,
not Reanimated alone. Do not invent waveform lengths or substitute a heavy
impact for an error notification. Verify tactile feedback on hardware.

Inspect initial, intermediate, settled, interrupted, and reversed states.
Record input availability, focus, direction, overshoot, and native ownership.
No profile has been device-certified by these research notes. Record unavailable
checks explicitly. [Credits](credits.md) documents source/licence boundaries.

## MOTION.md template

```markdown
# Motion contract
- Personality / rationale: <name; proposed selection or accepted code contract>
- SDK/package versions and source revisions: <exact installed versions>
- Native owners: <navigation, sheets, controls; do not retime externally>
- Durations and curves: <roles, values, provenance, code owner>
- Springs: <m/k/z, adapter, velocity handling; proposed/derived/verified>
- Patterns: <sheet, page, shared element, stagger, press, skeleton→content>
- Haptics: <semantic map, capability checks, user setting, hardware result>
- Reduced motion: <immediate/fade fallback and retained feedback>
- Verification: <device/settings/frames or recordings, interruption/reversal>
- Exceptions / unverified: <owner, reason, next check>
```
