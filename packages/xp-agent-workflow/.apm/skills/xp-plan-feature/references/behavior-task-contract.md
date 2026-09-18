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
  Given/When/Then scope, RED action, and observed RED result.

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
6. Corresponding numbered RED observation: the command and expected failure
   seen before minimum GREEN.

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
  - Given / When / Then: <one behavior>
  - RED action: add the named test and run `<exact command>`.
  - RED observation: <expected behavior-specific failure>.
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
   - Given / When / Then: <variant 1>
   - RED action: add the named test and run `<exact command>`.
   - RED observation 1: <expected failure>.
2. **BEHAVIOR CHANGE - NEW TEST**
   - File: `<exact path>`
   - Test: `<exact test name>`
   - Given / When / Then: <variant 2>
   - RED action: add the named test and run `<exact command>`.
   - RED observation 2: <expected failure>.
```
