---
name: xp-plan-feature
description: Use this skill when turning an approved feature brainstorm or an explicit small request into an XP plan. Classify work shape, create the smallest useful structure, and require RED, minimum GREEN, test refactoring with green proof, then production refactoring with green proof for every behavior change. Do not implement the plan.
---

# Feature Planning

Create a plan for **$ARGUMENTS:Feature name**. Keep `plan.md` and story files succinct. Complete behavior specifications take precedence over brevity; never omit inputs, concrete assertions or required evidence fields to shorten a task.

Before creating files, classify the work shape. Read `references/work-shapes.md` if there is any ambiguity.

## Feature Folder Setup

- Check if the feature folder exists in `./pensieve/` or `./plan/`.
- If not found, ask which priority folder to use: `0-Now`, `1-Next`, `2-Later`, `3-Backlog`, or `9-Completed`.
- Default to `3-Backlog` when the user has no preference.
- Create the smallest useful structure:
  - epic folder when the work contains multiple features.
  - feature folder with multiple story files when the work contains multiple shippable behaviors.
  - feature folder with one story file when the work is a single-story feature.
- Check for `brainstorm.md` in the feature folder. For brainstormed work, require
  the brainstorm to be explicitly approved for planning; an in-progress or
  provisional brainstorm cannot authorize a plan.
- If `brainstorm.md` is missing, ask the user to run
  `$xp-brainstorm-feature` first or provide enough explicit context when the
  work is small and does not need brainstorming.

## Approved Discovery Handoff

When discovery is needed, use `../xp-brainstorm-feature/SKILL.md` for its
decision-tree interview and domain documentation. Resume it instead of writing
stories from an in-progress brainstorm. Once explicitly approved, reload the
persisted record and its glossary/ADR links before drafting the plan.

- Verify current approval: `Approved revision` must match `Decision revision`
  when revisions are present. Changed prerequisites, reopened decisions,
  unresolved material questions or required facts return the work to discovery.
- For legacy brainstorms without revision fields, require actual explicit
  approval and verify that no later answer changed its scope or decisions.
- Map approved outcomes to shippable XP stories. Link each story's acceptance
  behavior to its source question/decision IDs and relevant domain documents;
  for legacy records, cite the original answer instead of inventing IDs.
- Keep domain terms consistent. Carry lasting constraints into Implementation
  Notes without turning tentative abstractions into implementation-only stories.
- Use the XP structures below. Discovery documents supplement `plan.md` and
  `story-##-description.md`; they do not replace them with another spec or
  ticket format. Planning does not authorize implementation.
- Leave observed RED results, green proofs and review dispositions pending
  execution until actually observed. Planned RED actions and expected failures
  are distinct from execution evidence; do not invent a completed test run.

## Mandatory Independent Readiness Review

Before implementation, require the mandatory `$xp-review-feature-plan` gate.
The orchestrator arranges review by a different actual agent/session from the
discovery and plan authors, preferably the assigned implementer. If no distinct
reviewer is available, persist `Awaiting independent review` and leave
implementation blocked; self-review does not satisfy this gate.

Read `references/plan-review-handoff.md` when preparing or resuming the handoff.
Persist author/reviewer identities, exact scope and current input hashes,
behavior inventory and open decisions. The orchestrator routes the packet
using already authorized collaboration, and the reviewer records `Ready` or
`Needs changes`. This instruction does not authorize creating agents or
sending messages outside the current delegation authority. In a single-agent
session, ask the user/orchestrator to arrange independent review.

Material changes to scope, behaviors, assertions, task mappings or design
constraints invalidate the affected Ready receipt. Return that scope for
independent review. A Ready verdict does not expand existing implementation
authorization. Do not implement as part of this planning skill.

## Behavior Inventory and Specification Readiness

Maintain a behavior inventory in `plan.md`, before the story tracking table:

| Behavior ID | Given / When / concrete Then | Disposition | Story/task and exact test mapping | Source decision |
|---|---|---|---|---|
| <documentation ID> | <one discrete behavior> | Existing / Planned / Deferred / Open | <file, test, task or approved reason> | <discovery decision> |

Reconcile every known in-scope behavior, including applicable failure and
boundary cases. Existing means inspected test evidence; Planned means an
atomic task mapping; Deferred requires explicit scope approval; Open blocks
readiness for affected work. Do not infer application-wide coverage from this
feature inventory. Documentation IDs do not belong in executable test names.

Every NEW TEST and CHANGE EXISTING mapping must state concrete inputs,
observable assertions with expected values, relevant side effects or their
absence, exact test file/name and runnable command. Multiple assertions can
specify one behavior; different independently achievable behaviors remain
separate tasks. Placeholder outcomes such as "works correctly" or "handles
errors" are not ready. Keep unknown product decisions open for discovery or a
bounded research spike; the implementer chooses code, not unspecified behavior.

## Design and Refactoring Timing

When a concrete architecture, seam or testability question affects the next
increment, read `references/design-timing.md`. A bounded design pass can occur
before planning or when a story reveals a new obstacle. Record the rationale,
existing preservation tests and any material plan changes. Known structural
preparation becomes an explicit green REFACTOR task; speculative abstractions
do not become stories. Final specialist reviews still run at story completion.

