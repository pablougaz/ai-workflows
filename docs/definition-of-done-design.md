# XP definition of done design

## Intent and boundary

Before claiming an XP work item complete, verify its acceptance evidence,
required tests and refactoring dispositions, run fresh project-configured
CRAP analysis, inspect the result, and only then update status and hand off.
This includes documentation, planning and tooling work when the consuming
workspace requires a baseline after every work item. It does not implement
fixes, choose score thresholds, publish, commit, or authorize delegation.
Invocation: BOTH explicit and completion-time discovery; forced by Trada's
workspace rule. Target: common-only. Cost stance: balanced; no numeric cap.

## Component diagram

```mermaid
flowchart TD
  R[/RULE: Trada completion/]:::new --> D[SKILL: XP definition of done]:::new
  D --> T[SKILL: test refactoring review]
  D --> P[SKILL: production refactoring review]
  D --> S[SKILL: update feature status]
  D --> C[(TOOL: project CRAP command)]:::new
  C ==> E[(ASSET: report and provenance)]:::new
  D --> E
  classDef new stroke-dasharray: 5 5;
```

## Sequence and ownership

```mermaid
sequenceDiagram
  participant User
  participant Agent
  participant Tools
  User->>Agent: Finish an authorized work item
  Agent->>Tools: Read scope, rules, diff and acceptance evidence
  Tools-->>Agent: Current inputs and review dispositions
  Agent->>Tools: Run required tests and fresh CRAP command
  Tools-->>Agent: Exit status, report and input hashes
  Agent->>Tools: Read report and verify unchanged inputs
  Tools-->>Agent: Current evidence or explicit failure
  Note over Agent: Single writer; no spawned agents or automatic review
  Agent->>User: Done with evidence, or incomplete with the missing condition
```

## Composition and interfaces

```mermaid
flowchart LR
  Rule[/Trada rule/] -- LOCAL SIBLING --> Installed[Installed XP skill]
  Skill[XP completion skill] -- LOCAL SIBLING --> Reviews[XP specialist reviews]
  Skill -- LOCAL SIBLING --> Status[XP status updater]
  Skill -- INLINE --> Procedure[Completion evidence procedure]
  Skill --> Bridge[(Project configured CLI)]
  Bridge ==> Evidence[(Reports)]
```

| Module | Composition | Interface |
|---|---|---|
| xp-definition-of-done | New skill in existing XP source package | Input: bounded work item, diff, repo instructions and evidence; output: completion verdict with command, report and limitations |
| XP review and status skills | Existing local siblings | Reuse current evidence and status mechanics; do not duplicate their procedures |
| Trada completion rule | New section in existing workspace rule | Force skill before completion; supply local CLI paths and full fallback scope |
| CRAP command | Project-owned executable tool, not an agentic package | Fresh coverage, pinned analyzer, validated mappings and stable-input provenance; nonzero on unavailable evidence |
| Evaluation cases | Maintainer-only inline fixtures under dev | Content and trigger cases, outside the distributable skill |

No new external agentic modules or manifest dependencies. Use existing package
source layout and install the new skill locally for this worktree; immutable
release bundles stay untouched. The analyzer is pinned development tooling,
not a skill dependency or production application dependency.

## Design checks

- R1/R3: project-specific commands belong in Trada, not the reusable skill.
- R2/R4: completion gating is separate from status bookkeeping and specialist
  reviews; it has callers beyond either review and covers non-code work.
- A9 supervised execution; S7 deterministic tool bridge and S4 verification.
  Avoid PLAN-AND-PRAY, VERIFY-WITH-LLM-ONLY, UNCHECKPOINTED IRRECOVERABLE,
  HARNESS-LLM CONFLATION and TOOLLESS PRECONDITION.
- B4 plan memento and B8 attention anchor: reload the work item and diff at
  completion; evidence belongs in a durable receipt before status changes.
- B13 stable skill text, B14 concise receipt, B15 terminal/file tool surface.
- One sequential completion decision; no independent panel or delegation.
- Skill name and description follow https://agentskills.io/specification and
  https://agentskills.io/skill-creation/optimizing-descriptions (checked October
  28, 2026). Body target under 120 lines; no harness-specific execution syntax.

## Cost projection

Reviewer capability in the existing session; no new model binding, API call,
or billable child session. Stable prefix S, output S, 1-3 reasoning turns plus
local commands. Estimated incremental input/output tokens: S documentation
1-3k/150-300; M known module 3-8k/200-500; L repository 8-20k/300-800. Dollar
cost depends on the existing session's billing; no independent dollar quote
is supportable. CLI runtime dominates and will be measured on the real run.
No cap was requested. Source: Genesis token-economics/model-catalog; cost
pattern choices B13/B14/B15. No pricing-based model selection is introduced.

## Evaluation plan and handoff

Three content cases: passing tests with absent CRAP; docs-only work with a
mandatory baseline; current high score with green checks and advisory policy.
Compare general completion judgment with the loaded skill, explicitly record
manual in-session evaluation rather than claiming independent model testing.
Twenty trigger cases (10 positive/10 near misses), 60/40 train/validation.
Exercise the actual skill against this Story01 at final handoff.

Per-spawn declarations, briefs and receipt schemas: none (no delegation).
External artifacts: normal prose; source and JSON reports remain structured.
Human rationale: a current test pass is insufficient when the user requires
fresh quality evidence every time. A reusable skill owns that completion
decision; each project supplies the correct tool and boundary.

## Implementation checklist

- [ ] Extend Story01 and record current authorization overriding old sequencing.
- [ ] Implement and test pinned CRAP planning, fresh analysis and reports.
- [ ] Draft the skill from this packet and wire the Trada rule.
- [ ] Validate structure, trigger/content cases and actual completion run.
- [ ] Record both specialist reviews, current baseline and completion evidence.
