---
name: xp-plan-feature
description: Use this skill to turn approved XP discovery or an explicit small request into a succinct feature plan, assess design and order useful stories through xp-plan-story. Do not implement the plan.
---

# XP Feature Planning

Read the request, project guidance and relevant code/tests. For brainstormed
work, reload `brainstorm.md` and domain links; require approval covering current
decisions. Reopened material questions return to `$xp-brainstorm-feature`.
A sufficiently explicit small request can be planned directly. Planning
approval does not authorize implementation.

Follow project planning locations/names; default to
`pensieve/3-Backlog/feature-###-name/`. If work size is unclear, read
[work shapes](references/work-shapes.md). Use an epic only for multiple features;
a small feature may have one story.

## Assess design before ordering stories

Load and apply Matt Pocock's installed `codebase-design`: invoke it when
supported, otherwise read its actual SKILL.md from the installed skill catalog.
If missing, report the dependency and stop planning; do not install or replace
it. Inspect responsibilities, interfaces, state ownership and
testability in the relevant code. Existing design will often suffice.

When concrete friction warrants preparation, name the smallest change and
preservation tests; pass it to story planning as a REFACTOR task before the
dependent behavior. Read [refactoring mechanics](references/refactoring-mechanics.md)
for such preparation. Keep only needed constraints in the plan; no separate
design report, speculative abstraction stories, broad scans or automatic agents.
Material product changes return to discovery before continuing.

## Write the feature and hand off

`plan.md`: title/status, one or two overview sentences, then the story table
(`Story | Description | Status`). Order stories by useful, shippable behavior,
simplest first. Start items `Not Started`, marking the first `Next`.
For every story, load and apply `$xp-plan-story` (`../xp-plan-story/SKILL.md`);
it owns story layout, task specification/execution and story closeout.
Below the story table retain only needed scope/design decisions, domain links,
project check commands/policy and the current independent review verdict.
Story tasks hold the behavior inventory; avoid a duplicate coverage table.

Include an orchestrator-owned feature/epic closeout checkpoint: after required
children and parent acceptance complete, run `$xp-definition-of-done` before
claiming Done. This is a closing instruction, not an extra task/story.
Name actual project checks or leave unresolved requirements open.

Before implementation require `$xp-review-feature-plan`; it owns the independent
review gate. The orchestrator arranges handoff under existing collaboration
authority. Leave readiness `Awaiting independent review` until its verdict.
