# Find the twin

A twin is an existing surface doing the same job, not merely sharing a colour.
Search routes, call sites, shared components, tests, and screenshot artifacts
with the repository's fast text search. Read actual implementation and usage;
a matching name alone is insufficient. Prefer a shipped, shared owner over a
recent feature-local experiment. Render it when no trustworthy artifact exists.

Record the twin's job, route/state, shared owner paths, header/body/footer
anatomy, tokens, and behavior. Compare matched device/theme/text scale/locale
and states. Use different twins for independent parts if no whole screen fits.

| Job | Candidate mobile pattern | Inspect in the twin |
| --- | --- | --- |
| Action menu | Contextual menu or action sheet | Header absent unless needed for context; action rows, consequence text, destructive ordering |
| Pick one | Radio/checkmarked list or choice tiles | Selection exclusivity, semantics, confirmation policy |
| Pick many | Check rows and optional apply footer | Toggle behavior, summary, cancel/commit semantics |
| Toggle | Settings row with switch | Whole-row behavior without double activation; state explanation |
| Form | Grouped fields and primary submit | Labels, validation, keyboard, progress, input retention |
| Confirm | Alert or focused confirmation surface | Object/consequence, cancel, irreversible action emphasis |
| Toast/result | Shared snackbar/banner/status | Undo, announcements, duration/accessibility policy |
| Loading | Structure-matched skeleton or progress | Final bounds, busy semantics, cancellation |
| Empty | Shared empty state | Cause, useful next action, distinction from error |
| Error | Inline field/state error and retry | Retained input/content, actionable explanation |
| Search | Search field and result states | Debounce policy, clear/cancel, empty results, keyboard |
| List-detail | Shared row/card into detail navigation | Identity, back restoration, scroll position |
| Onboarding | Ordered steps with progressive disclosure | Skip/back, permission timing, progress and completion |
| Settings | Grouped preference rows | Value display, explanatory text, native controls |

These are candidates, not universal prescriptions. A mobile action menu does
not always have to be a bottom sheet; follow the accepted platform and app
contract. Keep an intentional title if it explains otherwise ambiguous scope.

If no twin exists, document the search and missing job. Use the nearest
contracted pattern plus shared parts, propose missing anatomy in DESIGN.md,
and create a baseline render. Do not claim a comparison with a nonexistent
twin. Later surfaces should reuse this new owner rather than create another.
