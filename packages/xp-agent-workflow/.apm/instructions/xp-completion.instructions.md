---
description: Require independent XP plan readiness and Definition of Done at story, feature and epic boundaries.
---

# XP Lifecycle Gates

Before implementation, use `xp-review-feature-plan` for the independent-agent
readiness gate; the orchestrator arranges review, preferably by the implementer.
XP plans contain owned closeout checkpoints. The implementer executes story
closeout after the final REFACTOR task; the orchestrator executes feature/epic
closeout after required children complete. Each calls `xp-definition-of-done`
before claiming Done. It consumes completion outcomes, satisfies due project
checks and ensures persisted status, invoking `xp-update-feature-status` only
when an update is needed. This instruction reinforces the planned checkpoints.

Project guidance supplies check commands/cadence and tracker configuration.
These skills own the procedures; keep current results in existing work items.
