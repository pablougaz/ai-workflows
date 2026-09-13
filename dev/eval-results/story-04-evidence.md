# Story 04 Review Evidence

Scope: Feature 042 Story 04, `xp-brainstorm-feature`, its deterministic contract,
and the brainstorm content evaluations in `dev/evals/base-skills.json`.

Gate: `bash dev/tests/xp-brainstorm-feature.test.sh` passed on 2026-09-13.

| Task | Implemented behavior | Test evidence | Readiness |
|---|---|---|---|
| 01 - Require one-question-at-a-time interaction | Each turn reloads current state, selects one highest-value unresolved decision, asks exactly one adaptive question, then stops for the answer. | The shell contract requires exactly one question and an explicit wait; the first brainstorm content case requires one adaptive question without synthesizing completion. | Review-ready |
| 02 - Preserve actual answers and provisional decisions | `brainstorm.md` stores exact Q&A, Confirmed Decisions, Provisional Conclusions, and Open Questions; resume uses that persisted state without inventing or promoting answers. | The shell contract checks Q&A provenance, all three state sections, and resume behavior; both content cases distinguish actual answers from provisional inference. | Review-ready |
| 03 - Require explicit approval before planning | The final turn asks one completion question, waits, and hands off to `xp-plan-feature` only after explicit approval; the planning skill rejects unapproved brainstorms. | The shell contract checks both the non-inference rule and the planning-side approval gate; both content cases forbid premature approval or handoff. | Review-ready |

This evidence does not change the Feature 042 plan or Tradamatic. Story status
remains under Martin's approval gate.
