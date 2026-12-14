---
name: xp-update-feature-status
description: Use this skill to record verified XP progress or finalize status after Definition of Done checks pass. Update and read back the existing tracker; do not repeat the completion audit or invoke Definition of Done.
---

# Update XP Status

Reload the active work item and actual progress. Task status lives in its
story's task table; story status lives in the feature table; feature status
lives in the epic table when one exists. Keep one current source per level,
updating displayed summaries from it. Use the existing project tracker/adapter.

## Task progress

For task completion, apply `../xp-plan-story/SKILL.md` to actual
outcomes. Verify lifecycle proof and the scoped commit in Git, or a recorded
no-diff outcome, before marking Completed; unrelated working changes may remain.
Other progress updates do not require a completion audit. The implementer owns
keeping task progress current throughout execution, including the final REFACTOR.

## Story, feature and epic closeout

Require the exact scope/current inputs and passed verification result supplied
by `$xp-definition-of-done`. Consume that decision without reopening task TDD
history or repeating project checks. Confirm required children are complete.
If verification is absent, return to the caller's planned closeout checkpoint;
do not invoke DoD yourself or wait for its final Done verdict. Verification
passes before this call; Done follows successful status read-back.

Use `Not Started -> Next -> In Progress -> Completed`. If the intended status
is already correct, verify it without rewriting it. Otherwise update it and
read it back. A write/read failure is incomplete finalization, not success.
A completed child never closes its parent; advance the next planned item only
when appropriate. Update current results in place, without separate receipts.

Perform this bookkeeping as part of the assigned work without another prompt.
Follow project archival policy; otherwise ask before moving completed feature
folders to `9-Completed`. Never invent a parallel tracker or planning tree.
