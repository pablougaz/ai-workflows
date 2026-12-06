# XP 0.5.0: decision-tree discovery with documents

## Intent and scope

Replace the one-question interview inside `xp-brainstorm-feature` with Matt
Pocock's `grill-with-docs` approach: explore a dependency tree in rounds,
ask every ready decision together, and capture settled domain language and
important trade-offs. Keep the XP planner responsible for shippable stories,
atomic tasks, and the complete TDD/refactoring lifecycle. Preserve all prior
release bundles and the active global 0.4.0 installation. The requested
deliverable is a new local 0.5.0 bundle, not a commit, publication, or global upgrade.

## Component diagram

```mermaid
flowchart LR
  Human[Human decisions]
  Brain[SKILL existing, modified: XP brainstorm]
  Docs[ASSET new: domain documentation guidance]
  Store[ASSET existing, extended: discovery record]
  Planner[SKILL existing, modified: XP planner]
  Contract[ASSET existing: atomic behavior task contract]
  Review[SKILL existing: XP plan review]
  Files[(TOOL: repository file inspection and persistence)]
  Human --> Brain
  Brain --> Docs
  Brain --> Files
  Files ==> Store
  Store --> Planner
  Planner --> Contract
  Planner --> Review
```

## Sequence

```mermaid
sequenceDiagram
  actor User
  participant Discovery as XP brainstorm
  participant Tools as Repository tools
  participant Planner as XP planner
  Discovery->>Tools: Reload state, inspect code and documented facts
  Tools-->>Discovery: Evidence and unsettled prerequisites
  loop Until all in-scope decisions are settled
    Discovery->>User: Numbered ready frontier with recommendations
    User->>Discovery: Full or partial answers, corrections
    Discovery->>Tools: Persist actual Q&A, dependency tree and confirmed docs
    Tools-->>Discovery: Saved state
  end
  Discovery->>User: Summarize scope and request explicit planning approval
  User->>Discovery: Approve or reopen decisions
  Discovery->>Tools: Persist approval tied to current decision state
  Planner->>Tools: Read approved record and referenced documents
  Tools-->>Planner: Approved requirements and source question IDs
  Planner->>Tools: Write XP plan and story tasks; leave execution evidence pending
```

Single conversation, one writer. No runtime or evaluation subagents are
required. Facts are inspected with available read-only tools; blocked facts
remain prerequisites while unrelated ready questions proceed.

## Composition and dependencies

```mermaid
flowchart LR
  Bundle[XP workflow bundle]
  Brain[XP brainstorm]
  Docs[Bundled domain documentation reference]
  Plan[XP planner and existing task contract]
  Source[Matt Pocock pinned source, attribution only]
  Bundle -->|LOCAL SIBLING| Brain
  Brain -->|INLINE asset| Docs
  Bundle -->|LOCAL SIBLING| Plan
  Brain -. adapted from, no runtime dependency .-> Source
```

| Module | Composition | Interface and boundary | Invocation |
|---|---|---|---|
| XP brainstorm | Local sibling; adapted interview inline | Feature intent + persisted answers -> next frontier or explicit approval checkpoint; no stories or implementation | BOTH |
| Domain docs | Inline asset, loaded when terms/trade-offs need recording | Confirmed terms/decisions -> existing glossary/ADR conventions; no speculative design freeze | Via brainstorm |
| XP planner | Local sibling | Approved discovery or explicit small request -> existing plan/story/task format, source links, pending execution evidence | BOTH |
| Other XP skills/rules | Existing local siblings, unchanged | Existing review and evidence gates | Unchanged |
| Evals and packaging checks | Maintainer only | Prompts/artifacts -> comparative receipts and integrity checks | Developer tools |

External modules required: none. This is an intentional, attributed adaptation
with XP-specific authority/persistence semantics, not a proxy to an installed
skill. Source: `mattpocock/skills` commit
`4ae2317ddb22b046e26455e4f9c9b3aaaf62212d`, `grill-with-docs`, `grilling`,
`domain-modeling` and its glossary/ADR formats. Ship the upstream MIT notice
with the adapted skill. Full Matt bundle installation is neither required nor
modified. Target: common-only, ordinary skill files and repository tools.

## Design choices and compliance

- Apply A2 PIPELINE: discovery -> approval -> XP plan -> existing review.
  Preserve its anti-pattern checks: STAGE COLLAPSE, INFINITE PLANNING, TASKS
  WITHOUT PLAN. A finite in-scope frontier ends discovery; new scope reopens it.
- R3 EXTRACT keeps conditional glossary/ADR guidance out of the interview loop;
  R4 INLINE removes the upstream tool-specific two-skill proxy.
