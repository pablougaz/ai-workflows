# Atomic Behavior Task Contract Design

## 1. Intent and scope

Restore an explicit planning invariant: one `BEHAVIOR CHANGE` task maps to one
named new test or one changed existing assertion by default. Preserve the full
subtype (`BEHAVIOR CHANGE - NEW TEST` or `BEHAVIOR CHANGE - CHANGE EXISTING`)
in the task table, heading, and test mapping. Permit multiple tests only as
numbered variants of one business behavior, with a complete subtype, file,
test name, Given/When/Then scope, and matching numbered RED observation for
each variant. Reject generic or ambiguous bundles without changing the existing
RED -> minimum GREEN -> test-refactoring proof -> production-refactoring proof
lifecycle. This design does not implement plans, change consumer repositories,
or publish a package.

Dispatch descriptions remain intent-first and unchanged: `xp-plan-feature`
plans approved XP work; `xp-review-feature-plan` reviews an existing XP plan.
Both are discovery- and forced-invocable (`BOTH`). Cost stance is `balanced`;
no cost cap was declared.

## 2. Component diagram

```mermaid
flowchart LR
    Planner[xp-plan-feature<br/>SKILL existing]
    Reviewer[xp-review-feature-plan<br/>SKILL existing]
    Contract[(atomic behavior task contract<br/>ASSET new)]
    PlanningRule[/Pensieve planning<br/>RULE existing/]
    DevelopmentRule[/XP development<br/>RULE existing/]
    Checks[(deterministic contracts and evals<br/>ASSET maintainer-only)]

    Planner --> Contract
    Reviewer --> Contract
    PlanningRule --> Contract
    DevelopmentRule --> Contract
    Checks -. validates .-> Planner
    Checks -. validates .-> Reviewer

    classDef new stroke-dasharray: 5 5;
    class Contract new;
```

## 3. Thread and execution sequence

The existing A2 PIPELINE remains the system shape. Planning and review are
ordered stages with a persisted plan artifact between them. No thread spawn,
fan-out, or shared-writer interlock is needed.

```mermaid
sequenceDiagram
    participant Human
    participant Planner as planning thread
    participant Store as persisted feature plan
    participant Reviewer as review thread
    participant Tool as deterministic validation tool

    Human->>Planner: approved brainstorm or explicit small request
    Planner->>Planner: classify behaviors and atomic task boundaries
    Planner->>Store: write subtype-complete tasks and numbered variants
    Store-->>Reviewer: complete plan and story files
    Reviewer->>Reviewer: reject ambiguous cardinality or mappings
    Reviewer->>Store: direct corrections or concise review
    Tool-->>Reviewer: contract, schema, and package validation results
```

Pattern decisions:

- R1 SPLIT does not fire: planning and plan review are already separate skills.
- R3 EXTRACT fires for the duplicated atomicity/variant grammar; one shared
  local runtime asset prevents planner/reviewer drift.
- A2 PIPELINE remains correct because review depends on the planner artifact.
- B4 PLAN MEMENTO is the persisted feature plan; B5 ACCEPTANCE OBSERVER is the
  review stage; S4 VALIDATION DECORATOR is the deterministic contract suite.
- Tradeoff matrix 4, `SEQUENTIAL THREADS + SHARED STATE`, selects a pipeline
  gate over fan-out. Matrix 8 selects R3 EXTRACT for sibling-owned duplicated
  contract text.

## 3.2 Cost check

| Module | Role class | Prefix | Output | Turns | Cost patterns |
|---|---|---:|---:|---:|---|
| `xp-plan-feature` | planner | S | M | low | B13 stable prefix; B14 thrift |
| `xp-review-feature-plan` | reviewer | S | S | low | B13 stable prefix; B14 thrift |
| Shared contract asset | none; loaded text | S | none | none | C1 lazy asset, S5 lazy proxy |
| Deterministic validation | CPU/tool | none | S | one gate | S7 terminal bridge, S4 gate |

No new model call, thread, tool catalogue, or reasoning-effort change is added.
The incremental runtime cost is the shared contract text (estimated 150-350
input tokens when loaded) and no additional output requirement. Representative
token ranges: S plan 1K-4K input / under 1K output; M feature 4K-12K / 1K-3K;
L multi-story review 12K-30K / 2K-5K. Dollar or request cost is consumer-harness
dependent because the package is common-only; the incremental call count is
zero. No cap applies. Cost-shape matrix 10 selects B14 for prompt bytes rather
than A12 or model routing because there is no fan-out or heterogeneous new stage.

## 3.5 Dependency graph and composition

```mermaid
flowchart LR
    Package[xp-agent-workflow module]
    Planner[xp-plan-feature]
    Reviewer[xp-review-feature-plan]
    Contract[atomic behavior task contract]
    Dev[maintainer checks and evals]

    Package -- LOCAL SIBLING --> Planner
    Package -- LOCAL SIBLING --> Reviewer
    Planner -- LOCAL SIBLING --> Contract
    Reviewer -- LOCAL SIBLING --> Contract
    Package -. maintainer-only, outside bundle .-> Dev
```

