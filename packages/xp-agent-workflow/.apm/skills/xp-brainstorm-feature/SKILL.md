---
name: xp-brainstorm-feature
description: Use this skill when clarifying vague feature work interactively before planning. Ask exactly one adaptive question per turn, persist actual answers and provisional conclusions, resume from saved state, and require explicit approval before planning. Do not synthesize an approved brainstorm without the conversation.
argument-hint: '<feature-name>'
---

# Feature Brainstorm Session

Clarify **$ARGUMENTS:Feature name** through a real conversation and persist its
provenance in `brainstorm.md`. The artifact is a plan memento, not a substitute
for asking the user.

## Start or resume

1. Find the repository's planning folder and the feature's `brainstorm.md`.
2. If the file exists, reload the brainstorm and resume from its persisted Q&A,
   confirmed decisions, provisional conclusions, and open questions. Do not
   restart the interview or repeat answered questions.
3. If it does not exist, create a provisional brainstorm in the smallest
   appropriate feature folder. Classify the work shape first; read
   `../xp-plan-feature/references/work-shapes.md` when the size is ambiguous.

Use this durable structure:

```markdown
# Feature Brainstorm: <name>

**Session status:** In Progress - not approved for planning.

## Question and Answer Record

1. **Question:** <the exact question asked>
   **Answer:** <the user's actual answer>

## Confirmed Decisions

- <only what the user confirmed>

## Provisional Conclusions

- <clearly labeled inference still awaiting confirmation>

## Open Questions

- <the next unresolved decision>
```

Do not invent, reconstruct, or improve a user's answer. Record the real
question and actual answer closely enough that a later reader can distinguish
what the user said from what the agent inferred.

## One conversational turn

On each turn:

1. Read the latest actual answer and persisted state.
2. Update the Question and Answer Record.
3. Move only explicitly confirmed facts into Confirmed Decisions.
4. Keep deductions under Provisional Conclusions until the user confirms them.
5. Choose the single highest-value unresolved decision.
6. Ask exactly one adaptive question, then stop and wait for the user's answer.

Prefer a simple yes/no question when it will resolve the decision. Otherwise
offer two or three concrete alternatives or ask one focused open question.
Never batch questions, append a second optional question, or answer on the
user's behalf.

Explore only what the feature needs: work shape, first observable behavior,
completion and edge cases, and design or test pressure that changes the plan.
Separate business behavior from implementation approach when both matter.

## Complete the brainstorm

When no material open question remains, ask exactly one final question: whether
the user explicitly approves the brainstorm as complete and ready for planning.
Stop and wait for that answer.

Do not mark or treat the brainstorm as complete or approved without explicit
approval. If approved, record the answer, change the session status to
`Approved for planning`, and hand off to `$xp-plan-feature`. If not approved,
record the response and continue with one next question on a later turn.
