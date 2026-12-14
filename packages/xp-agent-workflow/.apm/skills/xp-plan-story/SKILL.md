---
name: xp-plan-story
description: Use this skill to write or revise a succinct XP story with discrete testable tasks, or apply its task contract during XP execution and review. Loading the contract does not authorize implementation.
---

# XP Story and Task Contract

Read the approved scope/design, relevant code/tests and project check policy.
When executing or reviewing, apply this contract without recreating the plan.

## Write the story

Use `story-##-description.md` in the existing feature folder: title/status,
one or two overview sentences, task table (`# | Task | Type | Status`), then
task details immediately, with no intervening narrative. Keep necessary context
in the feature plan/brainstorm and link it. Start tasks `Not Started`, first `Next`.

| Task type (use in table, heading and test mapping) | Required change |
|---|---|
| `BEHAVIOR CHANGE - NEW TEST` | Add one named behavior test first. |
| `BEHAVIOR CHANGE - CHANGE EXISTING` | Change one named assertion; specify old and new expectations. |
| `REFACTOR` | Change structure while preserving existing behavior and assertions. |

- Each behavior task owns one behavior and its whole cycle; several assertions may express it.
- Write variants as **numbered sub-bullets**, including cases within one named
  test. Only variants of the same behavior/subtype may share a task; each has its
  own Test/Given/When/Then/RED fields and matching numbered RED observation.
  Separate behaviors, owners, boundaries or independent cycles need separate tasks.
- Express Given/When/Then and assertions as business behavior through observable
  contracts. Concrete examples illustrate the rule; avoid coupling tests to
  private variables, helper structure or incidental implementation call sequences.
- Reconcile known in-scope behaviors and boundary/failure cases with tasks,
  inspected passing tests or approved exclusions. Link discovery decisions;
  unresolved expectations block readiness. Use tasks as the coverage inventory.

## Write this sequence into EVERY task

Use this single template, replacing placeholders with exact project facts.
Write the named review skills and final Commit bullet into each task, including
preparatory and final REFACTOR tasks; a story-level reminder is insufficient.
The implementer follows these written steps in order during authorized execution.

```markdown
### Task NN: <business behavior or refactoring purpose> - <full task type>

- Test mapping - <full task type>: `<exact test file>` / `<exact test name>`.
- Given: <business situation and concrete inputs>.
- When: <business action>.
- Then: <observable business outcomes, exact asserted values, side effects/absence>.
- RED: <test/assertion change, including old -> new for CHANGE EXISTING>;
  run `<exact command>`; expect <behavior-specific failure>. Observe it before
  changing production; setup errors do not count.
- Minimum GREEN: make the smallest production change; rerun `<command>` to pass.
- Test review: `$xp-review-test-refactoring` over the complete owning specification;
  apply accepted test-only steps, rerunning that specification after each step
  and all affected specifications at finding completion. Record disposition/GREEN.
- Production review: `$xp-review-production-refactoring` over the task's production
  scope; apply accepted production-only steps with preservation GREEN after each.
  Record its distinct disposition/GREEN, including when no change is worthwhile.
- Acceptance (only when required): <reviewer, scope, before commit or of the commit>.
- Evidence: Pending execution (RED, minimum GREEN, both reviews/GREEN, acceptance,
  commit identity; record only applicable results after execution).
- **Commit:** After required tests and reviews of the working changes pass,
  commit this task's scoped changes; complete any required review of the commit
  before marking Completed or starting the next task.
```

For REFACTOR, replace Given/When/Then and RED/minimum GREEN with purpose, mechanic
and exact existing preservation tests/names/commands: observe GREEN, change one
mechanical step, rerun proof immediately; fix or revert failures before advancing.
Keep test and production edits separate; retain both named reviews and Commit.
Put justified preparatory refactoring before dependent behavior; new behavior
needs a behavior task. Read `../xp-plan-feature/references/refactoring-mechanics.md`.

Verify the scoped commit in Git; a no-diff task records that instead of an empty
commit. Existing commit authorization carries forward without granting more.
Task proof is due at commit; broader checks follow project cadence. Update actual
commands/results and compact input identity in Evidence, separately from predictions.
Keep current outcomes with tasks; Git holds chronology. Link required reports
once; separate logs/evidence require an explicit request or project policy.
Research needs a concrete question/capture and owner; essential unrecoverable
restart state stays in the existing item.

## Close the story

End with a final REFACTOR task using the template over the complete story scope
and story suite GREEN. Then the implementer executes the story's explicit
`$xp-definition-of-done` closing checkpoint before handing off as Done.
This is an instruction, not another task, even when AGENTS.md does not repeat it.
