# Domain documents during XP discovery

Adapted from Matt Pocock's domain-modeling workflow; source and MIT notice are
in `upstream.md` and `upstream-license.txt` beside this file.

## Establish the vocabulary

Read the repository's glossary and ADR conventions before creating documents.
If `GLOSSARY-MAP.md` exists, follow it to the current bounded context. Otherwise
use its existing `GLOSSARY.md`; if neither exists, create a root glossary lazily
when the first domain-specific term is confirmed. Follow an established docs
destination rather than imposing another tree. Ask about the context only
when inspection cannot resolve it and the choice affects the meaning.

Challenge ambiguous terms with concrete scenarios. If "account" could mean a
customer or a login identity, propose precise names and put that decision on
the frontier. If the user's meaning conflicts with the glossary or code,
explain the conflict with evidence and ask which behavior is intended. Existing
implementation is evidence of current behavior, not authority over new intent.

Write confirmed terms promptly, linking the document and source question ID in
`brainstorm.md`. Keep unconfirmed wording in Provisional Conclusions. A
glossary defines business concepts; implementation mechanics belong in design
notes or an ADR, and acceptance behavior belongs in the XP plan/story files.

For a new glossary, use:

```markdown
# <Domain context>

<One sentence describing the context.>

## Language

**<Canonical term>**: <One or two sentences defining the domain concept.>
_Avoid_: <ambiguous alternatives, if any>
```

Use existing document structure where present. General programming vocabulary
does not need glossary entries just because it appears in the code.

## Record consequential decisions

Offer an ADR only for a **hard-to-reverse**, **surprising** decision resulting
from a real **trade-off**. All three must apply. Ask for the decision, not a
premature implementation commitment. Ordinary preferences, task sequencing and
tentative abstractions stay in the brainstorm until they merit more.

After the user confirms the decision and accepts documenting it, record its
context, chosen option, rejected alternatives where useful, and rationale.
Use the repository's ADR format and destination. If no convention exists,
create `docs/adr/` lazily; inspect existing numbers before choosing the next
`NNNN-description.md` filename.

For a new ADR, use:

```markdown
# <Decision title>

<Context, confirmed decision and why it won over the real alternatives.>

Source: <relative brainstorm link and decision ID>.
```

## Revisit decisions safely

When a prerequisite changes, flag affected glossary and ADR entries, reopen
the dependent decisions and invalidate earlier approval in the brainstorm.
Update confirmed language after the new answer; retain or supersede earlier
ADR rationale rather than silently rewriting history. Resolve material
document conflicts before requesting planning approval.

The planner reads these links as context and traces approved decisions into
XP stories. It keeps test files, test names, RED actions, pending observations,
minimum GREEN and both specialist refactoring gates in the existing task form.
