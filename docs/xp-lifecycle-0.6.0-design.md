# XP 0.6.0 lifecycle gates

## Intent and scope

Make precise story specifications pass an independent readiness review before
implementation, and make story/feature/epic completion pass one evidence gate
that owns the final status update. Preserve XP 0.5.0 and both discussion
diagrams. Ship project instruction wiring and a policy template; project-owned
quality/mutation commands remain external configuration, not new tooling.
Implement and validate a new 0.6.0 bundle, then update the existing global APM
installation, retaining 0.5.0 for rollback. No commits, pushes, consumer-repo
edits, co-agent creation, production actions or automatic reviews are included.

## Component diagram

```mermaid
flowchart LR
  Discover[SKILL: XP discovery, modified]
  Plan[SKILL: XP planning, modified]
  Spec[ASSET: precise behavior contract, modified]
  Handoff[ASSET: independent review packet, new]
  Review[SKILL: XP plan review, modified]
  Test[SKILL: test review, existing]
  Prod[SKILL: production review, existing]
  Done[SKILL: Definition of Done, new]
  Status[SKILL: XP status update, modified]
  Rule[RULE: project lifecycle invocation, new]
  Policy[ASSET: project commands and cadence, new template]
  Tools[(TOOL: repository commands and files)]
  Discover --> Plan --> Spec
  Plan --> Handoff --> Review
  Review --> Tools
  Tools ==> Review
  Rule --> Done
  Done --> Test --> Prod
  Done --> Policy
  Done --> Tools
  Tools ==> Done
  Done --> Status
```

## Roles and sequence

```mermaid
sequenceDiagram
  actor User
  participant Author as Discovery / planning author
  participant Coordinator as Orchestrator
  participant Implementer as Independent reviewer / implementer
  participant Tools as Repository tools
  User->>Author: Approve discovery decisions
  Author->>Tools: Persist plan, behavior inventory and review packet
  Author->>Coordinator: Ready for independent review, not implementation
  Coordinator->>Implementer: Assign review of exact plan/story inputs
  Implementer->>Tools: Read current plan, tests and code
  Tools-->>Implementer: Facts and current input identity
  Implementer->>Coordinator: Ready or Needs changes with evidence
  Coordinator->>Author: Return findings when not Ready
  Coordinator->>Implementer: Authorize implementation after Ready
  loop Every behavior task
    Implementer->>Tools: RED, minimum GREEN, test cleanup/proof, production cleanup/proof
  end
  Implementer->>Tools: Final story-scope reviews and green suite
  Implementer->>Tools: Definition of Done: core checks and project extension
  Tools-->>Implementer: Current complete evidence or concrete failure
  Implementer->>Tools: If passed, XP status update, then verify written status
  Implementer->>User: Done with receipt, or incomplete
  Note over Implementer: Repeat Definition of Done for feature and epic boundaries
```

The reviewer must be a different actual agent/session from discovery and plan
authors; changing a role name does not create independence. Prefer the assigned
implementer. If none is available, persist Awaiting independent review and ask
the orchestrator/user to assign one. Never silently substitute self-review.
Handoff instructions grant no permission to create agents, send messages,
publish tickets, or launch automatic review outside existing authorization.

## Composition and interfaces

```mermaid
flowchart LR
  Bundle[XP bundle] -->|LOCAL SIBLING| Planner[Planner and reviewer]
  Bundle -->|LOCAL SIBLING| Completion[Definition of Done and status]
  Planner -->|INLINE assets| Contract[Behavior inventory and handoff templates]
  Completion -->|INLINE asset| Template[Project completion policy template]
  Rule[Project instruction rule] -->|LOCAL SIBLING| Completion
  Optional[Optional design pass] -. advice only .-> Planner
```

| Module | Input -> output | Boundary / invocation |
|---|---|---|
| Planner | Approved discovery -> inventory, precise tasks, independent review packet | No implementation; BOTH |
| Plan reviewer | Exact inputs + distinct identity -> durable Ready/Needs changes receipt | Mandatory before first implementation and after material plan changes; BOTH |
| Definition of Done | Bounded story/feature/epic + project policy -> evidence receipt then status update if passed | No invented checks, thresholds or success; BOTH |
| Status updater | Task evidence or passed completion receipt -> verified status change | Boundary completion requires DoD; does not call DoD recursively |
| Project rule | Completion intent -> mandatory DoD invocation | Compiled into AGENTS.md or added as documented snippet |
| Policy template | Repo-specific commands/cadence -> loadable project extension | No default mutation tool or numeric threshold |

