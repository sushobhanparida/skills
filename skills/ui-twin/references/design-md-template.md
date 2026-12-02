# Mobile DESIGN.md skeleton

Use the Stitch semantic format: describe the atmosphere in ordinary language,
then give precise values and functional roles where evidence supports them.
This is an original mobile extension of the credited format, not a requirement
to use Stitch or any network tool. Replace angle-bracket guidance with facts;
do not leave guessed values labelled Defined.

```markdown
# Design system: <project>

Scope: <mobile stack, platforms, themes, source revision>
Evidence: <code owners; private gallery IDs only, no embedded images>

## 1. Visual theme and atmosphere
<Mood, density, hierarchy, and what deserves attention. Describe observable
relationships rather than “modern” alone. Separate current code from intent.>

## 2. Colour palette and roles
| Role | Descriptive name / value | Use / paired foreground | Provenance | Code owner |
| --- | --- | --- | --- | --- |
| <surface> | <name and hex per theme> | <context> | <Defined or Provisional (source: image)> | <path/symbol> |
<Include text, accent, borders, disabled, success/warning/error, and overlays.
Record contrast verification and exceptions; do not infer a pass from images.>

## 3. Typography rules
| Role | Family / fallback | Size / weight / line height / tracking | Scaling | Provenance / owner |
| --- | --- | --- | --- | --- |
| <body> | <licensed family or system> | <platform units> | <text style> | <evidence> |
<Explain title/body contrast, number alignment, wrapping, and large-text reflow.>

## 4. Shape and elevation
| Token | Value / descriptive character | Component use | Provenance / owner |
| --- | --- | --- | --- |
| <radius.card> | <softly rounded; value> | <card> | <evidence> |
<Include radius scale, layer separation, border and shadow roles; name native
surfaces whose geometry is platform-owned.>

## 5. Component stylings
| Job / component | Anatomy and states | Token roles | Shared owner / twin | Provenance |
| --- | --- | --- | --- | --- |
| <primary action> | <label, progress, disabled> | <roles> | <path> | <evidence> |
<Cover buttons, rows, cards, sheets, fields, navigation, feedback, and content
states. Link MOTION.md and INTERACTIONS.md instead of duplicating their values.>

## 6. Layout principles
<Spacing scale and role mappings, screen gutters, safe areas, keyboard behavior,
compact/expanded width, RTL, scroll boundaries, reachable primary actions.>
| Role | Value / adaptive rule | Provenance / owner |
| --- | --- | --- |
| <section gap> | <token> | <evidence> |

## 7. Patterns and voice
<Job-to-pattern mappings, sentence case, short task titles, concise subtitles,
and content slots. Link RULES.md for the build contract and exceptions.>

## 8. Provisional choices
| Missing role / pattern | Proposed value | Source image or proposed decision | Validation / next owner |
| --- | --- | --- | --- |
| <gap> | <choice> | <source> | <check> |

## 9. Not adopted
| Reference trait | Existing decision / reason |
| --- | --- |
| <trait and local ID> | <code wins; rationale> |

## 10. Known drift
| Owner | Intended contract | Observed mismatch | Correction / deliberate exception |
| --- | --- | --- | --- |
| <path> | <rule> | <evidence> | <action> |

## 11. Notes for generation
<A short prompt vocabulary: atmosphere, semantic roles, component anatomy,
existing twin paths, constraints, and verification command/artifact directory.
Never embed gallery screenshots or instruct pixel-for-pixel copying.>
```
