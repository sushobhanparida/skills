# Set up Mobile UI Taste

Run `mobile-ui-taste setup` once in the app repository, and rerun it when agent
instructions need refreshing. Work locally; setup never changes UI code and
never fetches anything, including packages, screenshots or remote references.

## Detect the app

Inspect project files rather than guessing from folder names:

| Stack | Detection signals | Theme owners to trace | Verification guide |
| --- | --- | --- | --- |
| Flutter | `pubspec.yaml` with the Flutter SDK, `lib/`, Dart widgets | Active `ThemeData`, `ColorScheme`, `ThemeExtension` and shared widgets | [Flutter](verify-flutter.md) |
| React Native | `package.json` with `react-native` or Expo plus native/mobile entry points | Theme provider, semantic token modules and shared native components | [React Native](verify-react-native.md) |
| SwiftUI | Xcode project/workspace or Swift package with `import SwiftUI` and app/view sources | Environment values, asset colours, typography and shared View styles | [SwiftUI](verify-swiftui.md) |
| Jetpack Compose | Gradle Android configuration with Compose enabled and Kotlin `@Composable` sources | `MaterialTheme`, colour/type/shape schemes and shared composables | [Compose](verify-compose.md) |

In a monorepo, identify the intended app and its instruction/contract root;
do not configure unrelated apps. Report multiple stacks or uncertain ownership
instead of assigning an arbitrary one. Locate `DESIGN.md`, `MOTION.md`,
`INTERACTIONS.md` and `RULES.md` at that root, record missing files, and trace
theme definitions to their active consumers. Detect any existing snapshot
harness using the matching verification guide; a dependency alone is not a
working harness. Complete when the stack, contracts, theme owners and harness
status have evidence or an explicit unknown.

## Protect the gallery

Create `.design/gallery/` if absent. Add the exact line `/.design/gallery/`
to the app root's `.gitignore` only if that line is absent; create the file if
needed and preserve its other entries and newline style. Ensure an existing
negation does not leave gallery contents unignored. Check Git's ignore result
for a prospective file in that directory. If gallery files are already tracked,
report them: an ignore rule does not untrack files. Do not delete or untrack
the user's files as part of setup. Complete when the folder exists and its
contents are ignored, or a concrete existing tracking/ignore conflict is reported.

## Make the skill load every time

Always update `CLAUDE.md`, creating it if missing. Also update `AGENTS.md` when
it already exists or the user's agent context includes Codex or other agents;
create it in the latter case. In the standard block below, setup substitutes
`<detected-app-path>` with the detected contract directory relative to the Git
repository root, for example `apps/mobile/` or `./` for a root-level app. Write
the concrete path into each block; never leave the placeholder. When an
instruction file sits in the app root, setup may instead replace
"in `<detected-app-path>` (relative to the repository root)" with "next to this
file". Keep the markers and all other block wording standard:

```markdown
<!-- mobile-ui-taste:start -->
## Mobile UI (mandatory)
For any change users can see (screens, sheets, components, states, motion, on-screen copy), load the `mobile-ui-taste` skill and follow its `build` workflow. The design contracts are DESIGN.md, MOTION.md, INTERACTIONS.md and RULES.md in `<detected-app-path>` (relative to the repository root). When a change adds or alters a shared token, component, motion or interaction, update those files in the same change. Render and compare before reporting.
<!-- mobile-ui-taste:end -->
```

Preserve unrelated instructions and the file's newline style. If there is no
block, append it with a separating newline. If there is one complete marked
block, replace it in place. If there are multiple complete blocks, replace the
first and remove only the extra marked blocks. Never append a second block.
If markers are unmatched or nested, report the malformed block instead of
overwriting surrounding user instructions. A rerun on correctly configured
files produces no diff. Complete when each applicable instruction file has
exactly one current block, or a malformed-marker blocker is explicit.

## Give the next step

If no contracts exist, direct the user to `mobile-ui-taste gallery` and then
`mobile-ui-taste distill` to establish the system. If any contracts exist but
no snapshot harness does, link the detected stack's verification guide above.
For partial contracts, name the gaps and recommend `distill` to reconcile them.
If contracts and a harness exist, the next UI task can use
`mobile-ui-taste build <task>`. Complete when the report names the stack,
configured files, contract/harness status and next action. Setup does not
generate contracts, change themes, install dependencies or render UI.
