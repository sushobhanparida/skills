# ui-twin

Build modern mobile UI that belongs in your app. ui-twin turns a private
gallery of manually saved inspiration screenshots into a documented design
system and theme code, then keeps each new screen consistent through a
reuse, render, and compare loop. Existing code wins; the gallery fills gaps.

## Install

```sh
npx skills add sushobhanparida/skills --skill ui-twin
```

The CLI installs for the detected agent. To target Claude Code explicitly:

```sh
npx skills add sushobhanparida/skills --skill ui-twin --agent claude-code
```

Claude Code installs to `.claude/skills/ui-twin`; universal agents use
`.agents/skills/ui-twin`.

## Quick start

1. In your mobile app repo, add `/.design/gallery/` to `.gitignore` and drop
   manually saved PNG/JPG/WebP screenshots into that folder. Optional folder
   notes can describe what you like.
2. Ask your agent: `ui-twin gallery` to inspect images and write a private index.
3. Ask: `ui-twin distill calm` (or another motion personality) to create
   `DESIGN.md`, `MOTION.md`, `INTERACTIONS.md`, and `RULES.md`.
4. Ask: `ui-twin tokens flutter` (or your stack) to generate theme code.
5. Ask: `ui-twin build a notification settings screen`. The agent finds an
   existing twin, builds from shared parts, renders both, compares, and reports
   PNG paths and remaining limitations.

## Modes

| Mode | What it does | Output |
| --- | --- | --- |
| `gallery` | Uses the agent's vision to index local screenshots | Private `.design/gallery/INDEX.md` |
| `distill` | Combines gallery intent with existing code tokens | Four root design/behavior contracts |
| `tokens` | Maps the contracts into the chosen stack | Shared theme code |
| `build` (default) | Reuses an existing twin and verifies rendered UI | UI plus PNG comparison report |
| `review` | Checks a diff/screen and reinspects every finding | Read-only evidence table |
| `redesign` | Plans a gallery-led migration with explicit opt-in | Staged plan, one component at a time |

Supported stacks: **Flutter, React Native, SwiftUI, and Jetpack Compose**.
Motion personalities: `calm`, `snappy`, `playful`, `native-ios`, `material-3`.
Motion is selected from presets, never guessed from screenshots. Rendering
requires the target stack's local tools; unavailable checks are reported openly.
This skill is for mobile apps.

## Private by default

Your gallery stays local and gitignored. ui-twin does not fetch inspiration,
scrape sites, or require network access or a paid MCP. Reference screenshots
are never committed, shipped, or traced pixel-for-pixel. Save only material you
may use privately; a reference does not grant redistribution rights.

Read the [skill and reference guides](skills/ui-twin/SKILL.md).
The repository is [MIT licensed](LICENSE); source credits and their separate
licences are recorded in [credits](skills/ui-twin/references/credits.md).
