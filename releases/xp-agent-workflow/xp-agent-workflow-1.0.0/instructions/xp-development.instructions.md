---
description: Apply the canonical XP task lifecycle and behavior-preserving refactoring discipline to code changes.
---

# XP Development

Before planning, implementing or completing an XP task, load
`xp-plan-feature/references/behavior-task-contract.md` from the installed skill
bundle. It owns task granularity, specification fields, ordered TDD/review
proof and final story refactoring; follow it throughout execution.

Make one small change and run its proof immediately; fix or revert a failure.
Keep behavior changes separate from mechanical refactoring, and test edits
separate from production edits during refactoring. Preserve old implementations
until callers migrate and existing tests pass. Use green boundaries for commits;
committing still requires the user's authorization.

Use expressive names, small cohesive units and whitespace to reveal intent.
Treat explanatory code comments and Arrange/Act/Assert labels as design
pressure. Exceptions include licensing, generated interfaces, external protocol
constraints and irreducible safety/business rationale; justify each exception.
