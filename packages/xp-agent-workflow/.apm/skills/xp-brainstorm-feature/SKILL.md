---
name: xp-brainstorm-feature
description: Use this skill to clarify or stress-test an XP feature, or resume discovery, using Matt Pocock's grilling and domain modeling before approval for planning. Do not create stories or implement the feature.
---

# XP Feature Discovery

Read project/workspace guidance, relevant code/tests and the feature's existing
`brainstorm.md`. Establish the intended outcome and scope.

Before asking questions, load and apply Matt Pocock's installed
`grill-with-docs`, `grilling` and `domain-modeling` together. Invoke where supported;
otherwise locate actual SKILL.md files using the catalog or configured skill
roots and read them, including required format files. Missing companions block
discovery; report them without installing or substituting copied adaptations.

Resolve canonical glossary and ADR locations from AGENTS.md or its linked
project policy. If either location is unspecified, ask the user before writing
domain documents. Reuse shared workspace documents across nested repositories;
pass these destinations to domain modeling instead of its default locations.

Follow grilling's exact question/recommendation format and decision-tree rounds;
let domain modeling own glossary updates and ADR decisions. Use available tools
for facts; delegation requires existing authority. Partial answers stay open;
changed answers reopen dependent decisions and invalidate affected approval.

Record every actual question round, recommendation, user answer and decision
in the feature's single `brainstorm.md`, preserving Q&A when resuming. Update
the scope/open-question summary in place; omit tool chatter and action logs.
Link the shared domain documents and state what changed or why none was needed.

Once in-scope branches are settled or explicitly deferred and material facts
are unblocked, request planning approval of the current understanding. Record
the actual answer, then hand
`brainstorm.md` and domain-document links to `$xp-plan-feature`. Approval stays
valid only for unchanged scope/decisions and does not authorize implementation.
