---
name: mobile-ui-taste
description: >-
  Set up an app with Mobile UI Taste, then build and review mobile screens,
  sheets and components in Flutter, React Native, SwiftUI and Jetpack Compose.
  Keep DESIGN.md, MOTION.md, INTERACTIONS.md and RULES.md up to date with shared
  code, motion and interactions. Distill a private inspiration gallery of
  manually saved Dribbble, Pinterest and Mobbin screenshots into design
  contracts and theme code; reuse an existing twin, render and compare every
  UI build. Mobile apps only.
---

# Mobile UI Taste

Turn a private local gallery into a documented mobile design system, then keep
new UI consistent by comparing it with an existing screen doing the same job.
Uses the agent's own vision and local code. No network, scraping, account,
paid MCP, or external design service is required or used by this workflow.

## Choose a mode

Infer the mode from the request; use `build` for an ordinary UI task. Read only
the references needed for that mode. Root documents belong to the user's app.

| Mode | Input | Output |
| --- | --- | --- |
| `setup` | Mobile app repo and agent context | Protected gallery, agent instructions, next step |
| `gallery` | Local PNG/JPG/WebP files and optional folder notes | `.design/gallery/INDEX.md` |
| `distill` | Gallery index, code tokens, motion choice | `DESIGN.md`, `MOTION.md`, `INTERACTIONS.md`, `RULES.md` |
| `tokens` | Design and motion contracts, target stack | Shared theme code |
| `build` | A mobile UI task | Integrated UI, compared renders, report |
| `review` | Diff or screen and governing contracts | Read-only findings table |
| `redesign` | Gallery and explicit opt-in | Staged component migration plan |

## Hard rules

1. **Mobile only.** Support Flutter, React Native, SwiftUI, and Jetpack Compose; do not apply these recipes to websites or desktop UI.
2. **Keep the gallery private.** Add `/.design/gallery/` to the app's `.gitignore` before indexing. Never fetch, commit, ship, or trace reference screenshots pixel-for-pixel.
3. **Code wins.** Read existing theme and component owners first. Mark code-backed values **Defined** with locations; gallery-derived choices **Provisional (source: <image>)**. Record conflicts instead of silently replacing code.
4. **Reuse the twin.** Find a screen doing the same job, reuse its shared parts, and extend the owner when necessary. Never fork a feature-local lookalike.
5. **Use tokens.** Put styling and motion in shared tokens/components, not feature-local literals. `build` updates DESIGN.md, MOTION.md, INTERACTIONS.md or RULES.md in the same change whenever a shared token, component, motion or interaction changes.
6. **Images do not specify motion.** Select `calm`, `snappy`, `playful`, `native-ios`, or `material-3`; record proposed values and preserve native behavior and accessibility settings.
7. **Reference means intent.** Transfer the job, information grouping, and order into the app's own visual language. A gallery does not authorize redesign; `redesign` needs explicit opt-in.
8. **Cover interaction states.** Verify gestures, loading, empty, error, input preservation, large text, safe areas, and reduced motion. Follow [interactions](references/interactions.md) and [copy rules](references/rules.md).
9. **Render before claiming completion.** Open matched PNGs of the change and twin, fix proven deviations, and rerender. Compilation alone is insufficient. Record unavailable rendering or hardware checks as unverified.
10. **Prove review findings.** Reopen evidence and try to disprove each finding using native behavior, intentional exceptions, stale docs, and actual runtime ownership before reporting it.

## Workflows

### setup (once per app)

1. **Detect:** read [setup](references/setup.md), detect Flutter, React Native, SwiftUI or Compose from project files, and locate contracts at the detected app root and theme owners. Complete when the stack, contract paths or absences, and active theme owners are recorded.
2. **Protect the gallery:** create `.design/gallery/` if missing and idempotently add `/.design/gallery/` to `.gitignore`. Complete when the directory exists and Git ignores its contents.
3. **Make the skill load every time:** write the marked mandatory block from the setup guide to `CLAUDE.md`, creating it if missing; also update `AGENTS.md` if present or if the user uses Codex or other agents. Substitute the detected app's concrete repo-relative contract path in the block, or "next to this file" when the instruction file is at the app root. Replace the block in place on reruns, preserving other instructions. Complete when each applicable file has exactly one current block pointing to the app's contracts.
4. **Next step:** if no contracts exist, tell the user to run `mobile-ui-taste gallery` then `mobile-ui-taste distill`; if contracts exist but no snapshot harness does, point to the stack's verification guide below. Complete when the next action and any missing contracts or harness are explicit. Setup never changes UI code or fetches anything.

