---
name: xp-definition-of-done
description: Use this skill before declaring an XP story, feature or epic complete, or when asked to verify completion evidence. Check behavior coverage, independent plan readiness, final refactoring reviews and project-specific tests/quality/mutation policy, then update and verify status. Do not implement fixes or claim missing evidence passed.
---

# XP Definition of Done

Own the completion decision for a bounded story, feature or epic. The core
gate runs after every such boundary, even when its child tasks are green.
Project rules and wrappers may add requirements; they cannot bypass this gate.

## Resolve scope and project policy

1. Reload the work item, approved discovery, behavior inventory, independent
   plan-review receipt, current code/specification inputs and Git state.
2. Read the project's `AGENTS.md` and completion policy. Follow its existing
   policy location; `assets/project-completion-policy.md` is a template when
   defining one, not an implicit policy. Resolve exact commands, applicability,
   cadence, report locations and thresholds owned by the project.
3. For code changes, resolve the required deterministic tests/quality checks
   and mutation-test policy. Required commands that are unspecified are an
   unresolved policy question, not permission to skip them. Explicit project
   applicability decisions may mark a check not due or not applicable with a
   reason; do not infer that from absent configuration. Never invent a tool,
   numeric threshold, waiver or successful run.
4. A project-specific wrapper supplies its extra checks/evidence to this core
   before finalization. Running the core, updating status, and only then running
   a required project extension is not valid completion ordering.

## Verify the core and extension evidence

1. Reconcile every approved in-scope behavior against implemented, passing
   specifications. Compare exact test names/files, concrete assertions and
   changed existing expectations with the inventory. Scope exclusions require
   actual approval, not silent omission. Verify the independent plan review
   covers current material inputs; author self-review is insufficient.
2. For behavior changes, inspect actual RED and GREEN evidence. Expected RED
   failures in a plan are not observed failures. Verify both per-task review
   dispositions and green proofs. REFACTOR tasks instead require existing
   preservation tests green before and after each mechanical step.
3. For a story, require its final REFACTOR task to establish green, run
   `$xp-review-test-refactoring` over the complete owning test scope, apply or
   explicitly disposition findings with green proof after each accepted step,
   then run `$xp-review-production-refactoring` over the story's production
   scope with findings dispositioned and another green proof. Run the complete
   relevant story suite. Reuse an already executed final review only when
   input hashes and scope prove it is current; otherwise run the missing or
   stale review. A no-findings result is recorded without forcing a refactor.
4. Run every project-required check due at this boundary, including configured
   deterministic quality checks and mutation campaigns. Verify exit codes,
   current source/specification identity, report contents and complete target
   coverage. A generated report or a green test suite alone is not proof of a
   complete mutation campaign. Report missing, stale, failed or incomplete
   required evidence as `Incomplete verification`; state the concrete remedy.
5. For a feature or epic, inspect child completion receipts and their scope,
   plus parent acceptance and integration/quality/mutation checks due under
   project policy. Do not claim child evidence is fresh for changed inputs or
   blindly rerun all child campaigns. New parent production changes need the
   applicable ordered specialist reviews and current proofs as well.
6. Recheck relevant code/specification hashes before finalizing. A material
   change after a check invalidates that evidence. Expected status/receipt
   bookkeeping changes do not pretend the code or tests changed.

## Close status as part of completion

Only after all required core and project checks pass, invoke
`$xp-update-feature-status` with the passed evidence and exact boundary; verify
the persisted task/story/feature/epic status and linked receipt afterward.
Do not return Done before the status write succeeds. If status cannot be
updated, report `Incomplete verification` and preserve the evidence for retry.

The status updater consumes this gate's result; it does not invoke this skill
recursively. A caller cannot bypass the gate by requesting a status change
directly. For an epic, verify constituent features before closing the epic;
closing one story never implies its feature or epic is complete.

Save the receipt in the work item's planning folder as `completion.md`, or the
project's established receipt location. Preserve previous boundary receipts
when closing a parent. For Mission-managed work, use its existing tracker and
status adapter without duplicating a Pensieve planning tree; when no such
adapter is configured, status remains incomplete rather than assumed updated.

```markdown
# Completion: <story / feature / epic and identifier>

- Scope and current inputs: <paths, revision, relevant hashes>
- Independent readiness: <reviewer, reviewed scope and current receipt>
- Acceptance/behavior coverage: <inventory and exact passing specifications>
- RED/GREEN evidence: <actual command results or applicable refactor proof>
- Final test review: <scope, findings disposition and current green proof>
- Final production review: <scope, findings disposition and current green proof>
- Project policy: <path, boundary and required checks>
- Check receipts: <exact commands, exit codes, report paths, input identity>
- Not-due/not-applicable checks: <project-policy reason, not an invented waiver>
- Verification: Passed / Incomplete verification
- Status update: Pending / Verified, with actual recorded state
- Final verdict: Done only when verification passed AND status is verified
- Remaining limitations or remedies: <specific conditions, or None>
```

Reviewing evidence does not authorize fixing code, changing scope, skipping a
gate, running consequential production commands, committing or publishing.
Continue within existing task authority; surface a concrete blocker when the
required action has not been authorized.
