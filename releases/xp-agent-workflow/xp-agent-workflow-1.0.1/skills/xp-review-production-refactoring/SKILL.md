---
name: xp-review-production-refactoring
description: Use this skill when reviewing green production code for behavior-preserving improvements to simple design, cohesion, immutability, state ownership, dependencies, duplication and comments. Accept explicit files, symbols, tasks, commits or diffs; otherwise inspect bounded Git changes. Do not review test readability or implement behavior changes.
---

# Review Production Refactoring

Review completed, passing production code for worthwhile structural
improvements that preserve behavior. Produce an evidence-based production-only
cleanup advisory; do not review test readability or implement the findings.

## Resolve the production scope

Explicit review scope wins over Git-derived scope.

1. Treat an explicit scope as authoritative when the caller names files,
   symbols, story tasks, commits, or a diff range. Include the production
   collaborators needed to understand it and the tests that prove its behavior.
2. For story-end review, read the active story and plan, then use Git history to
   resolve the complete story boundary. Include staged and unstaged work. Use a
   merge-base only when the discovered branch is dedicated to that story.
   Never assume the latest commit represents the entire story.
3. For non-story work without explicit scope, inspect staged and unstaged
   changes and identify the bounded production code they affect.
4. Resolve paths and repository state with tools. Do not assume a language,
   framework, integration branch, planning-folder name, or test command.
5. Read enough surrounding code to understand behavior and existing patterns;
   do not judge changed lines without their context.

If no bounded production scope can be established, stop and request one
instead of reviewing the whole repository.

## Establish green

Discover test commands from repository guidance and the active story. For a
story, run its complete declared suite; otherwise run the complete relevant
suite that exercises the production scope. A targeted test is not the gate.
Require observed green before reviewing. If the suite fails, report the
failures and stop: refactoring starts from behavior that already passes.

## Review production design

Apply Simple Design, SOLID, DRY, and YAGNI in service of behavior already under
test.

- Prefer intention-revealing names, small cohesive units, guard clauses, and
  explicit domain concepts.
- Find mixed responsibilities, hidden dependencies, duplicated knowledge,
  primitive obsession, complex conditionals, unnecessary mutation, and dead
  or speculative code.
- Prefer immutable objects/collections and pure transformations. Express state
  transitions explicitly; separate domain calculations from I/O and side effects.
  Where mutation is necessary, keep ownership and lifetime clear, updates local,
  and shared aliases from silently changing another caller's state.
- Treat comments as a design failure by default. Do not add or rewrite comments
  to explain code; refactor toward expressive names, types, and structure.
  Allow comments only in exceptional cases: licensing, generated interfaces,
  external protocol constraints, or irreducible safety or business rationale
  that cannot be encoded in code. Require each exception to explain why.
- Favor composition and clear dependency boundaries where current design
  pressure justifies them; do not introduce abstractions for hypothetical use.
- Treat method length and similar metrics as investigation signals, not rigid
  thresholds.

Tests are behavior proof for this review, not a second review target. Test
structure, fixtures, hooks, scenario language, and assertion style are out of
scope for the production-refactoring lens.

Do not disguise a behavior change as cleanup. Report behavior gaps separately
as out of scope for this refactoring-only review.

## Apply shared refactoring mechanics

Read `../xp-plan-feature/references/refactoring-mechanics.md` before recommending
changes. Apply it to each finding; recommend one mechanical operation at a time.

## Report findings

Report only changes whose readability, design, or maintainability value exceeds
their cost. Avoid speculative, formatting-only, and preference-only findings.

For every finding include:

- Stable finding ID, such as `PRF-01`.
- Priority: `Must` blocks completion; `Should` requires a fix or written
  deferral; `Consider` is optional and non-blocking.
- Location: file and the narrowest useful symbol or line.
- Evidence: the concrete smell and why it impedes understanding or change.
- Mechanical refactoring: name the smallest structural operation.
- Preservation proof: the existing test command or test case to run before and
  after the change.
- Status and Disposition: start `Open`; record `Resolved`, `Deferred`, or
  `Rejected` with the result or rationale.

State explicitly when no worthwhile refactoring is found.

Return the review directly and keep its compact disposition with the owning
task. Reuse the existing story/plan review area for story-wide results. Create
or update a separate report only when explicitly requested or required by
project policy; replace its current findings rather than appending a diary.
