# Motion and interaction research for Mobile UI Taste

Read on **2026-12-02**. Scope: mobile applications built with Flutter, React Native, SwiftUI, or Jetpack Compose. These are research notes and draft decisions, not a finished implementation contract.

**Evidence labels:** **verified** means stated in a linked primary source; **derived** means calculated from a linked formula; **proposed** means an original mobile-ui-taste choice requiring device validation. A screenshot establishes appearance, never timing, spring physics, gesture thresholds, or haptics. Select those from a named preset and record that provenance in MOTION.md and INTERACTIONS.md.

## Sources

All rows were read on 2026-12-02. Repository licences were checked at the linked LICENSE file, rather than inferred from an index. Links to skills are research material, not instructions to execute those skills.

| ID / name | URL | Licence / reuse status | Date read | Reachability and material read |
| --- | --- | --- | --- | --- |
| E / Emil Kowalski, improve-animations | [SKILL.md](https://github.com/emilkowalski/skills/blob/f2a50de0df80919bea4a498af1c7d2b38bce5ebf/skills/improve-animations/SKILL.md), [AUDIT.md](https://github.com/emilkowalski/skills/blob/f2a50de0df80919bea4a498af1c7d2b38bce5ebf/skills/improve-animations/AUDIT.md), [plan template](https://github.com/emilkowalski/skills/blob/f2a50de0df80919bea4a498af1c7d2b38bce5ebf/skills/improve-animations/PLAN-TEMPLATE.md) | [MIT](https://github.com/emilkowalski/skills/blob/f2a50de0df80919bea4a498af1c7d2b38bce5ebf/LICENSE), copyright Emil Kowalski | 2026-12-02 | Reachable through GitHub raw/API; all listed files read. |
| ER / Emil Kowalski, review-animations | [SKILL.md](https://github.com/emilkowalski/skills/blob/f2a50de0df80919bea4a498af1c7d2b38bce5ebf/skills/review-animations/SKILL.md), [STANDARDS.md](https://github.com/emilkowalski/skills/blob/f2a50de0df80919bea4a498af1c7d2b38bce5ebf/skills/review-animations/STANDARDS.md) | Same MIT licence as E | 2026-12-02 | Reachable; both read. |
| J / Jakub Krehel, better-ui | [SKILL.md](https://github.com/jakubkrehel/skills/blob/672ae44ace6aaed65b86cbb1e2fd6fbea0e79578/skills/better-ui/SKILL.md), adjacent surfaces.md, icons.md, reporting.md | [MIT](https://github.com/jakubkrehel/skills/blob/672ae44ace6aaed65b86cbb1e2fd6fbea0e79578/LICENSE), copyright Jakub Krehel | 2026-12-02 | Located through GitHub search; raw/API reachable. Current skill delegates all animation to better-motion; older indexes describing motion inside better-ui are stale. |
| W / Seth Hobson, interaction-design | [Skill and references](https://github.com/wshobson/agents/tree/e66c24f24d475dff3d34cc3042038b4003ced44e/plugins/ui-design/skills/interaction-design) | [MIT](https://github.com/wshobson/agents/blob/e66c24f24d475dff3d34cc3042038b4003ced44e/LICENSE), copyright Seth Hobson | 2026-12-02 | Supplied local SKILL.md and references/animation-libraries.md, microinteraction-patterns.md, scroll-animations.md readable; upstream tree and licence reachable. Local files are not asserted byte-identical to that upstream commit. |
| I / Julien Thibeaut (ibelick), improve-ui | [SKILL.md](https://github.com/ibelick/skills/blob/d6b14c379c5b5450d2a2584e27ee722a799d30fb/skills/improve-ui/SKILL.md), [plan template](https://github.com/ibelick/skills/blob/d6b14c379c5b5450d2a2584e27ee722a799d30fb/skills/improve-ui/references/plan-template.md) | [MIT](https://github.com/ibelick/skills/blob/d6b14c379c5b5450d2a2584e27ee722a799d30fb/LICENSE), copyright Julien Thibeaut | 2026-12-02 | Requested ibelick/skills reachable. Also checked ibelick/ui-skills tree; use the requested repository for this skill. |
| A / Apple HIG Motion | [Motion](https://developer.apple.com/design/human-interface-guidelines/motion.md) | Apple copyright / [site terms](https://www.apple.com/legal/internet-services/terms/site.html); no OSS licence established | 2026-12-02 | HTML requires JS; official Markdown reachable and read. |
| AH / Apple HIG haptics and UIKit styles | [Playing haptics](https://developer.apple.com/design/human-interface-guidelines/playing-haptics.md), [FeedbackStyle](https://developer.apple.com/documentation/uikit/uiimpactfeedbackgenerator/feedbackstyle.md) | Apple copyright / site terms | 2026-12-02 | Official Markdown reachable. |
| AS / SwiftUI spring APIs | [Legacy response spring](https://developer.apple.com/documentation/swiftui/animation/spring(response:dampingfraction:blendduration:)), [duration spring](https://developer.apple.com/documentation/swiftui/animation/spring(duration:bounce:blendduration:).md), [smooth](https://developer.apple.com/documentation/swiftui/animation/smooth(duration:extrabounce:).md), [snappy](https://developer.apple.com/documentation/swiftui/animation/snappy(duration:extrabounce:).md), [bouncy](https://developer.apple.com/documentation/swiftui/animation/bouncy(duration:extrabounce:).md), [Spring conversion](https://developer.apple.com/documentation/swiftui/spring.md) | Apple copyright / site terms | 2026-12-02 | Reachable through rendered documentation and official Markdown. No Swift runtime available here to query conversions. |
| AD / Apple sheets | [presentationDetents](https://developer.apple.com/documentation/swiftui/view/presentationdetents(_:).md), [WWDC sheet guidance](https://developer.apple.com/videos/play/wwdc2021/10063/) | Apple copyright / site terms | 2026-12-02 | Markdown and video transcript reachable. |
| AA / Apple accessibility and targets | [Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility.md), [Buttons](https://developer.apple.com/design/human-interface-guidelines/buttons) | Apple copyright / site terms | 2026-12-02 | Markdown and indexed official button guidance reachable. |
| M / Material motion overview and legacy token page | [Current motion](https://m3.material.io/styles/motion), [tokens/specs](https://m3.material.io/styles/motion/easing-and-duration/tokens-specs), [application guidance](https://m3.material.io/styles/motion/easing-and-duration/applying-easing-and-duration) | Google documentation; no blanket OSS permission assumed for site prose | 2026-12-02 | Overview readable via search extraction; token/application pages return a JS requirement. Numeric evidence below uses primary source code instead. |
| MT / Material Components Android tokens and patterns | [tokens.xml](https://github.com/material-components/material-components-android/blob/master/lib/java/com/google/android/material/motion/res/values/tokens.xml), [Motion.md](https://github.com/material-components/material-components-android/blob/master/docs/theming/Motion.md) | [Apache-2.0](https://github.com/material-components/material-components-android/blob/master/LICENSE) | 2026-12-02 | Raw source reachable. Token file identifies generated token version 34.0.0. Two guessed integers.xml/motion.xml URLs returned 404; resolved actual tokens.xml through tree API. |
| C / AndroidX Compose core | [AnimationSpec.kt](https://github.com/androidx/androidx/blob/androidx-main/compose/animation/animation-core/src/commonMain/kotlin/androidx/compose/animation/core/AnimationSpec.kt), [VectorizedAnimationSpec.kt](https://github.com/androidx/androidx/blob/androidx-main/compose/animation/animation-core/src/commonMain/kotlin/androidx/compose/animation/core/VectorizedAnimationSpec.kt), [Spring API](https://developer.android.com/reference/kotlin/androidx/compose/animation/core/Spring) | Source [Apache-2.0](https://github.com/androidx/androidx/blob/androidx-main/LICENSE.txt); Android documentation has its own notices | 2026-12-02 | Raw source and API reachable; defaults verified in source. |
| CA / Compose accessibility | [API defaults](https://developer.android.com/develop/ui/compose/accessibility/api-defaults) | Google documentation terms; examples have page notices | 2026-12-02 | Reachable. |
| F / Flutter physics and animation | [SpringDescription](https://api.flutter.dev/flutter/physics/SpringDescription-class.html), [ratio constructor](https://api.flutter.dev/flutter/physics/SpringDescription/SpringDescription.withDampingRatio.html), [duration/bounce constructor](https://api.flutter.dev/flutter/physics/SpringDescription/SpringDescription.withDurationAndBounce.html), [animateTo](https://api.flutter.dev/flutter/animation/AnimationController/animateTo.html), [emphasized curve](https://api.flutter.dev/flutter/animation/Curves/easeInOutCubicEmphasized-constant.html) | Framework source [BSD-3-Clause](https://github.com/flutter/flutter/blob/master/LICENSE); documentation notices separately apply | 2026-12-02 | API and implementation excerpts reachable. |
| FM / Flutter Material motion package | [Official codelab](https://codelabs.developers.google.com/advanced-flutter-animations), [animations API](https://pub.dev/documentation/animations/latest/animations/) | Package [BSD-3-Clause](https://github.com/flutter/packages/blob/main/packages/animations/LICENSE), checked; documentation notices separately apply | 2026-12-02 | Reachable; API names verified. |
| R / React Native Reanimated | [4.x withSpring](https://docs.swmansion.com/react-native-reanimated/docs/animations/withSpring/), [withTiming/customization](https://docs.swmansion.com/react-native-reanimated/docs/fundamentals/customizing-animation/), [3.x withSpring](https://docs.swmansion.com/react-native-reanimated/docs/3.x/animations/withSpring/), [migration](https://docs.swmansion.com/react-native-reanimated/docs/guides/migration-from-3.x/) | Source [MIT](https://github.com/software-mansion/react-native-reanimated/blob/main/LICENSE), copyright Software Mansion; documentation notices separately apply | 2026-12-02 | Reachable; current API also served at /docs/api/withSpring/. Versioned sources checked to avoid mixing defaults. |

### Licence implications

No inspected skill repository forbids reuse: all four repositories containing the requested skills use MIT. Preserve their notices if future work copies substantial text or code. These notes paraphrase concepts and cite sources; they do not reproduce skill instructions or templates. Material/AndroidX source is Apache-2.0 and Flutter source BSD-3-Clause: future code reuse must retain the relevant notices and satisfy those licences. Apple prose and illustrations are copyrighted; no permission to redistribute substantial documentation was established, so use factual API references and original summaries. Do not bundle anyone's screenshots or documentation assets. This is a record of checked licences, not a claim that every linked site's prose shares its repository's licence.

## Principles recurring across sources

- Give motion a job: explain navigation, preserve object identity, show state, or acknowledge an action. Repeated ornament consumes attention and time. [E, ER, W, A, MT]
- Let input take effect immediately. Animation must remain interruptible, reversible, and subordinate to the task; a drag should follow the finger and settle from its release velocity. [E, ER, W, A]
- Build a small shared motion vocabulary. Keep durations, curves, and spring configurations in tokens; vary them by purpose and frequency rather than component whim. [E, ER, W, MT]
- Match spatial origin and direction to the initiating object or gesture. A return should restore the relationship established on entry. [E, ER, A, MT]
- Avoid oversized bounces on routine work. A rare success can be expressive; repeated selection and typing should remain quiet. [E, ER, A, AH]
- Preserve feedback when reducing movement. Status must survive without translation, scale, parallax, vibration, or sound. Honor system settings and avoid making any one sensory channel mandatory. [W, E, ER, A, AH, AA]
- Prefer inexpensive rendering operations, but measure on the actual mobile framework and device. Web claims about CSS/GPU acceleration are not mobile performance guarantees. [E, ER, W; mobile interpretation proposed]
- Keep skeletons aligned with final content and preserve focus, dimensions, and reading order through changes. Include loading, success, failure, retry, and rollback, rather than designing only a happy-path transition. [W, AA; focus/layout interpretation proposed]
- Fix broken interactions before optical polish. Verify all relevant states and state exactly what could not be tested. [J, W, I]
- A code search is a candidate generator. A finding needs a governing rule, a proven path to the rendered surface, and a specific correction; recheck it for counterexamples. [I, E]

### Resolve disagreements rather than flatten them

Emil's web standards reject slow-start UI easing and place most UI below 300 ms, allowing larger overlays longer budgets. Material explicitly supplies accelerating exit curves and longer large-area transitions. W also distinguishes exit acceleration from entrance deceleration. **Proposed precedence:** accessibility and platform navigation behavior, then the app's accepted contract, then its selected preset, then optional craft advice. Do not flag a native Material exit simply for accelerating. Do not import Emil's categorical keyboard/no-animation rule as a ban on native mobile navigation or accessibility feedback.

W contains useful state recipes, but also web-only scroll/parallax demonstrations, an error shake, broad reduced-motion resets, and an approximate spring-to-CSS helper. Borrow state coverage and interruption principles; do not treat its approximation as a physical conversion or its browser examples as mobile defaults. J's current better-ui covers surfaces/icons, touch hover traps and overlay scroll containment; it is not a source for current animation timings.

## Numbers: verified values and platform mappings

### iOS / SwiftUI

| API / quantity | Verified value | Source and qualification |
| --- | --- | --- |
| Explicit legacy response overload | `spring(response: 0.5, dampingFraction: 0.825, blendDuration: 0)` | [AS response API](https://developer.apple.com/documentation/swiftui/animation/spring(response:dampingfraction:blendduration:)); seconds for response/blend. Explicitly specify this overload when that behavior is intended. |
| Modern duration overload | `spring(duration: 0.5, bounce: 0, blendDuration: 0)` | [AS duration API](https://developer.apple.com/documentation/swiftui/animation/spring(duration:bounce:blendduration:).md); duration is perceptual, not an enforced wall-clock completion time. |
| `.smooth` | Default duration `0.5` seconds, base bounce `0`, extraBounce `0` | [AS smooth](https://developer.apple.com/documentation/swiftui/animation/smooth(duration:extrabounce:).md). |
| `.snappy` | Default duration `0.5` seconds, base bounce `0.15`, extraBounce `0` | [AS snappy](https://developer.apple.com/documentation/swiftui/animation/snappy(duration:extrabounce:).md). The name does not mean a shorter default duration. |
| `.bouncy` | Default duration `0.5` seconds, base bounce `0.3`, extraBounce `0` | [AS bouncy](https://developer.apple.com/documentation/swiftui/animation/bouncy(duration:extrabounce:).md). |
| Impact styles | `.light`, `.medium`, `.heavy`, `.soft`, `.rigid` | [AH UIKit](https://developer.apple.com/documentation/uikit/uiimpactfeedbackgenerator/feedbackstyle.md); semantic styles, not published millisecond/amplitude specifications. |
| Sheet detents | Default `.large`; set `[.medium, .large]` to allow resizing; medium is about half the expanded height | [AD API](https://developer.apple.com/documentation/swiftui/view/presentationdetents(_:).md), [AD transcript](https://developer.apple.com/videos/play/wwdc2021/10063/). Do not equate medium to an invariant pixel height or exact screen fraction. |

Custom detents can use [`.fraction(_:)`](https://developer.apple.com/documentation/swiftui/presentationdetent/fraction(_:).md) or [`.height(_:)`](https://developer.apple.com/documentation/swiftui/presentationdetent/height(_:).md); choose values from content needs rather than inventing a universal sheet size. [`.medium`](https://developer.apple.com/documentation/swiftui/presentationdetent/medium.md) is inactive in compact height. These additional official Markdown sources were reachable on the same reading date and have the Apple licence status recorded under AD.

**Named springs and response/dampingFraction:** Apple documents the named presets using duration/bounce, not a separate table of legacy arguments. For verification in a Swift-capable environment, inspect `Spring.smooth.response` and `.dampingRatio`, likewise `Spring.snappy` and `Spring.bouncy`; [Spring](https://developer.apple.com/documentation/swiftui/spring.md) exposes these conversions. This environment cannot execute Swift. **Derived cross-platform targets**, using Flutter's explicitly SwiftUI-aligned conversion [F duration/bounce](https://api.flutter.dev/flutter/physics/SpringDescription/SpringDescription.withDurationAndBounce.html): smooth response `0.5`, damping ratio `1`; snappy response `0.5`, ratio `0.85`; bouncy response `0.5`, ratio `0.7`. Treat these as derived equivalents pending Apple runtime confirmation, not an independently measured Apple implementation guarantee. In particular, do not label the legacy `0.825` default as `.smooth`.

For API adoption, distinguish explicit overloads and deployment targets instead of claiming all bare `.spring()` calls across SDK versions have one unchanging behavior. Built-in sheets own their timing; overriding a token does not automatically retime the system presentation.

### Material / Compose

Verified duration tokens from [MT tokens.xml](https://github.com/material-components/material-components-android/blob/master/lib/java/com/google/android/material/motion/res/values/tokens.xml), all in milliseconds:

| Token family | Values in ordinal order |
| --- | --- |
| short1 / short2 / short3 / short4 | 50 / 100 / 150 / 200 |
| medium1 / medium2 / medium3 / medium4 | 250 / 300 / 350 / 400 |
| long1 / long2 / long3 / long4 | 450 / 500 / 550 / 600 |
| extraLong1 / extraLong2 / extraLong3 / extraLong4 | 700 / 800 / 900 / 1000 |

Verified easing tokens from that same primary source, generated version 34.0.0:

| Token | Curve |
| --- | --- |
| standard | cubic-bezier(0.2, 0, 0, 1) |
| standard-decelerate | cubic-bezier(0, 0, 0, 1) |
| standard-accelerate | cubic-bezier(0.3, 0, 1, 1) |
| emphasized | Path: `M 0,0 C 0.05,0 0.133333,0.06 0.166666,0.4 C 0.208333,0.82 0.25,1 1,1` |
| emphasized-decelerate | cubic-bezier(0.1, 0.7, 0.1, 1) |
| emphasized-accelerate | cubic-bezier(0.3, 0, 0.8, 0.2) |
| legacy / FastOutSlowIn | cubic-bezier(0.4, 0, 0.2, 1) |

The emphasized path has multiple segments; a single cubic is not an exact substitute. Older search-indexed token guidance shows emphasized-decelerate `(0.05,0.7,0.1,1)` and emphasized-accelerate `(0.3,0,0.8,0.15)`. The official legacy page was JS-only during this read, so those older coordinates are **unverified here as historical official values** and must not silently replace the verified current Android tokens. Record the chosen source/version in MOTION.md.

Duration tokens do not assign a universal duration to every use of a curve. **Proposed pairings** for this skill's compatibility mode: standard/small change 200 ms, standard decelerate/enter 250 ms, standard accelerate/exit 150 ms; emphasized/on-screen morph 500 ms, emphasized decelerate/large enter 400 ms, emphasized accelerate/large exit 200 ms. These values select tokens above; their assignment is a proposal, not a quote from an unreachable guideline.

The [Material overview](https://m3.material.io/styles/motion) says the physics system introduced with M3 Expressive is replacing easing/duration. Verified spring pairs below are **damping ratio, stiffness**, not damping coefficient [MT tokens.xml]:

| Scheme | Fast spatial | Default spatial | Slow spatial | Fast effects | Default effects | Slow effects |
| --- | --- | --- | --- | --- | --- | --- |
| standard | 0.9, 1400 | 0.9, 700 | 0.9, 300 | 1, 3800 | 1, 1600 | 1, 800 |
| expressive | 0.6, 800 | 0.8, 380 | 0.8, 200 | 1, 3800 | 1, 1600 | 1, 800 |

Use spatial springs for position/size; effects springs avoid overshooting opacity and color. These are Material theme choices, distinct from Compose core defaults.

| Compose core default / constant | Verified value | Source |
| --- | --- | --- |
| `spring()` | dampingRatio = `Spring.DampingRatioNoBouncy` = 1; stiffness = `Spring.StiffnessMedium` = 1500; visibilityThreshold = null | [C AnimationSpec.kt](https://github.com/androidx/androidx/blob/androidx-main/compose/animation/animation-core/src/commonMain/kotlin/androidx/compose/animation/core/AnimationSpec.kt) and [C constants](https://github.com/androidx/androidx/blob/androidx-main/compose/animation/animation-core/src/commonMain/kotlin/androidx/compose/animation/core/VectorizedAnimationSpec.kt) |
| `tween()` | durationMillis = 300, delayMillis = 0, easing = FastOutSlowInEasing | Same source. Core tween default is the legacy curve, not M3 standard. |
| DampingRatioHighBouncy / MediumBouncy / LowBouncy / NoBouncy | 0.2 / 0.5 / 0.75 / 1 | C constants |
| StiffnessHigh / Medium / MediumLow / Low / VeryLow | 10000 / 1500 / 400 / 200 / 50 | C constants |

### Flutter and React Native

| Platform / API | Verified defaults and mapping | Source |
| --- | --- | --- |
| Flutter `AnimationController.animateTo` | Default curve `Curves.linear`; duration must come from call or controller, otherwise error. There is no universal Flutter animation duration. | [F animateTo](https://api.flutter.dev/flutter/animation/AnimationController/animateTo.html) |
| Flutter `SpringDescription.withDampingRatio` | Required mass/stiffness; ratio default 1. Damping coefficient is `2 * ratio * sqrt(mass * stiffness)`. | [F constructor](https://api.flutter.dev/flutter/physics/SpringDescription/SpringDescription.withDampingRatio.html) |
| Flutter `SpringDescription.withDurationAndBounce` | duration 500 ms, bounce 0; documented as matching SwiftUI duration/bounce spring. Uses mass 1, stiffness `4*pi*pi*mass / seconds^2`; for nonnegative bounce, ratio `1-bounce`. | [F constructor and implementation](https://api.flutter.dev/flutter/physics/SpringDescription/SpringDescription.withDurationAndBounce.html) |
| Flutter prescribed curves | `Cubic(x1,y1,x2,y2)` for a single cubic; `Curves.easeInOutCubicEmphasized` is a ThreePointCubic. Feed a `CurvedAnimation` or `CurveTween`; use `SpringSimulation` plus `AnimationController.animateWith` for physics. | [F curves](https://api.flutter.dev/flutter/animation/Curves/easeInOutCubicEmphasized-constant.html), [F SpringDescription](https://api.flutter.dev/flutter/physics/SpringDescription-class.html) |
| RN Reanimated 4.x `withSpring` physics | stiffness 900, damping 120, mass 4; velocity 0; overshootClamping false; energyThreshold 6e-9; reduceMotion System. | [R 4.x](https://docs.swmansion.com/react-native-reanimated/docs/api/withSpring/) |
| RN Reanimated 4.x duration spring | perceptual duration 550 ms; actual duration documented as 1.5 times perceptual; dampingRatio 1. Choose physics OR duration configuration; do not mix stiffness/damping with duration/dampingRatio. | R 4.x |
| RN Reanimated `withTiming` | duration 300 ms; `Easing.inOut(Easing.quad)`. Use explicit `Easing.bezier(...)` to apply a preset cubic. | [R customization](https://docs.swmansion.com/react-native-reanimated/docs/fundamentals/customizing-animation/) |
| RN Reanimated 3.x physics | mass 1, damping 10, stiffness 100; velocity 0; overshootClamping false; restDisplacementThreshold 0.01; restSpeedThreshold 2. | [R 3.x](https://docs.swmansion.com/react-native-reanimated/docs/3.x/animations/withSpring/). Do not silently use these as 4.x defaults. |

For custom tween curves map the same control points to SwiftUI `Animation.timingCurve`, Flutter `Cubic`, Reanimated `Easing.bezier`, and Compose `CubicBezierEasing`. Multi-segment emphasized motion needs a path/custom easing or an explicitly recorded approximation. For springs, use physical parameters and carry velocity; a bezier can approximate a trace but cannot preserve a spring's interruption behavior.

## Five personality drafts

**Everything in this section is proposed mobile-ui-taste policy**, including duration assignments, haptics selections, stagger limits, and the choice of spring. Referenced curves and Material springs retain the verified definitions above. Test the drafts on devices before promoting them to defaults. Durations below are milliseconds; spring response is seconds. A spring's settling time is not the duration token.

### Common adapter contract (proposed)

Each profile supplies mass `m`, stiffness `k`, and damping ratio `z`. Flutter's verified formula above gives coefficient `c = 2*z*sqrt(m*k)`. Use:

- Flutter: `SpringDescription.withDampingRatio(mass:m, stiffness:k, ratio:z)` and `SpringSimulation(description, current, target, releaseVelocity)`; preserve the controller's current state.
- Reanimated: `withSpring(target, {mass:m, stiffness:k, damping:2*z*Math.sqrt(m*k), reduceMotion:ReduceMotion.System})`; explicitly set these across versions. Keep alpha/color on nonovershooting timing/effects tokens.
- Compose: `spring(dampingRatio=z, stiffness=k)` uses a normalized mass; these profiles all choose mass 1. `Animatable` or the relevant interruptible state animation supplies current state/velocity.
- SwiftUI: proposed response equivalent `R = 2*pi/sqrt(k/m)` and `.spring(response:R, dampingFraction:z, blendDuration:0)`. For modern named defaults use the named API when specified below. Mathematical matching does not guarantee matching stopping thresholds or native component behavior; verify traces and interruptions.

| Personality | micro / short / medium / long | Spring m / k / z | SwiftUI custom equivalent | Flutter / RN / Compose equivalent |
| --- | --- | --- | --- | --- |
| calm | 120 / 200 / 320 / 450 | 1 / 225 / 1 | response `2*pi/15`, dampingFraction 1; modern `.smooth(duration:0.45)` is a separate proposed feel option, not the identical physics | Common adapter with k=225, z=1; RN damping 30 |
| snappy | 80 / 140 / 220 / 300 | 1 / 625 / 0.9 | response `2*pi/25`, dampingFraction 0.9 | Common adapter with k=625, z=0.9; RN damping 45 |
| playful | 120 / 200 / 320 / 500 | 1 / 400 / 0.65 | response `2*pi/20`, dampingFraction 0.65 | Common adapter with k=400, z=0.65; RN damping 26 |
| native-ios | 100 / 180 / 300 / 500 | 1 / `4*pi*pi/(0.5*0.5)` / 1 | Prefer `.smooth` for custom neutral motion; proposed physical equivalent response 0.5, dampingFraction 1. Keep legacy explicit spring separate. | Flutter duration 500 ms / bounce 0; RN common adapter with table k/z; Compose same k/z |
| material-3 | 100 / 200 / 300 / 500 | 1 / 700 / 0.9 (verified standard default spatial, proposed selection) | response `2*pi/sqrt(700)`, dampingFraction 0.9 | Common adapter k=700,z=0.9; Compose prefer MaterialTheme motion scheme when supported; RN damping `1.8*sqrt(700)` |

### calm

- **Intent and curves:** low distraction for reading, health journaling, or finance tasks. Entry/feedback curve `(0.2,0,0,1)`; on-screen movement `(0.4,0,0.2,1)`. Use the table's critically damped spring after direct manipulation.
- **Sheet:** medium open / short close, starting at its lower edge, scrim in parallel. Drag follows touch; spring settles or cancels. Prefer system sheets and preserve their native timing.
- **Page:** medium directional navigation within a hierarchy, short dissolve between unrelated destinations. Preserve interactive back.
- **Shared element:** long duration, stationary text while the image/container changes bounds; omit when identity is ambiguous.
- **List stagger:** off by default; optional 30 ms per item with total start delay capped at 90 ms, first presentation only. Items remain usable throughout.
- **Press:** color/elevation feedback over micro; no scale by default. Release/cancel restores the normal state without delayed activation.
- **Skeleton to content:** short opacity transition in reserved bounds; no traveling shimmer or item cascade by default.
- **Haptics:** selection for meaningful discrete value changes; optional soft impact when a dragged object settles; success/warning/error notification patterns only for corresponding outcomes; no routine tap or page haptic.
- **Reduced motion:** immediate state/layout update, optional 100 ms opacity change; remove spatial transitions, spring movement, stagger, and shimmer. Announce status; haptics remain separately optional.

### snappy

- **Intent and curves:** efficient task completion. Entry/feedback `(0.23,1,0.32,1)` from E/ER; on-screen movement `(0.2,0,0,1)` from MT. Use its stiff, lightly underdamped spring for gesture settling.
- **Sheet:** medium open / short close; use long only for a large custom sheet when readability demands it. Scrim starts with presentation.
- **Page:** medium push/pop, short destination replacement; never queue taps behind the animation.
- **Shared element:** long maximum timeline for explicit morphs; skip shared transition when it would delay a repetitive task.
- **List stagger:** off in recurring lists; optional 20 ms with total start delay capped at 60 ms on first arrival.
- **Press:** scale to 0.98 over micro, spring back on release; color state appears immediately. Disabled controls do not animate as if activated.
- **Skeleton to content:** short dissolve with dimensions held, no extra wait to exhibit the skeleton.
- **Haptics:** selection tick for committed selection; light or rigid impact at a meaningful snap; notifications for success/warning/error. No repeated buzz on typing or navigation.
- **Reduced motion:** immediate positional change, optional 80 ms fade/color transition; remove scaling, spring travel, shimmer, and stagger. Preserve focus and status announcements.

### playful

- **Intent and curves:** expressive consumer experiences with restraint on routine actions. Entry `(0.23,1,0.32,1)`; on-screen morph `(0.77,0,0.175,1)` from E/ER. Use the bouncier spring for isolated spatial objects, not text, color, or opacity.
- **Sheet:** medium open / short close; spring settlement for a dragged sheet, with no repeated overshoot at screen edges. Built-in sheet behavior takes priority.
- **Page:** medium for ordinary navigation; long permitted for a rare onboarding or completion scene. No bounce on every back action.
- **Shared element:** long spring-driven container/image morph with synchronized nonovershooting content fade.
- **List stagger:** 40 ms with total start delay capped at 160 ms, first entry only. Scroll and selection remain active.
- **Press:** scale to 0.96 over micro, spring release. Do not transform a large reading surface just because it contains a button.
- **Skeleton to content:** short fade in stable layout; optional medium emphasis on a single newly completed item, no bouncing paragraph reveal.
- **Haptics:** light impact on an intentional playful press; selection on stepping; medium impact at a substantial snap. Semantic success/warning/error patterns for outcomes; heavy only for a deliberately weighty collision metaphor, never as generic delight.
- **Reduced motion:** no bounce, parallax, spatial morph, shake, or cascade; optional 100 ms opacity/color transition and static success illustration. Outcomes remain available as text and accessible announcements.

### native-ios

- **Intent and curves:** system controls, `NavigationStack`, native gestures, and `.sheet` own their motion. For custom surfaces use `.smooth`; `.snappy` for compact reactive spatial feedback, `.bouncy` only for rare playful emphasis. Their defaults are in AS above. Tween fallback for custom drawers `(0.32,0.72,0,1)` comes from E/ER's Ionic-like recipe, **not an Apple-published sheet constant**.
- **Sheet:** native `.sheet` with `.presentationDetents([.medium,.large])` when both sizes serve the content. No custom timing override. Custom fallback medium open / short close; retain a clear dismiss control and safe-area padding.
- **Page:** native push/pop and interactive edge back; custom fallback medium directional transition. Do not overlay a second full-screen animation on native navigation.
- **Shared element:** system navigation transition when deployment target supports it, otherwise custom matched geometry with long spring pace. Maintain identity and accessibility focus across the destination.
- **List stagger:** none for native list updates; optional 30 ms with total start delay capped at 90 ms for a rare custom onboarding group.
- **Press:** standard button state first; custom micro highlight, optional scale 0.98 with `.snappy` restoration for a custom tactile control.
- **Skeleton to content:** short crossfade with stable layout and loading announcement; never add a mandatory minimum wait.
- **Haptics:** let standard controls produce their own haptics. Custom changing values use selection, a soft/light object snap uses impact, task outcomes use notification success/warning/error. Avoid duplicating system feedback or firing a haptic merely because a sheet opened.
- **Reduced motion:** trust system components and separately branch custom motion on `accessibilityReduceMotion`; replace custom spatial effects with an immediate layout change or optional 100 ms fade. Do not remove the dismiss/back affordance.

### material-3

- **Intent and curves:** default to the standard physics scheme for this draft; let an app explicitly choose expressive as an override. Spatial spring uses the profile table; effects use verified MT default-effects pair z=1,k=1600. Use fast/slow scheme tokens for smaller/larger movement. Duration compatibility mode uses standard `(0.2,0,0,1)`, the MT emphasized path, and current MT emphasized decelerate/accelerate values above.
- **Sheet:** use Material's sheet component and its motion scheme. Custom compatibility fallback: 400 ms emphasized decelerate open / 200 ms emphasized accelerate close; scrim uses a nonovershooting effects transition. Retain back dismissal and drag handle when resizable.
- **Page:** shared axis for ordered related steps; fade-through for unrelated top-level destinations. Compatibility fallback medium; reverse the navigation direction on return and support predictive back through the navigation stack.
- **Shared element:** container transform for a card/FAB becoming a detail surface; compatibility fallback long; transform bounds/shape/elevation coherently rather than merely sliding duplicate images.
- **List stagger:** none in standard lists; optional 30 ms with total start delay capped at 120 ms for a first-entry group.
- **Press:** native ripple/state layer; micro effects change. Do not add a competing scale pulse to standard Material controls.
- **Skeleton to content:** short fade-through or dissolve in reserved bounds; no spatial spring on alpha. Keep prior useful content visible during background refresh.
- **Haptics:** use Android semantic selection/threshold/confirm/reject feedback where the platform supports it; long press feedback for actual long-press activation. No custom haptic on each ripple. Flutter/RN adapters must check available platform capabilities; iOS counterparts use AH selection/impact/notification semantics, not identical waveforms.
- **Reduced motion:** honor system animation settings and explicitly remove custom shared-axis movement, scaling, and stagger; optional 100 ms fade or immediate swap. Verify the navigation and sheet library behavior with motion disabled rather than assuming the theme handles custom code.

### Haptics adapter notes (proposed implementation direction)

Expose semantic actions such as selection, objectSnap, success, warning, error, and longPress, plus a user preference. On iOS map to `UISelectionFeedbackGenerator`, `UIImpactFeedbackGenerator(style:)`, and `UINotificationFeedbackGenerator`; SwiftUI can wrap equivalent semantic feedback APIs when supported. AH distinguishes object weight (light/medium/heavy) from material feel (soft/rigid): these are not five evenly spaced intensities. Flutter can use `HapticFeedback` for supported simple events; richer semantic outcomes may need a maintained platform adapter. RN needs an explicit native haptics adapter; Reanimated itself is not a haptics library. Compose should route through platform haptic facilities and available semantic feedback types. Check API availability and device support before claiming parity. Never invent pulse lengths or substitute a heavy impact for an error notification just because it is easy to call.

## Material transition patterns and implementation entry points

| Pattern | When it communicates the right relationship | API mapping / limitations |
| --- | --- | --- |
| Container transform | A contained object expands into a destination; preserve the originating container's identity | MT `MaterialContainerTransform` (Android Views); Flutter animations package `OpenContainer`; Compose shared-transition bounds APIs plus shape/elevation/content choreography; SwiftUI matched geometry/custom navigation transition; RN measured bounds + Reanimated or a navigation-supported shared-element solution. The latter three are proposed implementations, not identically named platform primitives. |
| Shared axis | Related ordered steps or hierarchy; outgoing/incoming share direction on the horizontal, vertical, or depth axis | MT `MaterialSharedAxis`; Flutter `SharedAxisTransition`; Compose `AnimatedContent`/navigation transitions; SwiftUI transitions; RN navigation/Reanimated compositions. Reverse direction on return. |
| Fade-through | Unrelated destinations, such as separate bottom navigation tasks; outgoing content fades before incoming content appears | MT `MaterialFadeThrough`; Flutter `FadeThroughTransition` and `PageTransitionSwitcher`; implement staged opacity in other frameworks without blocking input or losing focus. Reduced-motion variant omits the incoming scale. |

Pattern definitions come from [MT Motion.md](https://github.com/material-components/material-components-android/blob/master/docs/theming/Motion.md) and [official Material motion codelab](https://developer.android.google.cn/codelabs/material-motion-android). Flutter names are verified in [FM](https://pub.dev/documentation/animations/latest/animations/). Do not confuse Android Views classes with built-in Compose APIs or assume a Reanimated shared-element feature is production-ready without checking the installed version and navigation support.

## Interaction checklist for mobile

The following is proposed mobile-ui-taste acceptance coverage, informed by [W], [J], [A], [AH], [AA], [AD], [MT], and [CA]. Numeric target minima are sourced explicitly.

- **Gesture discoverability:** show a handle for a draggable sheet, visible actions for swipe-only tasks, and a menu/button alternative to long press. Indicate draggable reorder affordances. Provide a visible back/dismiss action. Do not require a tutorial to discover the primary task.
- **Gesture correctness:** distinguish tap from drag; resolve horizontal swipes against vertical scrolling; test cancellation, fast flicks, direction reversal, multiple touches, nested scrolls, and boundary resistance. Use platform velocity and distance conventions rather than copying a web threshold. Preserve iOS edge back and Android system/predictive back.
- **Sheets versus full screens:** use sheets for a focused contextual task that can be dismissed without losing orientation. Use full screens for sustained navigation, complex editing, or content that needs the whole viewport. Expand/scroll sheets for large text and keyboard access; allow cancellation with a clear policy for unsaved changes. Test each detent and scroll boundary, not only its initial height.
- **Thumb reach:** keep frequent actions reachable in the lower interaction area when consistent with platform patterns; avoid placing competing destructive actions beside a primary bottom action. Test left/right hand use and large phones. This is a proposed ergonomic check, not a universal numerical thumb zone.
- **Tap targets:** adopt **44 × 44 pt on iOS** as the skill's minimum contract ([Apple Buttons](https://developer.apple.com/design/human-interface-guidelines/buttons)); **48 × 48 dp on Android** ([CA](https://developer.android.com/develop/ui/compose/accessibility/api-defaults)). Visible icons can be smaller if the nonoverlapping hit area meets the contract. Audit actual hit testing, including expanded targets, rather than assuming visual size equals interactive size.
- **Safe areas and IME:** respect cutouts, system bars, home indicator, gesture navigation insets, and keyboard insets. Ensure bottom controls, focused fields, errors, and sheet dismiss actions remain reachable. Test rotation, resizable windows, and compact heights.
- **Dynamic Type / font scaling:** use platform text styles and scalable units; verify enlarged text, multiline labels, long translations, RTL, truncation, and reflow. Do not lock a sheet/control height around a short English label. [AA]
- **Control feedback:** cover idle, pressed, focused, selected, disabled, loading, success, and error. Confirm on release where appropriate; cancel on drag-away. Avoid duplicate submission and avoid success-looking feedback before completion. Disabled styling must remain legible and understandable.
- **Loading:** show useful progress when known; otherwise a meaningful busy state and retained context. Skeletons should match likely structure without pretending data is present. Stop background animation when it has no purpose. Support cancellation or continued use when feasible.
- **Empty/error/offline:** distinguish no data, no results, permission denied, offline, and failed load. Offer a relevant next action, retry or permission explanation, preserve input, and explain whether an action saved. Never use endless loading as the error state.
- **Optimistic actions:** show the tentative result promptly when safe, prevent conflicting operations, and restore the prior state with an understandable error if persistence fails. [W]
- **Undo versus confirm:** prefer undo for reversible low-cost actions; require explicit confirmation for consequential irreversible actions. Confirmations name the object and consequence. Do not interrupt routine reversible work with repeated dialogs. Undo must remain accessible beyond a fleeting motion cue; timing must respect accessibility needs.
- **Accessibility:** meaningful names/roles/values, selected/expanded/busy semantics, logical reading/focus order, modal focus management, focus restoration, status announcements, noncolor state cues, contrast in both themes, VoiceOver/TalkBack, switch access, and external keyboard. Gesture actions need accessible alternatives. Audit motion and haptics disabled independently. Never equate no haptics with no feedback.
- **Touch versus pointer:** never make hover necessary. If mobile also accepts a mouse/trackpad, keep its hover state distinct from selection. Ensure overlays do not unintentionally scroll the content behind them. [J]

## What to borrow for the skill's structure

These are original structural proposals inspired by the named sources; they do not import their restrictions or workflow verbatim.

| Borrowing | Source | Adaptation for mobile-ui-taste / completion criterion |
| --- | --- | --- |
| Reconnaissance before judgment | E; I | Identify framework, native component/navigation owners, token files, rendered routes, and gallery scope. Complete when every selected screen has an owner and evidence record. |
| Explicit phases with stop/completion criteria | E | Gallery inventory → visual synthesis → motion/interaction selection → theme generation → integration → render/compare. A phase is complete only when its artifact and uncertainty list exist. |
| Scope/depth invocation variants | E | Proposed `extract`, `build`, `audit`, `reconcile`, and `motion <personality>` variants; optional quick/deep coverage. Keep them mobile-only and define exactly which outputs each updates. |
| Contract, runtime, correction proof | I | Trace DESIGN/MOTION/INTERACTIONS/RULES decisions through generated theme and component to the rendered state. Similar filenames or token names are insufficient evidence. Require one determinable correction. |
| Falsification before reporting | I; E | Reopen evidence and check platform behavior, intentional exceptions, stale docs, and duplicate root causes. Unsupported candidates become questions/unknowns, not defects. |
| Compact evidence-rich findings | I; ER; J | Proposed columns: severity, screen/state, governing rule, observed evidence, owner/location, correction, confidence, verification status. Include visual artifact references and frame timestamps for motion. Prioritize interaction/accessibility failure above decorative polish. |
| Self-contained plans and version stamps | E; I | Record source commit, exact files/tokens, reusable owner, changes, exclusions, validation, and invalidating assumptions. Plans must work without this chat. |
| Explicit inspected coverage / unverified states | J | List devices, themes, font scale, input modes, states, gestures and motion settings inspected. Never claim a pass for unrendered or untested coverage. |
| State-pattern reference library | W | Keep compact mobile recipes for loading, selection, error/retry, optimistic rollback, pull-to-refresh and confirmation. Separate state behavior from motion personality. |
| Small verdict and next action | ER; I | Fail the build contract on proven blocking deviations; allow an explicit no-findings result. Keep proposals separate from violations so opinion is not mistaken for a requirement. |

### Proposed proof loop for every UI build

1. Record the chosen screen/state, platform, device size, theme, text scale, locale, motion preference, source commit, and relevant rule IDs. Keep private gallery images local; public notes only reference their local identifiers.
2. Trace the rule to its theme token/component and render the real app. Compare matched viewport/state captures for appearance, not arbitrary screenshots from different routes or font settings.
3. For motion, record an actual transition or deterministic sampled frames: initial, intermediate, settled, interrupted, and reversed. Compare direction, origin, timing, overshoot, input availability, and focus behavior against MOTION.md. A static endpoint comparison cannot prove a spring or gesture.
4. Exercise sheet drag/cancel, back navigation, repeated taps, list updates, loading-to-content, failure/rollback, and reduced-motion variants. Haptics need hardware verification; an emulator capture cannot prove tactile feedback.
5. Report each deviation with governing rule, observed artifact, owner, confidence, and one correction. If the renderer, device, or hardware path is unavailable, mark that specific check unverified; do not fabricate a pass.
6. Fix in the existing owner, rerender affected states, and record the result. End only when required comparisons pass or remaining limitations are explicit. Exact visual tolerances, sample times, gesture thresholds, and performance budgets must be sourced or accepted as proposed project values before enforcement.

## Remaining verification before shipping these drafts

- Run Apple `Spring` property conversions on the supported SDK to confirm the derived named-spring equivalents and availability; no Swift execution occurred here.
- Pin Material/Flutter/Compose source revisions and installed RN/Reanimated versions when implementing; the framework source links above track branches and can change after this reading date.
- Test each profile on real devices, including interruption, screen readers, font scaling, low performance conditions, motion disabled, and haptics disabled. No mobile app was built or rendered as part of this research-only task.
- Decide whether material-3 defaults to the standard or expressive scheme in the final product contract. This draft deliberately selects standard; expressive parameters are included as verified alternatives.
