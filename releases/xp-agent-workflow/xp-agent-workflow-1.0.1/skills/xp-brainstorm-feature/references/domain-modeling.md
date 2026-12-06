# Domain Modeling

Actively sharpen the domain model during grilling. Reading vocabulary alone
is insufficient: challenge meanings, probe scenarios and capture resolved terms.

## Locate documents first

Use the glossary and ADR locations resolved by the calling skill from project
instructions. Follow `GLOSSARY-MAP.md` if present to select the bounded context;
ask only when that context is unclear. Reuse established formats and locations.
When no convention exists, default to root `GLOSSARY.md` and `docs/adr/`.
Create each document lazily, only when there is something confirmed to write.

## During each round

- Challenge a term that conflicts with the glossary; quote the conflicting
  meanings and ask which is intended.
- Sharpen vague or overloaded language by proposing precise canonical terms.
- Invent concrete edge cases to test domain relationships and boundaries.
- Cross-check claims against code. Surface contradictions for a decision;
  current implementation does not override the user's intended behavior.
- Update the canonical glossary as soon as a term is resolved. Keep domain
  concepts separate from implementation, scratch notes and acceptance specs.

For a new glossary, use a context title, a one-sentence description and
`## Language`. Each entry is `**Term**: <one or two sentences defining it>`
with `_Avoid_: <ambiguous alternatives>` where useful. Include project-specific
concepts; group related terms when helpful. General programming terms add no value.

## Offer ADRs sparingly

Offer an ADR only when **all three** apply: the decision is **hard to reverse**,
**surprising without context**, and the result of a real **trade-off**. After
confirmation, capture it immediately at the established destination. Default:
`docs/adr/NNNN-slug.md`, numbered after inspecting existing entries, with a title
and one to three sentences explaining context, decision and rationale.
Alternatives, consequences or status are optional when they add useful context.
When a decision changes, update the glossary or supersede its ADR explicitly.
