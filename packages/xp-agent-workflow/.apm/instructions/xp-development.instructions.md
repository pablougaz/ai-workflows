---
description: Apply the canonical XP task lifecycle and behavior-preserving refactoring discipline to code changes.
---

# XP Development

Before planning, implementing or completing an XP task, load the installed
`xp-plan-story` skill. It owns task specification, ordered TDD/reviews and scoped
commits; apply its execution contract without recreating the plan.

Make one small change and run its proof immediately; fix or revert a failure.
Keep behavior changes separate from mechanical refactoring, and test edits
separate from production edits during refactoring. Preserve old implementations
until callers migrate and existing tests pass. Use green boundaries for commits;
existing commit authorization carries forward without repeated approval prompts.

Use expressive names, small cohesive units and whitespace to reveal intent.
Treat explanatory code comments and Arrange/Act/Assert labels as design
pressure. Exceptions include licensing, generated interfaces, external protocol
constraints and irreducible safety/business rationale; justify each exception.