| Box | Composition | Audience | Rationale |
|---|---|---|---|
| Planner skill | Local sibling | External/runtime | Existing user-facing planning capability |
| Reviewer skill | Local sibling | External/runtime | Existing user-facing review capability |
| Atomic task contract | Local sibling asset | External/runtime | Reused by both skills; one source of truth |
| Instruction rules | Inline edits | External/runtime | Short always-loaded invariants at their existing scope |
| Tests, eval prompts, results | Maintainer-only | Internal | Validation inputs must not leak into the bundle |

External modules required: none. Declared target: `common-only`. No module-system
adapter or per-harness runtime adapter is needed.

## 4. Interface sketches

### `xp-plan-feature`

- Trigger: turn approved or explicit work into an XP plan.
- Input: feature intent, code evidence, planning state.
- Output: story tasks whose table, heading, and test mapping use the full
  behavior subtype; one exact test/assertion by default or numbered variants.
- Boundary: does not implement tasks or combine independent RED/GREEN cycles.
- Dependency: `references/behavior-task-contract.md`, loaded whenever drafting
  or revising a `BEHAVIOR CHANGE` task.

### `xp-review-feature-plan`

- Trigger: validate an XP feature plan against code and workflow rules.
- Input: plan, stories, relevant code/test evidence.
- Output: direct corrections or findings rejecting generic subtypes, missing
  exact names/actions, unnumbered bundles, or unrelated behavior variants.
- Boundary: does not implement the plan.
- Dependency: the planner's shared behavior-task contract, loaded whenever a
  reviewed plan contains a `BEHAVIOR CHANGE` task.

### Atomic behavior task contract

- Input: one proposed behavior task.
- Output: cardinality decision, canonical table/heading/test/RED template, and
  numbered-variant exception.
- Invariant: different behaviors, owners/boundaries, or independently
  achievable RED/GREEN cycles are separate tasks.

## 5. Compliance pass

- Single responsibility: planner creates plans; reviewer validates them; shared
  asset owns only atomic task grammar.
- Progressive disclosure: the detailed template loads only for behavior tasks.
- Reduced scope: no new skill, orchestrator, persona, or thread.
- Safety boundary: deterministic tests block ambiguous-plan regression.
- Explicit hierarchy: default one-test rule precedes the narrow variants exception.
- Agent Skills surface: existing names match directories; descriptions remain
  under 1024 characters; bodies remain under 500 lines and 5000 tokens.
- Compatibility: existing valid one-test tasks remain valid; existing lifecycle
  and refactor rules are unchanged. Plans using generic `BEHAVIOR CHANGE` or
  ambiguous bundles are intentionally rejected and require migration.
- Open findings: package version and release number require a maintainer decision
  after source validation; no external publication is authorized.

## 6. Implementation handoff

### Todo order

1. [x] Add RED deterministic checks for atomicity, full subtype propagation,
   numbered variants, numbered RED observations, and reviewer rejection rules.
2. [x] Add RED content evals for one-test, legitimate variants, and unrelated bundles.
3. [x] Add the shared behavior-task contract asset and update the planner.
4. [x] Reload this plan; update the reviewer to enforce the same contract.
5. [x] Update the two existing instruction rules and usage documentation only where
   needed to prevent a contradictory generic task contract.
6. [x] Run deterministic contracts and actual with-skill/without-skill planning evals.
7. [x] Run structural skill validation and package audit.
8. [ ] Stop for the version/release decision; do not publish without authorization.

### Evals plan

Content evals, each run with and without the matching skill:

1. One new behavior test: require full subtype in table, heading, and mapping;
   exact file/name/Given-When-Then; one observed RED result.
2. Same-behavior variants: allow one task only with numbered variant records and
   corresponding numbered RED observations.
3. Unrelated bundled tests: reviewer must split by behavior, owner/boundary, or
   independently achievable RED/GREEN cycle and reject generic task type.

Trigger evals retain the existing planner/reviewer train-validation split because
the dispatch boundary is unchanged. Add atomic-plan phrasing as positive planner
and review prompts plus near-miss implementation/refactoring prompts. Ship gate:
validation should-trigger rate >= 0.5 and near-miss rate < 0.5.

Executed results (`gpt-5.6-luna`): planner content improved from 0.125 without
the skill to 1.0 with the skill; reviewer content improved from 0.0 to 1.0.
Both skills classified 1.0 of validation positives and 0.0 of near misses as
triggers. The complete deterministic suite, all six structural skill checks,
the APM dry-run pack, and all nine APM audit checks passed. Package version and
release remain deliberately unresolved at the final authorization boundary.

### Spawn declarations

No child-thread spawns. Per-spawn declaration table, spawn briefs, receipt
schemas, and external artifact specs are not applicable.

### Acceptance anchor

- Default: exactly one named new test or changed existing assertion per behavior task.
- Exception: numbered variants of one business behavior, each fully specified
  and paired with the same-numbered RED observation.
- Split: different behavior, owner/boundary, or independently achievable cycle.
- Preserve: complete RED/GREEN and both refactoring review/proof gates.
- Do not publish externally without explicit authorization.