### gallery

1. **Inventory:** read [gallery](references/gallery.md), ignore the folder, enumerate supported images, and read folder notes as context. Complete when every image has an ID and inaccessible files are listed.
2. **Observe:** open each image with vision; record screen type, patterns, approximate swatches, type character, shape, density, mood, and uncertainty. Do not infer fonts or exact dimensions as facts. Complete when each readable image has an evidence entry.
3. **Index:** write the private `INDEX.md`, grouping recurring traits and contradictions. Complete when entries resolve to real local files and no image or index is staged for Git.

### distill

1. **Audit code:** read [distill](references/distill.md), inspect token definitions and their actual component usage. Complete when each existing role has an owner and conflicts are recorded.
2. **Synthesize:** cluster gallery traits into missing semantic roles using the [DESIGN.md template](references/design-md-template.md). Complete when each choice has Defined or Provisional provenance and a not-adopted list explains conflicts.
3. **Specify behavior:** choose a named [motion preset](references/motion-presets.md), then fill `MOTION.md`, [INTERACTIONS.md](references/interactions.md), and [RULES.md](references/rules.md). If no choice is given, propose a personality suited to the platform/task and label it proposed. Complete when state, motion, reduced-motion, and haptics policies are explicit.
4. **Reconcile:** cross-check all documents against code, retaining a drift list rather than changing UI in this mode. Complete when the four documents agree and unresolved decisions are visible.

### tokens

1. **Map:** read the stack's token guide below; map semantic roles to existing theme owners and check SDK/package versions. Complete when there is one owner for each role and provisional additions are identified.
2. **Generate and integrate:** extend theme code from `DESIGN.md` and `MOTION.md`; keep native control semantics. Complete when consumers use the shared theme and applicable static/build checks pass.
3. **Verify:** render representative components with the matching verification guide. Complete when theme variants and large text are inspected, or specific unavailable checks are reported as unverified.

### build (default)

1. **Read the contract:** inspect the relevant root documents and current code. If absent, derive a minimal code-backed contract; document gaps as provisional instead of inventing a new style. Complete when the requested job, states, and governing rules are named.
2. **Find the twin:** use [find-the-twin](references/find-the-twin.md). Complete when the closest screen/component, owner paths, and structural similarities are recorded. If none exists, document that fact and nominate a shared pattern from the contract as the baseline.
3. **Plan from parts:** list reused parts, owner extensions, and approved deviations. Complete when every new element maps to an owner or a justified shared addition.
4. **Build:** implement in existing owners, keep behavior tests appropriate to the change, and update affected contracts. Complete when state behavior and static/build checks pass.
5. **Render and compare:** use the stack verification guide; capture change and twin with matching viewport, theme, text scale, locale, and state. Open both PNGs; check anatomy, type, spacing, wrapping, states, and accidental one-off parts. For motion inspect sampled frames or a recording, including interruption and reversal; PNG endpoints cannot prove timing. Complete when deviations are corrected and rerendered or explicitly unresolved with evidence.
6. **Update contracts:**
   1. List every shared token, component, motion or interaction behaviour added or altered by this change.
   2. Update each governing file (`DESIGN.md`, `MOTION.md`, `INTERACTIONS.md` or `RULES.md`), retaining or assigning entry IDs. Mark each entry **Defined** with its code location once it exists in shared code, or **Provisional** if it is only proposed.
   3. Append observed code/document drift to the `DESIGN.md` drift list without fixing unrelated code.
   4. If `DESIGN.md` does not exist, create a minimal code-backed `DESIGN.md`, whatever other contracts exist. Include the changed entries with provenance and owners, a drift section, and the note "run distill for a full system".
   Complete when every listed shared change appears in a contract, or the report says "no contract changes" with a reason.
7. **Report:** use the template below. A blocked renderer means visual verification remains incomplete; report the blocker and next command without claiming a visual pass.

### review

