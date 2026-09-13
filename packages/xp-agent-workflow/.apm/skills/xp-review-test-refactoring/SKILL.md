---
name: xp-review-test-refactoring
description: Use this skill when reviewing green test code for behavior-preserving improvements to business readability, scenario structure, fixtures, duplication, hooks, test data, and assertions. Inspect the complete owning specification and report mechanical test-only refactorings. Do not review production design or implement behavior changes.
---

# Review Test Refactoring

Review passing test code as executable business language. Produce an
evidence-based test-only cleanup advisory. Do not review production design or
implement behavior changes.

## Resolve the test scope

Explicit review scope wins over Git-derived scope.

1. Accept named files, symbols, tasks, commits, or diff ranges as the starting
   scope.
2. Expand that starting point to the complete owning specification, including
   its local helpers, fixtures, hooks, and test doubles, not only the changed
   or diff lines: a new setup path may duplicate an existing one
   elsewhere in the same specification.
3. For story work, use the active story and Git history to establish the test
   boundary. For other work without explicit scope, inspect staged and
   unstaged changes, then identify the complete specifications they affect.
4. Resolve repository state and test commands with tools. Do not assume a
   language, runner, folder layout, planning convention, or command.

If no bounded test scope can be established, stop and request one instead of
reviewing the whole repository.

## Establish observed green

Discover the complete suite that exercises the bounded test scope and run it.
A targeted test may help during a mechanical step, but it is not the review
gate. Require an observed green suite before reviewing. If it fails, report
the failures and stop; refactoring starts from behavior that already passes.

For a review-only sweep that makes no repository changes, a recent observed
green proof may be reused only when deterministic evidence ties it to the same
repository revision and unchanged working-tree state. Record the revision,
working-tree status, command, and result. Any mutation or drift invalidates the
green proof and requires the complete suite to rerun. During actual refactoring,
never reuse the baseline as post-change proof: rerun the relevant proof after
each accepted refactor and finish with the complete required suite.

## Read the business conversation

A strong test lets a reader understand the business situation, consequential
action, and observable outcome without opening helper implementations. Use
Given-When-Then or Arrange-Act-Assert (AAA) as the readable ideal, not as a
template enforced by comments or a rigid line limit.

Review for these pressures:

- Names describe business behavior and state. Reject planning identifiers such
  as story, task, ticket, or feature numbers in executable test names, helper
  names, and specification filenames.
- One test tells one behavioral story. Length is a review signal, not a hard
  threshold; a longer test may remain when inline detail makes the behavior
  clearer.
- Setup, action, and assertion stay at one consistent abstraction level.
  Construction-heavy helpers that mix scenario intent, infrastructure
  assembly, lifecycle actions, and observation collection need smaller,
  intention-revealing extractions.
- Consequential actions and observable assertions remain visible. Do not hide
  the behavior behind a fluent mini-language or an opaque setup function.
- Behavior-defining values remain visible in the example. Stable incidental
  data may move into immutable business-named fixtures, builders, or defaults.
- Magic values and repeated magic strings have business names when the reader
  would otherwise have to reconcile them manually.
- Assertions describe outcomes. Wrap raw calls, counters, or interaction
  sequences only when a business-expressive assertion makes the proof clearer.
- Duplication is weighed against clarity. Compare fixture construction across
  the complete owning specification before introducing another setup path.

## Review hooks and fixtures

Prefer a fresh, safe common baseline near the top of the specification when
sibling contexts repeatedly construct the same fixture graph. A top-level
setup hook is useful only when it does not create shared mutable state or hide
behavior-defining variation.

Allow a nested hook such as `beforeEach` only when it expresses the delta or
specialization from a clearly named parent context. A nested hook that rebuilds
the common baseline is duplicate fixture construction, not contextual setup.

Keep support close to its owning behavior area unless it is genuinely reused
across independent specifications. Choose the narrowest honest abstraction:
inert fixtures for stable example data, builders for readable variation, and
fakes, stubs, or spies according to the behavior they provide.

## Keep refactoring mechanical
Do not disguise a behavior change, new assertion, or missing example as test
cleanup. Report behavior gaps separately as out of scope.

Recommend one small mechanical refactoring at a time, such as Rename, Extract
Function, Extract Fixture, Introduce Builder, Move Setup, Inline Helper, or Split
Test. Each mechanical test refactoring starts green and immediately reruns at
least the complete owning specification. When a finding is complete, run all
affected specifications; at each commit or story boundary run the broader
required behavior suite or final gate. Review again until no worthwhile finding
remains or exceptions have explicit rationale.

## Report findings

Report only changes whose readability or maintainability value exceeds their
cost. Avoid speculative, formatting-only, and preference-only findings.

Make the report an executable handoff: bounded scope, green baseline, then
ordered stable finding IDs (`TRF-01`, ...), with one mechanical step per finding. Each finding names
its location, concrete evidence, smallest mechanic, and mutable Status and
Disposition. Its preservation proof names the immediate owning-specification
command; that exact owning-specification command, affected-specification
command, and broader completion gate are executable. `Must` blocks; `Should`
needs resolution or written
deferral; `Consider` is optional. Start `Open`; record `Resolved`, `Deferred`,
or `Rejected` with the result or rationale.

```markdown
Scope: <complete owning specification and local support>
Green baseline: <revision, working-tree state, exact command, result>
| ID | Priority | Location | Evidence | Mechanical refactoring | Preservation proof | Status | Disposition |
|---|---|---|---|---|---|---|---|
| TRF-01 | Must, Should, or Consider | file:line or symbol | observed pressure | one named mechanic | immediate: `<owning-spec command>`; affected: `<affected-spec command>`; broader: `<completion gate>` | Open | pending |
Report completion gate: `<exact broader suite or final gate command>`
```

When the bounded scope is already expressive, use:

```markdown
No worthwhile refactoring.
- Scope: <complete owning specification reviewed>
- Green proof baseline: <revision, clean working-tree state, command, and result>
- Rationale: <why length or structure does not obscure behavior>
```

Do not invent a finding merely because a test is long or does not match a
preferred style.
