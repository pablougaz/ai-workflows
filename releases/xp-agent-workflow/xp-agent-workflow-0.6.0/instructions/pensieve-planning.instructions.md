---
description: Apply pensieve feature planning conventions when creating or updating feature plans and story files.
---

# Pensieve Planning Workflow

Feature plans live in `pensieve/` when a repository uses this workflow. A repo may use an alias such as `plans/` or `docs/`; follow the repo-local convention when it exists.

Use these priority folders:

- `0-Now`
- `1-Next`
- `2-Later`
- `3-Backlog`
- `9-Completed`

Each feature folder contains:

- `brainstorm.md` when requirements were explored interactively.
- `plan.md` with a concise overview, story tracking table, and implementation notes.
- `story-##-description.md` files for individual story increments.

Use the smallest useful work shape:

- Epic: multiple features.
- Feature: several independently shippable stories.
- Single-story feature: one shippable behavior with multiple tasks.
- Refactor-only story: structural change with no behavior change.
- Research spike: unknowns must be resolved before planning stories.

Stories describe observable behavior, not implementation details.

Story tasks are either:

- REFACTOR
- BEHAVIOR CHANGE - NEW TEST
- BEHAVIOR CHANGE - CHANGE EXISTING

Tasks live inside story markdown files. Each story file has a task status table near the top and task details below it. Do not create separate task files.

Every behavior task repeats its full subtype in the task table, heading, and
test mapping. By default it maps to exactly one named new test or one named
changed existing assertion, with exact file, exact test name, Given-When-Then,
RED action, and observed RED result.

Multiple tests may share one task only as numbered variants of the same business
behavior and subtype. Each variant repeats the complete mapping and has a
corresponding same-numbered RED observation. Different behaviors, owners,
boundaries, subtypes, or independently achievable RED/GREEN cycles are separate tasks.

For an existing behavior change, the task names the existing assertion or expectation to change first to create RED.

Every BEHAVIOR CHANGE records the ordered lifecycle: RED, minimum GREEN,
`$xp-review-test-refactoring` over the complete owning test scope, accepted test
refactorings with green proof after each mechanical step,
`$xp-review-production-refactoring`, accepted production refactorings with a
second green proof, and both review dispositions before completion.
For each test-refactoring finding, require every mechanical step to immediately rerun the complete owning specification,
finding completion to run all affected specifications, and the commit or story boundary to run the broader behavior
suite or final gate.

Every REFACTOR task names the existing tests that prove behavior is preserved before and after the mechanical step.

Every story ends with a final REFACTOR task that establishes green, repeats both
specialist reviews over the complete story scope, resolves or explicitly
dispositions worthwhile findings one mechanical step at a time, and reruns the
relevant story test suite. A story is not `Completed` until this
review-and-resolve task is complete.

Use statuses consistently:

- Not Started
- Next
- In Progress
- Completed

Status updates are part of the work. After completing a task, update the story and plan status before final handoff.


## Readiness and completion gates

Maintain a behavior inventory mapping every known in-scope behavior to an
existing verified test, a precise planned task or an explicitly approved
exclusion. Every variant specifies concrete assertions and expected values;
expected RED failures are separate from actual observations, which remain
Pending execution until run. Unresolved product decisions block readiness.

Before implementation, the orchestrator hands the plan and affected stories to
a different agent/session from the discovery and plan authors, preferably the
implementer, for xp-review-feature-plan. Record the independent Ready verdict
and exact current inputs; material changes require re-review of affected scope.

After every story, feature and epic, use xp-definition-of-done to verify the
core and project-specific checks before status advancement. It owns the final
xp-update-feature-status invocation and verifies the actual written state.
