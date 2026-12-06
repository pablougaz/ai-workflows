---
name: xp-definition-of-done
description: Use this skill at a planned story, feature or epic closeout checkpoint. Consume completed-work outcomes, satisfy project checks, and ensure actual status is correct. Do not re-audit task TDD history or implement fixes.
---

# XP Definition of Done

The implementer runs the story's planned closing checkpoint after its final
REFACTOR task completes. The orchestrator runs feature/epic closeout after all
required children complete. These checkpoints belong in the XP plans themselves;
project instructions may reinforce them and supply local check policy.

Read the existing work item, recorded completion outcomes, current relevant
inputs and project policy from AGENTS.md or its established linked location.

1. Confirm required tasks, final story refactoring and current independent plan
   readiness have recorded successful outcomes for this scope. Task execution
   and review own RED/GREEN observations and detailed contract verification;
   consume their results instead of reconstructing that history. Missing or
   stale outcomes return the unfinished work to its owner; do not invoke the
   specialist reviewers or perform their refactorings from this gate.
2. For a feature/epic, confirm every required child is complete and parent
   acceptance is satisfied. Additional parent work needs its own completed
   planned tasks. Use current child outcomes without repeating their audits.
3. Satisfy project checks due at this boundary, including configured tests,
   deterministic quality and mutation checks. Reuse valid results only for the
   required scope and unchanged relevant inputs, including uncommitted changes;
   run due checks whose results are missing or stale. Use project-owned commands,
   thresholds, applicability and cadence. Verify exit codes, report contents and
   complete target coverage; a partial mutation campaign is incomplete.
   Required but unspecified policy blocks closeout; never invent a limit or
   waiver. Project extensions run before finalization, with explicit reasons
   for checks not due or not applicable.
4. Recheck outcome/check freshness after running checks. Missing, stale, failed
   or incomplete proof means `Incomplete verification`; name the gap and owner
   and leave completion unadvanced.
5. Once verification passes, check actual persisted status for the exact scope.
   If correct, read back and confirm it; otherwise call `$xp-update-feature-status`
   with this passed verification result, then read back the saved status.
   The updater consumes verification, not a final Done verdict, and never calls
   this gate back. Return Done only after status is verified. Status bookkeeping
   alone does not invalidate code/test results.

Keep one compact completion entry in the existing story/plan/tracker: scope,
current outcomes and due check results, input identity, required report links
and verified status. Link task/child outcomes rather than copying them. Update
in place; separate receipts/logs require an explicit request or project policy.
The optional [policy template](assets/project-completion-policy.md) helps define
local checks without requiring a new file. Use the existing tracker/adapter.
Verification grants no new authority to change code or production, commit,
publish, create agents or contact providers.
