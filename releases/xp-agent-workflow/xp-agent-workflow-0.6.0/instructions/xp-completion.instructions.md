---
description: Require independent XP plan review before implementation and evidence-gated completion with status updates after every story, feature and epic.
---

# XP lifecycle gates

Before implementing an XP plan, require xp-review-feature-plan by a different
actual agent/session from the discovery and plan authors, preferably the
implementer. The orchestrator arranges the handoff and handles findings. If
independent review is unavailable, record Awaiting independent review rather
than self-approving the plan. A material plan change invalidates affected
readiness evidence. Existing authorization still governs agent creation,
messages and implementation.

After every story, feature and epic, always run xp-definition-of-done before
claiming completion. The gate includes project-specific completion policy,
required deterministic quality and mutation checks at their declared cadence,
current final specialist reviews, and xp-update-feature-status. Verification
must pass before status changes; actual status must be checked before Done.
Project wrappers add checks to the core gate before finalization, not after.

Each project owns commands, quality thresholds, cadence and tracking adapters.
An absent or failed required check means incomplete verification, not a pass.
Installing skill files alone does not inject this rule into a consumer's
context: include this instruction through APM compilation into AGENTS.md or
copy the documented lifecycle rule into that project's existing AGENTS.md.
