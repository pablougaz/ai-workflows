---
name: xp-review-test-refactoring
description: Use this skill when reviewing green test code for behavior-preserving improvements to business readability, domain behavior groupings, fixtures, hooks, test data and assertions. Inspect the complete owning specification and report mechanical test-only refactorings. Do not review production design or implement behavior changes.
---

# Review Test Refactoring

Review passing test code as executable business language. Produce a test-only
cleanup advisory. Do not review production design or change behavior.

## Resolve the test scope

Explicit review scope wins over Git-derived scope.

1. Accept named files, symbols, tasks, commits, or diff ranges as the starting
   scope.
2. Expand to the complete owning specification and its local support, not only
   changed lines; a new setup path may duplicate one elsewhere in the spec.
3. For story work, derive the test boundary from its plan and Git history.
   Otherwise inspect changes and identify every affected specification.
4. Resolve repository state and test commands; do not assume project tooling.

If no bounded test scope can be established, stop and request one instead of
reviewing the whole repository.

## Establish observed green

Discover the complete suite that exercises the bounded test scope and run it.
A targeted test may help during a mechanical step, but it is not the review
gate. Require an observed green suite before reviewing. If it fails, report
the failures and stop; refactoring starts from behavior that already passes.

For a review-only sweep, reuse recent green proof only when deterministic
evidence ties it to the same repository revision and unchanged working-tree
state. Record revision, status, command, and result. Mutation or drift
invalidates the green proof.

## Read the business conversation

A strong test lets a reader understand the business situation, consequential
action, and observable outcome without opening helper implementations. Use
Given-When-Then or Arrange-Act-Assert (AAA) as the readable ideal, not as a
template enforced by comments or a rigid line limit.

- Names describe business behavior and state. Reject planning identifiers such
  as story, task, ticket, or feature numbers in executable test names, helper
  names, and specification filenames.
- One test tells one behavioral story. Length is a review signal, not a hard
  threshold; a longer test may remain when inline detail makes the behavior
  clearer.
- Group related examples around a coherent domain concept or capability.
  When a specification mixes unrelated behaviors, propose business-named groups
  or separate specification files according to scenario cohesion and fixture
  ownership. A long file alone is insufficient reason to split; avoid arbitrary
  size limits, generic catch-all groups and numbered file fragments. Preserve
  every scenario/assertion, discovery by the test runner and setup/teardown
  isolation when moving tests; run the complete affected specifications.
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

## Apply shared refactoring mechanics

Read `../xp-plan-feature/references/refactoring-mechanics.md` before recommending
changes. Apply it to each finding; recommend one mechanical operation at a time.

Do not disguise a behavior change, new assertion, or missing example as test
cleanup. Report behavior gaps separately as out of scope.

For test-only proof, immediately rerun the complete owning specification after
each step, all affected specifications when a finding is complete, and the
broader required suite at commit/story boundaries. Review again until no
worthwhile finding remains or exceptions have explicit rationale.

## Report findings

Report only changes whose readability or maintainability value exceeds their
cost. Avoid speculative, formatting-only, and preference-only findings.

Return findings directly; keep compact results with the owning task and
story-wide results in the existing story/plan. Use a separate report only when
explicitly requested or required by project policy. Update current findings
in place rather than creating per-run files or appending a diary.

Include bounded scope and observed green baseline, then ordered stable finding
IDs (`TRF-01`, ...). Each finding names location, concrete pressure, one
mechanical step, exact owning-specification/affected-specification/broader-gate
commands, Status and Disposition. `Must` blocks; `Should` requires resolution
or reasoned deferral; `Consider` is optional. Record the result or rationale.
When no worthwhile refactoring exists, state that with scope and green proof;
do not invent findings to satisfy a preferred style.
