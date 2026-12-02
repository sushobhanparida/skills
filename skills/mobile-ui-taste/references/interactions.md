# Mobile interaction contract

Use this checklist for affected states, not just the resting screenshot.
The coverage is proposed mobile-ui-taste policy informed by the [credited sources](credits.md).
Numerical target guidance is linked below; gesture thresholds, timings, and
sheet heights must come from native conventions or be labelled proposed.

| Check | Acceptance evidence |
| --- | --- |
| Discoverable gestures | Visible button/menu alternatives to long press and swipe; clear drag/reorder affordances; visible dismiss/back |
| Gesture correctness | Tap/drag distinction, cancellation, reversal, fast flick, nested scroll, boundary behavior, repeated input; preserve platform back gestures |
| Sheets vs screens | Sheets for a focused contextual task; full screens for sustained navigation/complex editing; document unsaved-change policy |
| Sheet resizing | Test each detent, scroll boundary, keyboard, compact height, and enlarged text; do not assume one fixed sheet height |
| Thumb reach | Frequent actions reachable in lower interaction area where platform patterns support it; test either hand and large phones; separate competing destructive actions |
| Targets | Adopt 44 × 44 pt on iOS and 48 × 48 dp on Android as the skill's minimum contract; inspect actual nonoverlapping hit areas, not icon size |
| Safe areas / keyboard | Respect cutouts, system bars, home indicator, gesture/IME insets; focused fields, errors, footer and dismissal remain reachable |
| Dynamic Type / font scale | Scalable styles, long translations, RTL, enlarged text, reflow; avoid fixed heights that clip labels |
| Feedback | Cover idle, press, focus, selected, disabled, busy, success, failure; activate on appropriate release and cancel drag-away; prevent duplicate submission |
| Loading | Structure-matched skeletons for predictable content, progress when known, contextual busy indicator for an action; no artificial wait or endless loading after error |
| Empty / error / offline | Distinguish no data, no results, permission denial, network failure; meaningful next action; preserve input and explain saved state |
| Optimistic updates | Tentative result, conflict protection, rollback on persistence failure, understandable error |
| Undo vs confirm | Undo for reversible low-cost actions; explicit object/consequence confirmation for irreversible consequential work; accessible recovery beyond fleeting cues |
| Accessibility | Names/roles/values, selected/expanded/busy semantics, logical focus order, modal containment/restoration, announcements, contrast, noncolour cues |
| Assistive input | VoiceOver/TalkBack, switch access and external keyboard where supported; gesture alternatives; no hover-only task |
| Motion / haptics | Respect independent system/user settings; preserve visible feedback; hardware haptics verification and reduced-motion path |
| Overlay behavior | Background content does not scroll accidentally; dismiss/back returns focus to its origin |

Target sources: [Apple Buttons](https://developer.apple.com/design/human-interface-guidelines/buttons)
and [Compose accessibility defaults](https://developer.android.com/develop/ui/compose/accessibility/api-defaults).
For scaling and focus principles see [Apple Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility).
This is paraphrased guidance, not copied platform prose. Enlarged text may
require multiline copy; accessibility takes priority over a preferred one-line subtitle.

## State recipes

- **Content load:** reserve likely structure, expose busy semantics, replace
  with stable content bounds; on failure show retry and retained context.
- **Form:** keep input on failure, associate errors with fields, move/announce
  focus appropriately, show submit progress, prevent repeat submission.
- **Selection:** expose selected values semantically and visually; row and
  embedded control must perform one action, not double-toggle.
- **Refresh:** retain useful content, show refresh progress without blocking
  unrelated tasks, distinguish stale data from a failed initial load.
- **Destructive action:** name the consequence, use reversible undo where
  possible, restore prior state on failed optimistic persistence.

## INTERACTIONS.md template

```markdown
# Interaction contract
Scope: <platforms, routes, states, native owners>
| Job | Pattern / owner | Input / cancellation / back | Focus / semantics | Error / recovery |
| --- | --- | --- | --- | --- |
| <task> | <sheet or screen> | <gesture and visible alternative> | <rules> | <policy> |

## Ergonomics and adaptation
<44 pt / 48 dp hit targets, safe areas/IME, reach, large text, RTL, compact height>
## State coverage
<Idle, selected, disabled, loading, empty, offline, error, retry, rollback>
## Feedback
<Visible/status announcements; link MOTION.md for motion and semantic haptics>
## Verification
<Device/settings/input modes, evidence paths, hardware checks, unverified cases>
## Exceptions
<Rule, scope, reason, owner, next check; distinguish proposed choices from facts>
```
