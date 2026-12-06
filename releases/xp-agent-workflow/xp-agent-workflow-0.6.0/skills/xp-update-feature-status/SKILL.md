---
name: xp-update-feature-status
description: Use this skill after verified XP implementation, review, test, or planning progress changes feature status. Reload persisted state and advance work only when required evidence exists. Do not complete a behavior task without both specialist refactoring dispositions and green proofs.
---

# Update Feature Status

- Find the relevant feature and story.
- Use git history if helpful.
- Ask the user only if the feature or completed work is genuinely unclear.
- Reload the current `plan.md` and active story before changing status.
- Update the task status table in the story file.
- Update the story status table in `plan.md` when a story is completed.
- Before final handoff, verify the plan and story status match the work just completed.
- A BEHAVIOR CHANGE task cannot move to `Completed` until the test review from
  `$xp-review-test-refactoring` has a resolved or explicitly recorded
  Disposition and green proof after accepted test refactorings, followed by the
  production review from `$xp-review-production-refactoring` with its resolved
  or explicitly recorded Disposition and a second green proof after accepted
  production refactorings.
- A story cannot move to `Completed` until its final REFACTOR task repeats both
  reviews over the story scope and the relevant story suite passes.

## Completion gate ownership

Task progress may be updated from its actual evidence as before. Story,
feature and epic completion additionally require a passed
`$xp-definition-of-done` verification receipt for that exact scope and current
inputs. If no passed receipt is available, leave the boundary incomplete and
return control to the caller to run the gate. Do not invoke it recursively.
When invoked by the gate, write the status and verify it before returning;
report write/read failures rather than claiming completion.

For a feature, verify all required stories and the feature receipt before
marking it Completed. For an epic, verify all required features and the epic
receipt before updating its tracking record. Do not mark a parent Completed
just because one child finished. Respect the project's existing status adapter
or tracker; do not create a parallel Pensieve tree for another workflow.

Task and story statuses progress:

```text
Not Started -> Next -> In Progress -> Completed
```

Typically move two items at a time:

- When one item moves `Next -> In Progress`, move another from `Not Started -> Next`.
- When one item moves `In Progress -> Completed`, move the next work item forward.

If all stories are completed, ask whether to move the feature folder to `pensieve/9-Completed`.

If the user wants to change feature priority, move the feature folder between:

- `0-Now`
- `1-Next`
- `2-Later`
- `3-Backlog`
- `9-Completed`

When this skill is already in context after completing a task, update statuses without waiting for another prompt.

## Status Anchor

Treat status update as part of finishing work, not as optional bookkeeping:

1. Reload the active story and plan.
2. Move completed tasks to `Completed` from their evidence; complete a story,
   feature or epic only when its passed Definition of Done receipt authorizes it.
3. Move the next planned item to `Next` or `In Progress`.
4. Mention the status update in the final handoff.
