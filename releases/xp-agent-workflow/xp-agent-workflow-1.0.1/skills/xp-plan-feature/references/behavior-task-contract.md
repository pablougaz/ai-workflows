# Behavior and Refactoring Task Contract

Use when planning, reviewing or executing XP tasks; this owns their schema and lifecycle.
Before any refactoring, read [design and refactoring mechanics](refactoring-mechanics.md).

## Types and granularity

- `BEHAVIOR CHANGE - NEW TEST`: add exactly one named behavior test first.
- `BEHAVIOR CHANGE - CHANGE EXISTING`: change exactly one named existing
  assertion/expectation to the desired result first.
- `REFACTOR`: preserve behavior while changing structure, with existing tests
  green before and after each mechanical step. Keep test and production edits
  separate; new behavior or assertions require a behavior task.

Use the full behavior subtype in the task table, heading and test mapping.
Multiple assertions may specify one behavior. Multiple tests can share a task
only as numbered variants of the same business behavior and subtype; each
variant has its own complete mapping and same-numbered observed RED result.
Different behaviors, owners, boundaries, subtypes or independently achievable
RED/GREEN cycles require separate tasks. A task owns its entire cycle; never
split writing the test and making it pass into separate tasks.

Every generated task, including preparatory and final REFACTOR tasks, ends
with the **Commit** bullet below. A no-diff task records that fact instead of
an empty commit. Existing commit authorization applies.

## Complete specification

Every behavior mapping names the exact test file and test name, concrete Given
inputs, When action, Then assertions with expected values and relevant side
effects/absence, exact RED action, runnable command and predicted failure.
For CHANGE EXISTING, identify the precise old assertion and its new expectation.
Vague outcomes such as "handles errors" leave product decisions unresolved.

Reconcile every known in-scope behavior and applicable boundary/failure case
against a task, inspected existing passing test or explicitly approved
exclusion. The story tasks serve as this inventory; no duplicate coverage
document is required. Retain useful links to approved discovery decisions.
Unresolved outcomes block affected readiness; scope is feature-specific, not
a claim that all behavior in the entire application has been enumerated.

## Ordered execution and proof

For every behavior change, execute in this order:

1. RED: make only the specified test/assertion change; run it and observe the
   predicted behavior failure before changing production. Setup errors are not RED.
2. Minimum GREEN: make the smallest production change and run the test to pass.
3. `$xp-review-test-refactoring`: review the complete owning specification;
   apply accepted test-only refactorings one mechanical step at a time. Each
   step immediately reruns the complete owning specification; finding completion
   runs all affected specifications. Task commits run their named proof; broader
   story/quality/mutation gates follow project cadence. Disposition findings.
4. `$xp-review-production-refactoring`: distinctly review production code;
   apply accepted production-only steps, rerunning preservation tests after
   each step. Record its disposition and a second GREEN proof.

Both reviews need a recorded outcome, including when no worthwhile change is
found. At story end, a final REFACTOR task repeats this ordered pair over the
complete story scope and runs the complete story suite. Record that task's
completion; the implementer then executes the story's planned closing checkpoint.

## Compact task example

```markdown
### Task 01: Reject an expired invite - BEHAVIOR CHANGE - NEW TEST

- Test mapping - BEHAVIOR CHANGE - NEW TEST:
  `tests/invites.test.ts` / `rejects an invite at its expiry time`.
- Given an unused invite expiring at 12:00 and now exactly 12:00,
  When accepting it, Then return `expired` and create no membership.
- Assertions: result equals `{error: 'expired'}`; membership count stays 0;
  invite remains unused.
- RED action: add that test; run `npm exec -- vitest run tests/invites.test.ts`.
  Expected failure: acceptance succeeds instead of returning `expired`.
- Lifecycle: RED -> minimum GREEN -> test review/refactor/GREEN ->
  distinct production review/refactor/GREEN, as specified above.
- Evidence: Pending execution (actual RED, minimum GREEN, test-review
  disposition/GREEN, production-review disposition/GREEN).
- **Commit:** After this task's required tests and reviews pass, commit its scoped changes before starting the next task.
```

In the task's existing Evidence field, briefly record the command run and its
observed result, including the behavior-specific RED failure, after execution.
Keep predicted failures separate from actual observations. Update this field
in place; separate evidence files or saved logs require an explicit request or
project requirement. Retain compact input identity (Git revision plus relevant
working changes, or hashes when needed) and link a required project report once.
A REFACTOR task instead names its purpose, mechanic and exact existing preservation tests.
