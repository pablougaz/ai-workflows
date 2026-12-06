---
name: xp-brainstorm-feature
description: Use this skill to clarify an XP feature before story planning, stress-test its requirements, or resume its saved discovery conversation. Explore decisions in batched rounds with recommendations, preserve real answers and domain documents, and require explicit approval before XP planning. Do not create stories or implement the feature.
license: MIT; adapted portions have their notice in references/upstream-license.txt
---

# XP Feature Discovery

Sharpen the feature through a decision-tree interview. Keep the existing XP
planning boundary: this skill discovers and documents requirements;
`../xp-plan-feature/SKILL.md` turns approved discovery into stories and tasks.

## Start or resume

1. Inspect the repository's planning convention, existing feature folder,
   relevant code, tests and domain documents. Resolve facts with read-only
   tools; ask the user for decisions rather than facts you can inspect.
2. Reload the feature's `brainstorm.md`, if present. Retain its actual Q&A,
   confirmed decisions, provisional conclusions, open questions and approval.
   Resume legacy one-question records by adding tree IDs and round state
   around their existing entries; preserve the original answers and approval
   evidence. Missing evidence stays missing.
3. For new work, create `brainstorm.md` in the smallest appropriate feature
   folder. When work size is ambiguous, read
   `../xp-plan-feature/references/work-shapes.md`. Follow the repository's
   priority/location convention; use `3-Backlog` if it has none.
4. Anchor the session on the intended outcome, current scope, exclusions,
   constraints, current decision revision and next frontier. On every later
   turn, reload that anchor and the actual answers before continuing.

## Work the decision tree in rounds

A **decision tree** maps each in-scope decision to its prerequisites and the
decisions it unlocks. The **frontier** contains every unresolved decision whose
prerequisites are settled. Keep IDs stable across rounds and record why a
dependent question is blocked.

On each conversational turn:

1. Record the user's actual answers against their question IDs. Separate
   confirmed decisions from your provisional conclusions. For partial answers,
   leave unanswered questions open; recommendations are not answers. A bare
   "yes" accepts a recommendation only when its target is unambiguous; an
   explicit "yes to all" accepts the recommendations in that round.
2. Recompute the tree. A changed answer or prerequisite must reopen dependent
   decisions that relied on it, invalidate earlier planning approval, increment
   the decision revision and identify affected glossary/ADR entries. Preserve
   the earlier answer as history, not as a second current truth.
3. Inspect any facts needed by the next questions. Record evidence paths and
   what remains unknown. If a fact is unavailable, keep it as an unsettled
   prerequisite and continue with independent ready decisions. Do not treat
   an empty frontier caused by blocked facts as completion.
4. Ask the whole ready frontier in one round: number each question with its
   stable ID, give concrete alternatives where useful, and recommend an answer
   with a short reason. Word each question so "yes" accepts that recommendation.
   Ask dependent questions in a later round after their prerequisites are
   settled; never guess an answer to make them ready.
5. Save the questions and current tree, then wait for the user's actual answers
   before advancing to another round. If only one question is ready, ask it.

Use this shape, repeating for every ready question:

```markdown
## Round 1

**Q1 - First useful outcome:** Should the first increment let a user retry
one failed payment manually, with automatic retries deferred?

**Recommended:** Yes - it gives us one observable behavior to test and ship.

---

**Q2 - Eligible payments:** Should retries apply only to temporary failures?

**Recommended:** Yes - permanent failures need a different user action.
```

In this example, retry scheduling is a later branch if automatic retries enter
scope. The first round does not ask the user to choose a retry interval while
the decision to automate remains open.

Stress-test relevant branches with concrete scenarios: first observable
behavior, actors, boundaries, failure/edge cases, exclusions and completion.
Separate business requirements from implementation options. Keep design
options provisional until needed; preserve XP's ability to evolve abstractions
through tests and REFACTOR tasks. Bound the tree by the agreed feature scope,
recording deferred branches explicitly rather than exploring unrelated work.

## Capture domain understanding as it settles

When terminology is ambiguous, conflicts with existing code/docs, or a lasting
trade-off needs recording, read `references/domain-docs.md` and apply it during
the interview. Resolve the discrepancy through evidence and user decisions.
Record confirmed language promptly and keep links in the brainstorm. Glossary
and ADR files support the XP plan; they do not replace its stories or tasks.

## Persist the conversation

Use this structure for a new brainstorm; extend older records without erasing
their history. Read `references/upstream.md` when inspecting this adaptation's
source, version pin or license.

```markdown
# Feature Brainstorm: <name>

**Session status:** In Progress - not approved for planning.
**Decision revision:** 1
**Approved revision:** None

## Outcome, Scope and Constraints

- Outcome: <observable value>
- In scope / excluded / deferred: <boundaries>
- Constraints: <confirmed constraints>

## Question and Answer Record

### Round 1

- Q1: <exact question and recommendation asked>
  - Answer: Pending
  - On reply: <actual answer, retained without invented additions>

## Decision Tree

| ID | Decision | Prerequisites | State | Answer / evidence / reason blocked |
|---|---|---|---|---|
| Q1 | <decision> | None | Ready | Awaiting answer |
| Q2 | <dependent decision> | Q1 | Blocked | Depends on Q1's answer |

States: Ready, Blocked, Settled, Reopened, Deferred, Not Applicable.

## Confirmed Decisions

- <question ID, confirmed answer, current revision>

## Provisional Conclusions

- <inference awaiting confirmation, supporting evidence>

## Open Questions

- Next frontier: <ready IDs>
- Blocked: <IDs and unsettled prerequisites>

## Domain Documents

- <glossary/ADR links, source decision IDs, proposed/confirmed status>

## Approval Record

- Pending; record the actual approval question and user answer here.
```

## Complete discovery and hand off

Discovery is ready for approval when every in-scope branch is settled or
explicitly deferred/not applicable, no material question or fact remains
blocked, and no provisional conclusion is being used as a requirement.
Summarize the current scope, decisions, exclusions and domain documents. Ask
whether the user explicitly approves this decision revision for XP planning.
Stop and wait for that answer; approval is its own checkpoint after the rounds.

Do not mark the brainstorm complete or approved without explicit approval.
On approval, record the actual answer, set `Approved revision` to the current
decision revision, and set session status to `Approved for planning`. Hand off
the persisted record and document links to `$xp-plan-feature`; that skill owns
the plan, stories and task breakdown. This approval permits planning only.

If the user corrects the summary or reopens scope, keep the session in progress
and compute the next frontier. If approved discovery is resumed unchanged,
retain its valid approval rather than interviewing the user again.


## Design questions and independent handoff

If a concrete interface, architecture or testability decision affects this
feature, read `../xp-plan-feature/references/design-timing.md` and explore only
that question. Capture approved outcomes and lasting constraints; leave
speculative abstractions provisional. This does not invoke broad architecture
scans or authorize refactoring code during discovery.

On handoff, retain the actual discovery/plan author identities. The orchestrator
must arrange `$xp-review-feature-plan` with a different agent/session,
preferably the implementer, after the plan is drafted and before implementation.
If no independent reviewer is available, record Awaiting independent review;
the discovery agent does not satisfy the gate by changing roles.
