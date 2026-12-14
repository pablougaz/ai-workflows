---
name: xp-review-feature-plan
description: Use this skill for independent readiness review of an XP plan and its stories against current code and the behavior-task contract. Return a readiness verdict; do not implement the plan.
---

# Independent XP Plan Review

The orchestrator assigns a different actual agent/session from every discovery
and plan author, preferably the implementer. Changing role labels is not
independence. If no independent reviewer is assigned, record
`Awaiting independent review`; leave implementation blocked. This skill grants
no authority to create agents, message others or begin implementation.

Read the current request/approved discovery, plan, affected stories, domain
decisions and relevant code/tests. Load and apply
`../xp-plan-story/SKILL.md` in full; it owns task specification,
execution and story closeout. Read `../xp-plan-feature/references/work-shapes.md`
only if the decomposition is unclear.

Check scope, feature-plan layout, current code and named project completion checks:

- Story layout: at most two overview sentences, then task table, then task details
  immediately. Excess narrative before the table, between table and details,
  or outside the task template returns to the author for trimming/relocation.
- Scope: multiple independently useful increments return to the author for
  splitting into stories; each replacement story needs independent readiness
  review. Recommend the split; do not rewrite the scope yourself.
- Business language: inspect EVERY Given/When/Then and assertion for a business
  rule/observable contract. Concrete examples must illustrate the rule; reject
  coupling to private state, helper structure or incidental implementation details.
- Tasks: require the template, complete numbered variant sub-bullets, explicit
  RED/minimum GREEN for behavior tasks, preservation GREEN for refactors, and both named reviews.
- Commit: EVERY task ends with the contract's Commit bullet, including preparatory
  and final REFACTOR tasks. A story-level reminder alone does not satisfy it.
- Closeout: final story REFACTOR, implementer-owned story checkpoint, and
  orchestrator-owned feature/epic checkpoints. Missing owners/checkpoints block Ready.

Return unresolved product decisions and substantive changes to the author;
only mechanical spelling/link fixes may be made directly. A new plan's actual
execution evidence correctly remains pending.

Update one entry in `plan.md`/existing tracker: reviewer/author identities, scope,
input identity (Git revision plus identified working changes, or relevant hashes),
verdict and findings. Missing/uninspectable inputs block readiness.

Use `Needs changes` until all blocking findings are resolved; only the actual
independent reviewer records `Ready`. Material changes to scope, expectations,
task mappings or constraints invalidate readiness for affected work and require
re-review. Keep findings beside the verdict; a separate review/handoff file is
needed only when explicitly requested or required by project policy. A Ready
verdict does not expand implementation authorization.
