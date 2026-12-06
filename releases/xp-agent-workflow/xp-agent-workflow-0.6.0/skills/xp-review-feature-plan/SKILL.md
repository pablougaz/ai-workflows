---
name: xp-review-feature-plan
description: Use this skill when reviewing an XP feature plan against code and planning rules. Validate work shape, task type, status, and the full RED, minimum GREEN, test-refactoring proof, then production-refactoring proof sequence for every behavior change. Do not implement the plan.
---

# Review Feature Plan

- Identify which feature to review.
- If it is not obvious, ask the user and state the feature name so they can correct it.
- Read the feature `plan.md` and story files.
- Inspect the relevant code before changing the plan.
- When any behavior task exists, read
  `../xp-plan-feature/references/behavior-task-contract.md` and treat it as the
  authoritative cardinality and mapping contract.
- Classify the work shape; read `../xp-plan-feature/references/work-shapes.md` when epic/feature/story boundaries are unclear.
- Check whether the plan fits the existing code instead of assuming a greenfield implementation.
- Look for stories that create new structures when existing code should be extended.
- Ask focused questions when trade-offs or product behavior are unclear.
- Return substantive findings to the author; record only mechanical spelling/link corrections directly.

## Mandatory Independent Review Gate

Review must be performed by a different actual agent/session from every
discovery and plan author, preferably the assigned implementer. The
orchestrator arranges the handoff, not an author silently approving their own
work. Read `../xp-plan-feature/references/plan-review-handoff.md` for packet
and receipt fields. If identity or assignment is missing, record
`Awaiting independent review` and request assignment; a fresh role label in the
same session is not independent review. Existing collaboration authorization
still applies; this skill does not create agents or send messages on its own.

Read the current plan, all affected stories, behavior inventory, domain/design
decisions and relevant code/specifications. Record exact reviewed file hashes
and repository revision. Material edits invalidate affected readiness evidence;
re-review that scope against its new hashes. Return product/specification gaps
to the author instead of fixing them and then self-approving the result.

If current files, hashes or revision cannot be inspected, add a blocking
finding requesting those exact inputs from the orchestrator. Stating that
hashes are unavailable is not a completed freshness check; keep Ready blocked
until the actual reviewer can verify the supplied inputs.

The verdict is `Needs changes` until the affected inventory is complete, every
assertion is concrete, unresolved product decisions are resolved or explicitly
excluded, project check policy is identified and all review findings have a
recorded disposition. Only the actual independent reviewer can record `Ready`.
Review covers expected RED failures in a plan; actual observed RED results and
green proofs remain pending until implementation. A plan is not rejected just
because tests have not been written yet. A Ready verdict does not authorize
implementation beyond the user's existing scope.

## Specification Completeness

Reject a task that merely names a plausible test but leaves its expected
outcome to the implementer. Check the reverse mapping from every approved
in-scope behavior to an existing test, discrete planned task or approved
exclusion. Open behavior decisions block the affected scope. Require concrete
Given inputs, When action, Then assertions/expected values, relevant side
effects, exact file/name and command for every NEW TEST and CHANGE EXISTING
variant. Use the behavior-task contract as the shared authority.

Verify the story's project completion policy and final Definition of Done
checkpoint. Do not invent mutation commands, thresholds or execution evidence.

## Review Criteria

- Stories describe observable behavior.
- Story increments are small and shippable.
- Tasks are `REFACTOR`, `BEHAVIOR CHANGE - NEW TEST`, or
  `BEHAVIOR CHANGE - CHANGE EXISTING`.
- The task table, heading, and test mapping repeat the full behavior subtype.
- By default, one behavior task maps to exactly one named new test or changed
  existing assertion.
- Reject generic `BEHAVIOR CHANGE`, unnumbered multiple or bundled tests,
  unrelated tests combined in one task, and a mapping missing the exact file,
  exact test name, Given-When-Then scope, RED action or changed assertion, or
  actual observed RED result field (Pending execution in a new plan).
- Allow multiple tests only as numbered variants of one business behavior. Each
  variant repeats the task subtype, exact file, exact test name,
  Given-When-Then scope, and corresponding same-numbered RED observation.
- Split different behaviors, owners, boundaries, subtypes, or independently
  achievable RED/GREEN cycles into separate tasks.
- Every BEHAVIOR CHANGE states this ordered lifecycle: RED, minimum GREEN,
  `$xp-review-test-refactoring` over the complete owning test scope, accepted
  test refactorings with green proof after each mechanical step,
  `$xp-review-production-refactoring`, accepted production refactorings with a
  second green proof, then both review dispositions before completion.
- Every test-refactoring finding requires each mechanical step to rerun the complete owning specification,
  finding completion to run all affected specifications, and the commit or story boundary to run the broader behavior
  suite or final gate.
- REFACTOR tasks preserve behavior by naming existing tests that pass before and after the mechanical step.
- REFACTOR tasks name the refactoring mechanic and why it makes a following behavior change easier.
- The order makes the first useful behavior easy to test.
- The plan uses existing code patterns where appropriate.
- Every story ends with a final REFACTOR task that establishes green, invokes
  both specialist reviewers over the complete story scope, resolves or
  explicitly dispositions worthwhile findings one mechanical step at a time,
  and reruns the named preservation tests.

## Outputs

- Persist the independent verdict and exact reviewed inputs in `plan-review.md` or the project equivalent.
- Return substantive specification changes to the author and re-review their revised inputs.
- Create `review-feature.md` in the feature folder only when the recommendations are larger than a few direct edits.
- If creating `review-feature.md`, keep it succinct with single-sentence numbered bullets.
