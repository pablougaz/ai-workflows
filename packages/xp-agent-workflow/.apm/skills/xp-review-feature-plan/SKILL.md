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
decisions and relevant code/tests. Apply the
`../xp-plan-feature/references/behavior-task-contract.md` in full;
it owns granularity, concrete expectations, coverage, lifecycle and final
story refactoring. Read `../xp-plan-feature/references/work-shapes.md`
only if the decomposition is unclear.

Check that scope is reconciled, increments are small and useful, and current
code can support the proposed plan. Verify the plan follows the planner's
task-first layout and names the project completion policy/check commands.
Require an implementer-owned story closing checkpoint after the final REFACTOR
task, and orchestrator-owned closeout checkpoints in applicable feature/epic
plans. Missing checkpoints or owners block Ready; AGENTS.md is reinforcement.
Return unresolved product decisions and substantive changes to the author;
only mechanical spelling/link fixes may be made directly. A new plan's actual
execution evidence correctly remains pending.

Update one review entry in `plan.md` (or the existing tracker): reviewer and
author identities, reviewed story/task scope, input identity, verdict and
unresolved findings. Input identity must distinguish reviewed content from
later edits: Git revision plus identified working changes, or relevant file
hashes when necessary. Missing/uninspectable inputs block readiness.

Use `Needs changes` until all blocking findings are resolved; only the actual
independent reviewer records `Ready`. Material changes to scope, expectations,
task mappings or constraints invalidate readiness for affected work and require
re-review. Keep findings beside the verdict; a separate review/handoff file is
needed only when explicitly requested or required by project policy. A Ready
verdict does not expand implementation authorization.
