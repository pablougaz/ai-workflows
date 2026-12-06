---
name: xp-plan-feature
description: Use this skill to turn an approved XP brainstorm or an explicit small request into a succinct feature plan with discrete, testable story tasks. Do not implement the plan.
---

# XP Feature Planning

Read the request, project guidance and relevant code/tests. For brainstormed
work, reload `brainstorm.md` and its domain-document links; require explicit
approval that still covers current decisions. Reopened material questions
return to `$xp-brainstorm-feature`. A sufficiently explicit small request can
be planned directly. Planning approval is not implementation authorization.

## Choose the smallest structure

Follow the project's planning location and naming. For an ambiguous work size,
read [work shapes](references/work-shapes.md). Default to
`pensieve/3-Backlog/feature-###-name/` when no convention exists. Use an epic
only for multiple features; a small feature needs one story, not forced slices.

Order stories by useful, shippable behavior, simplest first. Tasks live in the
story, never separate task files. Read the
[behavior-task contract](references/behavior-task-contract.md) before drafting
tasks; it owns task types, exact test mappings, coverage and the TDD sequence.

## Keep plans task-first

`plan.md`: title/status, one or two overview sentences, then the story table
(`Story | Description | Status`). Below it, include only needed scope decisions,
domain links, design constraints, project completion commands/policy and the
current independent review verdict. Story tasks are the behavior inventory;
link existing coverage or approved exclusions only where needed to reconcile
scope. Avoid a second table duplicating every task's test mapping.

`story-##-description.md`: title/status, one or two overview sentences, then the
task table (`# | Task | Type | Status`), followed immediately by task details
using the contract. Start work as `Not Started`, marking the first item `Next`.
End every story with a final REFACTOR task covering both specialist reviews
over the complete story scope and the full story suite. Then place an explicit
closing checkpoint, owned by the implementer: after that task completes, run
`$xp-definition-of-done` for the story before handing it off as Done.

Each feature/epic `plan.md` also includes a closeout checkpoint, owned by the
orchestrator, invoking `$xp-definition-of-done` once required children and
parent acceptance are complete. Checkpoints are closing instructions in the
existing work items, not extra tasks/stories whose completion depends on DoD.
Use actual project check commands/policy or mark unresolved requirements open.
The planner creates these checkpoints; their owners execute them independently
of whether a project repeats the rule in AGENTS.md.

Keep current outcomes with their owning task. Update them in place; use Git
history for chronology. Routine review/completion results belong in these
existing files. Research artifacts are justified only by a concrete unresolved
question or reproducible raw capture; name their purpose and owner once.
A restart note is needed only for essential state not recoverable from the
plan, code and Git; keep that state in the existing work item unless project
policy requires a separate location. Do not append session diaries or save
routine test logs as new evidence documents.

## Design and review handoff

For structural preparation or refactoring tasks, read
[design and refactoring mechanics](references/refactoring-mechanics.md).
Speculative abstractions do not become stories.

Before implementation, require `$xp-review-feature-plan`. That skill owns the
independent-agent gate and review record; the orchestrator arranges its handoff
under existing collaboration authority. Leave readiness
`Awaiting independent review` until the assigned reviewer supplies a verdict.
