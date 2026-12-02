# Rules for consistent mobile UI

## Shared ownership

Reuse a shared part that already does the job. If it nearly fits, extend its
owner with a small documented option and preserve existing defaults. If it is
missing, add a reusable component in the shared library, then migrate an
existing duplicate when in scope. Never fork a feature-local lookalike.

Use semantic theme tokens for colour, typography, spacing, shape, elevation,
and motion. No inline feature styling or ad hoc native-control restyling.
Keep framework-required geometry and deliberate domain-specific drawing values
separate from styling; document exceptions in the contract. Native components
are welcome when they are the accepted shared owner. The rule forbids one-off
visual variants, not platform controls themselves.

Match the twin's anatomy: header or none, row structure, control placement,
padding, footer, grouping, dismissal and state behavior. Do not add decoration
just to make a new surface look designed. In `build`, update contracts in the
same change when shared tokens, components, motion or interactions change,
and rerender affected consumers. After rendering, list every shared change and
update its governing DESIGN.md, MOTION.md, INTERACTIONS.md or RULES.md entry.
Use stable entry IDs, **Defined** with a shared code location for implemented
decisions, and **Provisional** for proposals. Append observed code/document
drift to DESIGN.md without fixing unrelated code. If DESIGN.md does not exist,
create a minimal code-backed DESIGN.md, whatever other contracts exist. Include
the changed entries with provenance and owners, a drift section, and the note
"run distill for a full system".
Complete when every listed change appears in a contract, or report "no contract
changes" with a reason. Include `Contract changes: <file → entry IDs added or
updated, or "none: built only from existing parts">` in the build report.

## Reference and copy rules

A reference screenshot communicates intent: what is offered, how information
is grouped, and what comes first. Render that job with the app's own accepted
tokens and components. Gallery-driven visual change requires explicit redesign
scope; never transplant another app's colours, assets, or branding.

Use sentence case. Aim for 2–4 word chrome titles and one-line subtitles at
the project's baseline phone size. Say what the action does. Keep user-written
and AI-generated content in content slots rather than chrome titles; use a
stable task label such as “Edit reminder”. Domain content headings can remain
content, with clear semantics. Do not truncate essential meaning to satisfy
word counts. At large text or in translation, allow reflow before clipping.
Rephrase orphaned final words at baseline size; never shrink accessible type
to force a line.

## RULES.md template

```markdown
# Mobile UI build rules
1. Read DESIGN.md, MOTION.md, and INTERACTIONS.md before changing UI.
2. Name the existing twin and shared owners before writing a component.
3. Reuse, then extend the shared owner; never fork a private lookalike.
4. Use semantic tokens only for styling and motion; document exceptions.
5. Match anatomy and platform behavior; references supply intent.
6. Use sentence case, 2–4 word task titles, concise subtitles, content slots
   for user/AI text; permit accessible reflow and meaningful domain exceptions.
7. Cover affected states, safe areas, large text, and reduced motion.
8. In build, update DESIGN.md, MOTION.md, INTERACTIONS.md or RULES.md in the
   same change for every added/altered shared token, component, motion or
   interaction; list them and use entry IDs and Defined + code location or
   Provisional provenance. If DESIGN.md does not exist, create a minimal
   code-backed DESIGN.md, whatever other contracts exist. Include the changed
   entries with provenance and owners, a drift section, and the note "run
   distill for a full system". Append observed drift to DESIGN.md without
   fixing unrelated code.
9. Render change and twin with matched settings; open PNGs, fix, rerender.
10. Report PNG paths, comparison, deviations, drift, and unverified coverage.
    Include Contract changes: <file → entry IDs added or updated, or
    "none: built only from existing parts">. Every listed shared change must
    appear in a contract; otherwise say "no contract changes" with a reason.

## Project owners
<Theme, shared library, navigation, state feedback, haptics, snapshot commands>
## Approved exceptions
<Rule, owner, scope, reason, evidence, review condition>
## Drift
<Owner, intended rule, observed mismatch, next correction>
```