1. **Scope:** identify changed surfaces, contracts, and actual render paths. Complete when inspected and uninspected coverage is listed.
2. **Inspect:** compare evidence against the twin and contracts; use the [failure catalog](references/anti-patterns.md). Complete when each candidate has a rule, owner, artifact, and correction.
3. **Falsify:** reopen evidence and seek counterexamples. Merge duplicate root causes; discard unsupported candidates. Complete when every remaining finding survives reinspection.
4. **Report only:** return the findings table and coverage; do not edit code. Complete when findings distinguish proven violations, proposals, and unknowns. An explicit no-findings result is valid.

### redesign (explicit opt-in)

1. **Confirm scope from the request:** identify the requested visual migration; without opt-in use distill/review instead. Complete when the migration goal and exclusions are explicit.
2. **Plan:** compare gallery intent with code, list proposed contract changes and dependencies, and order work one shared component at a time. Complete when each stage has an owner, before/after render plan, acceptance criteria, and rollback.
3. **Deliver plan:** do not mutate UI unless implementation is also requested. When authorized, adopt each component through the build loop and migrate consumers before continuing. Complete when the plan is reviewable, or the requested stages pass their render gates.

## Invocation variants

| Request | Scope |
| --- | --- |
| `mobile-ui-taste setup` | Configure the app once without changing UI code |
| `mobile-ui-taste gallery` | Index all supported local references |
| `mobile-ui-taste distill calm` | Distill contracts with a proposed calm motion profile |
| `mobile-ui-taste tokens <stack>` | Generate/integrate that stack's theme |
| `mobile-ui-taste build <task>` | Full twin loop for the task |
| `mobile-ui-taste review quick` | Changed surface and directly affected states; list omitted coverage |
| `mobile-ui-taste review deep` | Add themes, large text, edge states, gestures, motion, accessibility |
| `mobile-ui-taste redesign <scope>` | Explicit opt-in to a staged migration plan |

Quick never skips evidence reinspection; deep never implies device/hardware coverage that was not performed.

## Report template

```text
Mode / outcome:
Contract and source revision:
Contract changes: <file → entry IDs added or updated, or "none: built only from existing parts">
Twin compared: <screen/state and owner path, or documented absent>
Coverage: <platform/device/viewport/theme/text scale/locale/states/motion>
PNG paths: <new.png>, <twin.png>, <affected states>
Motion evidence: <recording or frame paths/times; hardware haptics check>
Deviations: <intentional and unresolved, rule + reason>
Drift found: <owner + mismatch + next correction>
Checks run / unverified checks:
Next step: <only if work remains>
```

For review, append:

| Severity | Screen/state | Rule | Evidence/PNG | Owner | Correction | Confidence / verified? |
| --- | --- | --- | --- | --- | --- | --- |
| <impact> | <surface> | <contract ID> | <artifact and observation> | <path> | <specific fix> | <basis or limitation> |

## References

| Read when | Reference |
| --- | --- |
| Setting up an app | [Setup and agent instructions](references/setup.md) |
| Indexing inspiration | [Gallery schema and privacy](references/gallery.md) |
| Creating contracts | [Distillation](references/distill.md), [DESIGN.md skeleton](references/design-md-template.md) |
| Choosing behavior | [Motion presets](references/motion-presets.md), [Interactions](references/interactions.md) |
| Building/reviewing | [Rules](references/rules.md), [Find the twin](references/find-the-twin.md), [Anti-patterns](references/anti-patterns.md) |
| Flutter | [Tokens](references/tokens-flutter.md), [Verification](references/verify-flutter.md), [Snapshot harness](assets/flutter/snapshot_harness.dart) |
| React Native | [Tokens](references/tokens-react-native.md), [Verification](references/verify-react-native.md) |
| SwiftUI | [Tokens](references/tokens-swiftui.md), [Verification](references/verify-swiftui.md) |
| Jetpack Compose | [Tokens](references/tokens-compose.md), [Verification](references/verify-compose.md) |
| Authorized agent handoff | [Orchestration contract](references/orchestration.md) |
| End-to-end illustration | [Worked example](examples/worked-example.md) |
| Attribution and provenance | [Credits](references/credits.md) |

## Related skills

The semantic document shape credits Google's Stitch `design-md`. Motion craft,
state coverage, and evidence-first review draw on Emil Kowalski's
`improve-animations` / `review-animations`, Jakub Krehel's `better-ui`, Seth
Hobson's `interaction-design`, and Julien Thibeaut's `improve-ui`.
See [credits and licences](references/credits.md). These are optional related
skills, not dependencies; mobile-ui-taste does not invoke their tools or fetch their assets.
