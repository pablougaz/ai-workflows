# Atomic Behavior Task Contract

Use this contract whenever creating or reviewing a `BEHAVIOR CHANGE` task.

## Default cardinality

By default, one BEHAVIOR CHANGE task maps to exactly one named new test or exactly one
named changed existing assertion. The task owns that complete RED/GREEN cycle.

Use the full subtype everywhere:

- Task-status table: `BEHAVIOR CHANGE - NEW TEST` or
  `BEHAVIOR CHANGE - CHANGE EXISTING`.
- Task heading: the same full subtype.
- Test mapping: the same full subtype, exact file, exact test name,
  Given/When/Then scope, concrete assertions, RED action, expected failure,
  and an actual observed RED result recorded only during execution.

Generic `BEHAVIOR CHANGE` is not a complete task type.

## Numbered variant exception

Multiple tests may remain in one task only when they are variants of the same
business behavior and share the task's subtype. Express them as numbered
sub-bullets. Each numbered variant contains:

1. Full subtype.
2. Exact test file.
3. Exact test name.
4. Given/When/Then scope.
5. Exact RED action: add the named test, or change the named existing assertion.
6. Assertions: concrete observable outcomes and expected values, including
   relevant side effects or their absence.
7. Exact command and expected behavior-specific failure.
8. Corresponding numbered RED observation: actual observed failure before
   minimum GREEN, marked Pending execution while planning.

Different behaviors, owners, boundaries, subtypes, or independently achievable
RED/GREEN cycles become separate tasks. Never use variants to bundle convenient
implementation work.

## Single-test template

```markdown
| # | Task | Type | Status |
|---|---|---|---|
| 01 | <task name> | BEHAVIOR CHANGE - NEW TEST | <status> |

### Task 01: <task name> - BEHAVIOR CHANGE - NEW TEST

- **Test mapping - BEHAVIOR CHANGE - NEW TEST**
  - File: `<exact path>`
  - Test: `<exact test name>`
  - Given / When / Then: <concrete inputs, action and one observable behavior>
  - Assertions: <concrete expected values and relevant side effects>
  - RED action: add the named test and run `<exact command>`.
  - Expected RED failure: <behavior-specific failure required before GREEN>.
  - Actual RED observation: Pending execution; record command and real failure later.
- **Lifecycle:** RED -> minimum GREEN -> test-refactoring review and proof ->
  production-refactoring review and proof.
```

For `CHANGE EXISTING`, replace the subtype everywhere and make the RED action
name the exact existing assertion or expectation changed to the new result.

## Numbered-variant template

```markdown
### Task 02: <one business behavior> - BEHAVIOR CHANGE - NEW TEST

1. **BEHAVIOR CHANGE - NEW TEST**
   - File: `<exact path>`
   - Test: `<exact test name>`
   - Given / When / Then: <concrete inputs, action and variant 1>
   - Assertions: <concrete expected values and relevant side effects>
   - RED action: add the named test and run `<exact command>`.
   - Expected RED failure 1: <specific failure>.
   - Actual RED observation 1: Pending execution.
2. **BEHAVIOR CHANGE - NEW TEST**
   - File: `<exact path>`
   - Test: `<exact test name>`
   - Given / When / Then: <concrete inputs, action and variant 2>
   - Assertions: <concrete expected values and relevant side effects>
   - RED action: add the named test and run `<exact command>`.
   - Expected RED failure 2: <specific failure>.
   - Actual RED observation 2: Pending execution.
```


## Readiness and coverage

The feature behavior inventory reconciles every known in-scope behavior to an
existing verified test, a precise planned task or an explicitly approved
exclusion. Missing behaviors, unresolved expected values and vague outcomes
such as "works correctly" block readiness. Multiple assertions may describe
one behavior; this does not require a task per assertion. Distinct behaviors
remain separate tasks. A plan defines the observable contract without
prescribing unnecessary implementation details.

Expected RED failure is a planning prediction, not evidence. Actual RED
observation, green proofs and review dispositions stay Pending execution until
commands actually run. For an existing assertion, state the exact expectation
that changes and its new expected value. The independent plan reviewer checks
this precision before implementation begins.