External runtime modules required: none. Optional existing Matt Pocock design
skills are recommendations only: inspect availability before invoking; no
runtime dependency or automatic codebase scan. Common-only target; use ordinary
file/tool capabilities and existing authorized collaboration mechanisms.

## Decisions and design timing

- A2 PIPELINE with B4 PLAN MEMENTO, B8 ATTENTION ANCHOR and B10 approval gates.
  Reject STAGE COLLAPSE, INFINITE PLANNING and TASKS WITHOUT PLAN.
- R3 EXTRACT gives review and project-policy templates a conditional home.
  R2/R4 avoid a second plan reviewer or speculative new design entrypoint.
- Add an in-scope behavior inventory with exact mapped tests and concrete
  assertions. Open behavior decisions block readiness; expected RED and actual
  observed RED are different fields. Brevity yields to specification precision.
- A plan change invalidates affected readiness evidence. Record current file
  hashes/revision and IDs, not only the branch name or an informal approval.
- Design questions can be explored before planning or when an upcoming task
  exposes a real seam/testability problem. Persist decisions and re-review
  affected scope; keep behavior changes and green REFACTOR steps separate.
- DoD verifies existing final review evidence when still current; it runs
  missing/stale reviews rather than invoking reviewers twice mechanically.
- Project wrappers add checks to the core gate. They do not replace or bypass
  it. Required unavailable/failed/incomplete/stale evidence blocks completion.
- Closure order: verify behavior and reviews -> due project checks -> passed
  completion evidence -> status updater -> verify actual status -> final Done.
  A failed status write means completion remains incomplete.
- Parent gates inspect completed child receipts and current parent scope;
  they do not claim every child test was freshly rerun or repeat all mutation
  campaigns unless project policy makes them due at that boundary.
- Package instruction installation stages files; installing skills alone does
  not magically edit consumer AGENTS.md. Verify the documented APM compile
  path in scratch and expose that boundary clearly to users.

## Cost and audience

Balanced stance, no cap. Author uses the current planner-capable session;
independent review uses the existing assigned implementer's capable session.
No hidden model routing or new agent creation. Per-spawn declarations: none in
this implementation; runtime assignment depends on the project's existing team.
Handoff and receipts are human-readable, normal prose, with bounded tables.

Skill prefix S-M; typical extra outputs are 300-1,000 tokens per review/receipt.
S story: 5-15K input/1-3K output; M feature: 20-60K/4-10K; L epic:
60-180K/10-25K, excluding implementation and test runtime. At illustrative
$1/M input and $5/M output these are $0.01-0.03, $0.04-0.11 and $0.11-0.31;
these are arithmetic examples, not current model or Korus prices. Genesis
Codex adapter pricing footnote: https://openai.com/api/pricing/.
Cost-shape rows: stable long-running prefix (B13), bounded receipts (B14),
repository commands via S7. Reuse current evidence, not stale evidence; do not
rerun large campaigns just because the boundary name changes.

## Evaluation and handoff

1. RED structural contracts for independent review, completeness/assertions,
   failure-gated DoD/status order, project rule and preserved diagrams.
2. Comparative model trials: self-review rejected, vague plan rejected without
   fabricated RED, story blocked on missing mutation, epic success with current
   evidence and actual status update delegated, optional design timing.
3. Description cases: 20 positives/near misses, 60/40 train/validation for the
   completion gate. Classification is a proxy, not an actual dispatcher test.
4. Run existing contracts and new comparative receipts; preserve 0.5.0 eval
   inputs by sourcing its archived bundle for historical replays.
5. Audit source, pack only 0.6.0, scratch install/compile/audit; verify core rule
   appears in AGENTS.md. Exercise rollback to 0.5.0 with the known two-install
   path-switch recovery, return to 0.6.0, compare runtime hashes.
6. Back up global APM state, install 0.6.0 via existing dependency and verify
   lockfile/deployed hashes plus unchanged unrelated skills and old bundles.
7. Model simulations are not an actual multi-agent feature acceptance run;
   report that remaining limitation rather than fabricating a team handoff.

## Execution checklist

- [x] Inspect current workflow, previous completion draft and design skill options.
- [x] Preserve previous diagrams and draft 0.6.0 runtime contracts.
- [x] Implement tests and current behavioral/description evaluation fixtures.
- [x] Validate package, project rule compilation, rollback and global upgrade.
- [x] Record separate test/production cleanup review dispositions and handoff.

