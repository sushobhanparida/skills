# UI handoff contract

Use only when the user or environment already authorizes agent delegation.
This reference defines deliverables; it does not grant permission to create
workers or contact people. A delegated agent must have the same governing
contracts and a concrete comparison target.

## Dispatch template

```text
Task: <mobile job, platform/stack, routes and states>
Load mobile-ui-taste/SKILL.md before UI work; follow build mode.
Read: DESIGN.md, MOTION.md, INTERACTIONS.md, RULES.md.
Twin: <screen/state, route, shared owner paths, baseline PNG if available>.
Reuse: <components/tokens>; extend only these owners: <scope>.
Allowed files / exclusions: <explicit ownership>.
Render using: <stack verification guide, command and artifact directory>.
Match: <viewport, theme, text scale, locale, state, motion setting>.
Return: changed files, checks, PNG paths for new/twin/affected states,
motion evidence if applicable, comparison, deviations, drift, unverified checks.
Do not claim a visual pass when rendering is unavailable; report the blocker.
```

If the twin cannot be located, require a documented search and a proposed
shared baseline before implementation. Keep gallery screenshots private;
workers get local access only where authorized, never uploaded copies.

## Reviewer gate

The accepting agent opens the returned PNGs itself, alongside the twin.
Check anatomy, tokens, wrapping, component ownership, states, safe areas,
and hierarchy. Review dynamic evidence for timing and gestures; check hardware
evidence for haptics. A file path existing is not proof its contents were seen.

For each suspected violation reopen the rule, trace the owner to the rendered
surface, and try to disprove it. Return proven defects with evidence and a
specific correction, then require rerenders of affected states. Accept only
when required comparisons pass; otherwise state the unresolved gate and
limitations. Do not broaden a worker's ownership without coordinating conflicts.