## plan.md Structure

Create `plan.md` with:

- Feature title.
- Brief overview, 2-3 sentences maximum.
- Behavior inventory reconciling the approved scope to exact test/task mappings.
- Story tracking table: Story | Description | Status.
- Implementation Notes section covering abstractions, patterns, and testability approach.

## Story Breakdown Rules

- Behavior-driven, not implementation-driven.
- First question: "What is the first behavior test I want to write?"
- Use Given-When-Then for behavior tasks.
- Keep stories small and shippable.
- Do not create stories inside stories.
- Do not force a tiny feature into multiple stories; use one story with tasks.
- Use fewer than 10 stories, ideally around 5.
- If a feature needs more than 10 stories, suggest splitting it into an epic with features.
- Do not create abstraction-only stories; abstractions emerge through REFACTOR tasks.
- Order stories from simplest observable behavior to most complex.
- Use statuses: Not Started, Next, In Progress, Completed.
- Start all stories as Not Started except the recommended first story, which is Next.
- Name story files as `story-##-description.md`.
- End every story with a final REFACTOR task that repeats both specialist
  reviews over the complete story scope, resolves or explicitly dispositions
  every actionable finding, and reruns the relevant story test suite.

## TDD Task Rules

Each story task is one of:

- REFACTOR: extract or rearrange code while all existing tests stay green.
- BEHAVIOR CHANGE - NEW TEST: add one named test, make it pass, then refactor.
- BEHAVIOR CHANGE - CHANGE EXISTING: change one named existing assertion,
  make it pass, then refactor.

Before drafting or revising any behavior task, read
`references/behavior-task-contract.md`. By default, one behavior task owns
exactly one named test or changed assertion. Same-behavior test variants may
share a task only through that contract's numbered form; split different
behaviors, owners, boundaries, subtypes, or independently achievable cycles.

Do not create separate task files. Tasks live in the story markdown file, first in the task status table and then in the task detail section.

A BEHAVIOR CHANGE task is the full TDD cycle. Do not split "write test" and
"make test pass" into separate tasks. State its ordered lifecycle explicitly:
RED, minimum GREEN, `$xp-review-test-refactoring` over the complete owning test
scope, accepted test refactorings one mechanical step at a time with green
proof after each, `$xp-review-production-refactoring`, then accepted production
refactorings one mechanical step at a time with a second green proof. Record
both review dispositions before completion.
For every test-refactoring finding, each mechanical step immediately reruns its
complete owning specification, finding completion runs all affected
specifications, and the commit or story boundary runs the broader behavior
suite or final gate.

For BEHAVIOR CHANGE - CHANGE EXISTING, intentionally change the named existing
assertion or expectation to the new desired behavior first. Run the test and
record the observed RED failure, then make the minimum production change to pass.

If adding a behavior feels awkward, add a REFACTOR task first to make the change easy. Read `references/refactoring-mechanics.md` and `references/design-for-change.md` when drafting REFACTOR tasks.

## Story File Structure

Each story file contains:

- Story title.
- Brief description, 1-2 sentences.
- Task status table: # | Task | Type | Status. Type uses the full
  `BEHAVIOR CHANGE - NEW TEST` or `BEHAVIOR CHANGE - CHANGE EXISTING` subtype,
  never generic `BEHAVIOR CHANGE`.
- Task details section below the table.

Use this task heading format:

```text
Task ##: Task Name - TYPE DETAIL
```

For BEHAVIOR CHANGE - NEW TEST:

- Name the new behavior in Given-When-Then format.
- Include a test mapping labeled with the full subtype, exact test file, exact
  test name, RED action, and observed RED result.
- End with a Refactor bullet naming the complete post-GREEN test-review,
  test-refactor, production-review, and production-refactor sequence and its
  green proofs.

For BEHAVIOR CHANGE - CHANGE EXISTING:

- Describe the behavior change.
- Include a test mapping labeled with the full subtype, exact test file, exact
  test name, exact assertion or expectation changed, and observed RED result.
- End with a Refactor bullet naming the complete post-GREEN test-review,
  test-refactor, production-review, and production-refactor sequence and its
  green proofs.

For REFACTOR:

- State what abstraction or structure changes.
- Name the refactoring mechanic.
- Explain why the refactor makes the next behavior change easier.
- Name the existing test command or test case that proves behavior is preserved before and after the step.

The final story task is a REFACTOR task: establish green, run
`$xp-review-test-refactoring`, resolve or explicitly disposition its findings
with green proof after each accepted step, then run
`$xp-review-production-refactoring`, resolve or explicitly disposition its
findings with another green proof, and finally run the complete story suite. If
either review finds nothing worthwhile, record that result and leave that code
alone.


## Completion Handoff

After every story, feature and epic, run `$xp-definition-of-done` before
claiming completion. The gate verifies final reviews and project-required
checks, then invokes `$xp-update-feature-status` and verifies the resulting
status. Planning must name the relevant project completion policy and commands
or leave their resolution explicitly open; never invent a mutation tool or
threshold. Include the final story REFACTOR task and a DoD checkpoint in each
story; a passing test alone is not a completion verdict.