Validation receipts and explicit limitations are recorded in
`../dev/eval-results/xp-lifecycle-0.6.0-validation.md`. The independent review
and completion flows have simulated content coverage; a live project-team
acceptance run is not claimed. Project-specific AGENTS.md activation remains
a separate consuming-project setup step, documented and tested in scratch.

## Human rationale

The implementer is well placed to challenge a plan's missing decisions before
committing to execute it. The orchestrator owns routing while the reviewer owns
the verdict. Completion needs a separate reusable entrypoint because forgotten
status updates and project checks occur after implementation, not while the
plan is authored. The old Trada-specific draft remains intact as prior evidence;
the reusable core reads project cadence without embedding Trada's tools.

## Archived usage diagrams

The [previous discussion pictures](xp-workflow-0.5.0-discussion.md) are
preserved. These diagrams describe the implemented 0.6.0 skill contracts;
the harness follows instructions rather than enforcing a server-side state machine.

```mermaid
flowchart TD
    B["Discovery author: xp-brainstorm-feature<br/>Question rounds, facts and decisions"]
    A{"User approves current scope"}
    P["Plan author: xp-plan-feature<br/>Behavior inventory, precise stories/tasks"]
    H["Orchestrator hands off exact plan inputs<br/>Record author and reviewer identities"]
    R["Different agent, preferably implementer<br/>xp-review-feature-plan"]
    G{"Independent Ready receipt?<br/>Current hashes, no unresolved behavior"}
    I["Implement within existing authorization<br/>One discrete task at a time"]
    F["Final story REFACTOR<br/>Test review + proof, production review + proof<br/>Complete story suite"]
    D["xp-definition-of-done<br/>Core evidence + project extension"]
    C{"Verification passed?"}
    U["xp-update-feature-status<br/>Verify actual persisted state"]
    Done["Story Done<br/>Repeat DoD at feature and epic completion"]
    B --> A
    A -->|Revise| B
    A -->|Approved| P
    P --> H --> R --> G
    G -->|Needs changes| P
    G -->|No distinct agent| Wait["Awaiting independent review<br/>No self-review fallback"]
    G -->|Ready| I --> F --> D --> C
    C -->|Missing, stale or failed evidence| Stop["Incomplete verification<br/>Keep boundary uncompleted"]
    C -->|Passed| U
    U -->|Write and read-back succeed| Done
    U -->|Failure| Stop
```

Martin orchestrating and Kent reviewing/implementing is a possible project
assignment. The reusable bundle does not hard-code their names. A new role
label in the same agent/session does not establish independent review.
Material plan changes invalidate the affected Ready receipt. Handoff follows
existing collaboration authority; it does not create agents or send messages
without authorization.

```mermaid
flowchart TD
    T["One specified behavior<br/>Exact test/file/command and assertions"]
    R["RED: observe actual expected failure"]
    G["Minimum GREEN"]
    TR["xp-review-test-refactoring<br/>Complete owning specification"]
    TF["Apply accepted test refactorings<br/>Green proof after each step"]
    PR["xp-review-production-refactoring"]
    PF["Apply accepted production refactorings<br/>Green proof after each step"]
    U["Record both dispositions<br/>xp-update-feature-status for task progress"]
    N{"More tasks?"}
    T --> R --> G --> TR --> TF --> PR --> PF --> U --> N
    N -->|Yes| T
    N -->|No| S["Final story REFACTOR, then Definition of Done"]
```

Pure REFACTOR tasks use existing preservation tests green before and after
mechanical changes. A review with no worthwhile findings records that outcome.
The final story reviews may be reused by DoD when their scope/input evidence
is still current; no duplicate reviewer run is required merely to enter DoD.

```mermaid
flowchart LR
    Story["Each story<br/>Child task evidence + final reviews"] --> Gate["Core Definition of Done"]
    Feature["Each feature<br/>Child story receipts + parent acceptance"] --> Gate
    Epic["Each epic<br/>Child feature receipts + parent acceptance"] --> Gate
    Policy["Project policy / wrapper<br/>Due tests, deterministic quality, mutation"] --> Gate
    Gate --> Pass{"All required evidence current and complete?"}
    Pass -->|No| Incomplete["Incomplete verification"]
    Pass -->|Yes| Status["XP status update + actual read-back"]
    Status --> Done["Done only after verified status"]
```

