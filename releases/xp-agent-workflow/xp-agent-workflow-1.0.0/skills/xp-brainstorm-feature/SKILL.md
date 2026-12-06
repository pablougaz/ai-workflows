---
name: xp-brainstorm-feature
description: Use this skill to clarify or stress-test an XP feature before planning, or resume its discovery. Interview in question rounds, sharpen domain language, and obtain approval before handing off to XP planning. Do not create stories or implement the feature.
license: MIT; adapted portions have their notice in references/upstream-license.txt
---

# XP Feature Discovery

Compose both parts of Matt Pocock's grill-with-docs: read and apply
[grilling](references/grilling.md) and
[domain modeling](references/domain-modeling.md) together throughout discovery.
They are bundled here, so a separate installation is unnecessary. For source
or license audits, read [upstream provenance](references/upstream.md).

## Start or resume

Read project guidance, relevant code/tests, existing domain documents and the
feature's `brainstorm.md`, if present. Establish the intended outcome and scope.
Find facts with available read-only tools; use delegated exploration only when
already authorized. Facts still being investigated block only dependent questions.

Resolve glossary and ADR destinations from project/workspace instructions
before applying domain modeling. In a multi-repository workspace, reuse its
shared documents; a nested Git root is not a reason to create another glossary.
If inspection leaves ownership ambiguous, ask where the documents belong.

## Keep a compact discovery record

Use one `brainstorm.md` in the project's existing planning location. Keep the
outcome/scope, actual numbered questions and answers, unresolved decisions,
domain-document links, and approval there. Clearly distinguish recommendations
and provisional conclusions from confirmed answers. Partial answers leave the
other questions open; changed answers reopen dependent decisions and invalidate
affected approval. Update the current summary in place. Preserve existing Q&A
when resuming older brainstorms; add no parallel decision tables or transcripts.

## Hand off to planning

When all in-scope branches are settled or explicitly deferred and no material
fact is blocked, summarize the agreed outcome, boundaries and decisions. Obtain
explicit approval of that current understanding for XP planning, then record
the actual answer in `brainstorm.md`. Existing approval remains valid while its
scope and decisions are unchanged. Hand the record and domain-document links
to `$xp-plan-feature`. Approval to plan does not authorize implementation.