- B4 PLAN MEMENTO persists Q&A and tree; B8 ATTENTION ANCHOR reloads scope,
  constraints, approval and next frontier at every turn. This follows the
  persistence matrix's combined row for multi-step work.
- B10 HUMAN CHECKPOINT requires actual approval of the current decisions;
  recommendations, silence, partial answers and earlier approval are distinct.
- Domain facts come from code and docs; decisions come from the user. A changed
  prerequisite invalidates dependent decisions and any earlier approval.
- Document rationale without committing to speculative abstractions; ADRs need
  a hard-to-reverse, surprising decision with real alternatives.
- Keep all six XP names. No duplicate experimental names or new generic
  discovery trigger competing with the installed Matt skills. The description
  explicitly targets XP feature discovery before story planning.
- Existing 0.4.0 bundle is the rollback artifact; new package source is 0.5.0.
  Future source-based APM updates opt into the edited checkout; nothing is
  deployed globally in this task.
- External artifacts (questions, brainstorm, glossary, ADRs, plans and this
  packet) use normal prose. Per-spawn declarations/briefs/receipts: not
  applicable; no spawns. Evaluation subprocesses receive only explicit fixtures.

## Cost projection

Stance: balanced; no cap specified. Runtime uses the caller's model and tools;
there is no hidden model routing, external service, or per-question spawn.
Brainstorm/planner need planner-class judgment; document formatting and
deterministic package checks do not need separate model calls.

| Scenario | Rounds | Total input estimate | Total output estimate |
|---|---|---|---|
| S: small known behavior | 1-2 + approval | 5-15K tokens | 1-3K tokens |
| M: known module, several choices | 3-5 + approval | 20-60K | 4-10K |
| L: cross-module feature | 6-10 + approval | 60-180K | 10-25K |

Stable skill prefix S (<5K tokens), per-round questions/output S-M; final XP
plan output M-L. Batched frontier reduces conversational turns relative to one
question per turn; it does not promise a measured token saving. Reuse evidence
and load domain docs only when needed. Predicted cost-shape rows: multi-step
plan against large corpus (B13 cache-aware prefix), verbose asset body (B14
prompt thrift). No cache hit ratio is promised.

At illustrative API rates of $1/M input and $5/M output, S is $0.01-0.03,
M $0.04-0.11, L $0.11-0.31, excluding reasoning and tool costs. These are
arithmetic scenarios, not current model prices or Korus subscription charges.
The Genesis Codex adapter's pricing footnote points to
https://openai.com/api/pricing/; actual cost depends on the caller's model,
cache, context and billing plan. No model is bound by the shipped skill.

## Evaluation and validation plan

1. RED contract: new source must batch the ready frontier, preserve real Q&A,
   resume partial answers and reopened branches, guard current approval, and
   point planning to the persisted decisions and docs.
2. Comparative content cases, with and without the new skill: initial
   independent/dependent choices; partial-answer resume with corrected
   prerequisite and document conflict; approved discovery -> atomic XP task.
3. Twenty description cases (10 positive, 10 near misses), 60/40 train/validation.
   Positive validation >=0.5 and near-miss validation <0.5; record raw outputs.
4. Preserve and run the 0.4.0 one-question contract against its frozen release.
   Run all existing XP contracts; update only the source-version expectation.
5. Run package lock, pack preview, audit, pack new bundle without force, install
   into a scratch project and verify bundled references and hashes. Compare all
   historical release files and active global XP files before/after.
6. Capture a real discovery walkthrough before claiming user acceptance.
   Synthetic content evaluations establish instruction behavior only.

## Handoff checklist

- [x] Inspect current XP and pinned upstream sources; record design first.
- [x] Draft adapted brainstorm and conditional domain-doc reference with license.
- [x] Wire approval/traceability into planner; preserve atomic task contract.
- [x] Update contracts, evaluations, usage and version documentation.
- [x] Run comparative evaluations and existing checks; record limitations.
- [x] Pack and scratch-install 0.5.0; verify old releases/global state unchanged.

Implementation and automated validation are complete. A live user interview
remains the acceptance pilot; it has not been represented as executed. See
`../dev/eval-results/xp-discovery-0.5.0-validation.md` for receipts and the
APM bundle-path switching recovery discovered during rollback validation.

## Human rationale

The user wants Matt's conversational experience while retaining XP as the
planning system. Keeping discovery and story planning separate avoids bringing
Matt's downstream ticket/spec format into XP. A bundled adaptation provides
reproducibility across fresh repositories and makes rollback a bundle-version
choice. The installed Matt skills remain available independently.
