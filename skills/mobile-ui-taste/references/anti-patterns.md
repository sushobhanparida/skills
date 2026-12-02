# Mobile failure catalog

These are review candidates. Prove the governing rule and runtime path, then
try to falsify the finding before reporting. A documented platform exception
can make a superficially similar pattern correct.

| Symptom | Why it is wrong | Fix |
| --- | --- | --- |
| Header added to an action menu whose twin has rows only | Adds hierarchy and height without explaining scope | Remove it; retain a contextual title only when the task/contract requires one |
| Invented chips around choices or metadata | Creates an unowned selection/status language | Use the shared choice, filter, or status owner and its semantics |
| Native widgets restyled in each feature | Splits geometry, states, and accessibility behavior | Use accepted native theme or shared wrapper; move any needed variant to its owner |
| AI or user text used as a chrome title | Unbounded text breaks stable hierarchy and may expose private content | Use a short task title; put content in a scalable body slot |
| Subtitle ends with one isolated word | Baseline wrapping weakens hierarchy | Rephrase or adjust contracted layout; allow accessible reflow at larger text |
| Reference app colours copied into feature code | Overrides semantic roles and introduces drift | Translate intent through existing tokens; propose palette change only in explicit redesign |
| Work ends at “it compiles” | Build success cannot show clipping, layout, or state defects | Render, open matched PNGs with twin, correct and rerender |
| Spinner replaces predictable content structure | Loses layout context and can make loading feel disconnected | Use a structure-matched skeleton; keep contextual spinner/progress for an action or unknown structure |
| Hand-rolled duplicate of a shared widget | Future fixes and states diverge across owners | Reuse or extend the shared component and migrate the duplicate |
| Motion inferred from a static image | Fabricates timing, physics, and haptics evidence | Select a named proposed preset; verify dynamic traces |
| Bounce applied to paragraph/opacity transitions | Reduces readability or overshoots nonspatial values | Use stable layout and nonovershooting effects; reserve springs for suitable spatial objects |
| Fixed sheet height clips large text or keyboard | Blocks completion for supported settings | Use adaptive layout/scrolling/detents and test focused fields |
| Screenshot pair uses different state or text scale | Makes differences uninterpretable | Recapture with matched metadata and deterministic state |
| Error discards typed input | Makes recovery costly and hides persistence state | Preserve input, show field/context error, offer retry |
| Gesture has no accessible alternative | Excludes people who cannot perform it | Add a visible/semantic action and test assistive input |
