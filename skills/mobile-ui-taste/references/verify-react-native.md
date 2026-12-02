# React Native verification with Maestro

**Untested here** on this Windows machine: CLI install, app launch and screenshots. Recipe checked against [Maestro CLI 2.12.1](https://github.com/mobile-dev-inc/Maestro/releases/tag/cli-2.12.1) (current release checked 2026-12-02). Maestro is a device automation CLI, not an npm React renderer; no screenshot dependency needs adding to the app. Install that release through the [official installation guide](https://docs.maestro.dev/getting-started/installing-maestro), pin it in CI, and confirm `maestro --version`. Use a supported host/emulator setup (macOS for iOS; supported Android host or WSL2 with reachable emulator on Windows). Do not claim a Windows command was run here.

Install the app's debug build on a fixed emulator. Expose a development-only deterministic fixture route with stable testIDs, bundled real fonts, frozen dates/data, and no production login/network requirement. Example `.maestro/mobile-ui-taste.yaml` for invented app id `dev.example.pulse`:

```yaml
appId: dev.example.pulse
---
- launchApp:
    clearState: true
- assertVisible:
    id: habit-row
- takeScreenshot: pulse-row
- tapOn:
    id: add-habit
- tapOn:
    id: habit-name
- inputText: Drink water
- hideKeyboard
- assertVisible: Save habit
- takeScreenshot: pulse-sheet
```

Run `maestro test --test-output-dir build/ui_snapshots .maestro/mobile-ui-taste.yaml`. [takeScreenshot](https://docs.maestro.dev/reference/commands-available/takescreenshot.md) writes PNGs under the flow artifact's `takeScreenshot` folder; find and report the actual absolute files, rather than assume a flat output path. Use the same CLI version for path expectations; names omit `.png` in YAML.

Compare to the closest existing twin captured on the same emulator OS/device, density, font scale, theme, locale, keyboard state and fixture content. Open both PNGs, overlay/diff if useful, and inspect header style, row height, paddings, radii, orphan wraps, clipped text, invented elements and hierarchy. Also check real font weights, icons, safe areas, scrim and disabled/selected state. Trace each deviation to DESIGN.md and its component/theme owner, fix there, rerun the flow, then reopen. Baseline recording requires visual review; Maestro command success alone does not establish visual parity.

Repeat relevant filled/empty/loading/error states, dark mode and enlarged text. Exclude or freeze volatile system time rather than broad masking of app content. Native platform views and keyboard require actual-device captures. A settled screenshot does not prove Reanimated curves, gesture interruption, reduced motion, focus or haptics: record transitions and exercise those paths on a device. End the build report with twin/candidate paths, matched environment, fixed deviations and unverified checks.
