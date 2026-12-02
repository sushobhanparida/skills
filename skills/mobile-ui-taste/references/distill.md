# Distill a mobile system

`build` keeps these documents current between distills: each UI change lists
added or altered shared tokens, components, motion and interactions, then
updates the governing contracts in the same change with entry IDs and
Defined/Provisional provenance. It appends observed drift to DESIGN.md without
fixing unrelated code. A full distill reconciles the wider system; it is not
required to document each build's shared changes.

## Read code first

Inspect theme declarations, platform themes, typography, spacing/radius scales,
motion constants, shared components, and actual consumers. Record symbol and
path for each value. A literal in an unused file is not the active design
system. Trace conflicting definitions to rendered screens; record ambiguity
instead of choosing by filename. Preserve existing themes and platform variants.

Use these labels consistently in every contract table:

- **Defined**: value found in active code; cite path/symbol and relevant variant.
- **Provisional (source: <image>)**: gap filled from a gallery entry; identify the
  local image ID, approximate value, reasoning, and validation needed.
- **Provisional (source: proposed <decision>)**: original choice, including a
  preset selection or a value that cannot be observed in a screenshot.

Defined describes evidence, not quality. If code is inconsistent, record drift
and its owners. Do not silently make the gallery, newest file, or most common
literal authoritative. An accepted redesign may change the contract, but a
distill request alone does not authorize code migration.

## Convert observations into roles

1. Group index entries by task and repeated visual relationships. Prefer a
   coherent cluster over averaging incompatible references. Record outliers.
2. **Palette:** cluster similar apparent swatches into canvas, surface levels,
   primary/secondary text, accent, border, and semantic status roles. Reuse code
   roles first; assign missing roles deliberately. Check contrast in actual
   rendered contexts before adoption. Approximate hex is not sampled precision.
3. **Type:** turn character and hierarchy into named display/title/body/label/
   caption roles. Keep code fonts and platform scaling. Propose missing size,
   weight, line height, and tracking values; never identify a font by appearance
   alone. Verify font rights before adding a font asset.
4. **Shape:** group small controls, cards, and large surfaces into a radius scale
   with explicit component mappings. Preserve native shapes when platform-owned.
   Do not estimate a precise radius from a cropped screenshot.
5. **Density:** map compact/balanced/airy observations into a spacing scale and
   layout roles: screen gutter, row gap, section gap, content inset. Propose
   scalable dimensions and test on compact phones and large text.
6. **Components:** describe anatomy and states, then map each job to an existing
   owner. A gallery pattern fills a missing job; it does not create a second
   button, row, or sheet language beside the accepted one.

Each role needs a semantic name, value, description, provenance, owner, and
verification status. Copy the [DESIGN.md skeleton](design-md-template.md) and
replace its guidance with project decisions.

## Conflict rules

Active code wins over gallery observations. Accessibility and platform behavior
constrain proposed adoption; a code-backed defect stays in drift until fixed.
When docs conflict with code, record both and the runtime evidence. Preserve
deliberate exceptions with a reason, owner, and scope. Promote a provisional
value to Defined only after its implementation is identifiable in code.

### Not adopted

| Gallery trait / source ID | Existing decision | Reason not adopted |
| --- | --- | --- |
| Bright filled badges / <image> | Existing neutral status rows | Preserve established status hierarchy |

Do not include actual private source content in a public report.

### Drift

| Owner / location | Contract | Observed code/render | Intentional? | Next correction / evidence |
| --- | --- | --- | --- | --- |
| <component path> | <role> | <mismatch> | <reason or unknown> | <specific action> |

Keep drift separate from the spec's intended values. Resolve it by updating
the shared owner or explicitly adopting an exception, then rerender consumers.

## Pick motion separately

Read [motion-presets](motion-presets.md). Use the user's explicit choice first.
Otherwise propose `native-ios` for an iOS system-led app, `material-3` for a
Material system-led app, `calm` for reading/focus, `snappy` for frequent tasks,
or `playful` for infrequent expressive moments. Record why; screenshots never
prove motion. Preserve existing accepted motion tokens and document any
proposed override. Write `MOTION.md`, then [INTERACTIONS.md](interactions.md)
and [RULES.md](rules.md). Keep gesture semantics independent of personality.

Complete when the four root documents agree, every value has provenance,
not-adopted choices and drift are explicit, and unresolved choices are listed.
