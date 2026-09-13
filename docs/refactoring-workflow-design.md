# XP Refactoring Workflow Design

## Intent and scope

Provide separate test-code and production-code refactoring reviews, then make
every newly green behavior pass through them in sequence. The test reviewer
improves the language used to specify behavior; the production reviewer
improves the design behind that behavior. Planning, execution, and status rules
own the sequence. No third combined coordinator remains.

The same release also makes feature brainstorming a persisted, one-question-
per-turn conversation that distinguishes actual answers from provisional
inference and requires explicit approval before planning.

This design does not refactor consumer repositories or change application
behavior. Cost stance: balanced; no cap was declared.

## Component diagram

```mermaid
flowchart TD
    Human["Human collaborator"]
    Brainstorm["xp-brainstorm-feature (modified SKILL)"]
    Memento["brainstorm.md (ASSET)"]
    Plan["xp-plan-feature (modified SKILL)"]
    PlanReview["xp-review-feature-plan (modified SKILL)"]
    TestReview["xp-review-test-refactoring (new SKILL)"]
    ProductionReview["xp-review-production-refactoring (new SKILL)"]
    Status["xp-update-feature-status (modified SKILL)"]
    Evals["deterministic checks and evals (maintainer ASSET)"]

    Human --> Brainstorm --> Memento --> Plan --> PlanReview
    PlanReview --> TestReview --> ProductionReview --> Status
    Evals -. validates .-> Brainstorm
    Evals -. validates .-> TestReview
    Evals -. validates .-> ProductionReview
    Evals -. validates .-> Status
```

## Execution sequence

The architecture is a sequential pipeline because each stage reads the green
state produced by the preceding stage. Parallel review would create findings
against different intermediate states.

```mermaid
sequenceDiagram
    actor Human
    participant Brainstorm as xp-brainstorm-feature
    participant Store as persisted brainstorm and plan
    participant Work as implementation thread
    participant TestReview as xp-review-test-refactoring
    participant Proof as repository test command
    participant ProductionReview as xp-review-production-refactoring
    participant Status as xp-update-feature-status

    Human->>Brainstorm: answer one question
    Brainstorm->>Store: record actual Q&A and provisional state
    Brainstorm->>Human: ask one next question or request approval
    Human->>Brainstorm: explicitly approve planning
    Work->>Proof: RED, then minimum GREEN
    Work->>TestReview: review complete owning test scope
    TestReview->>Proof: rerun owning spec after every mechanical test refactor
    TestReview->>Proof: run affected specs per finding and broader boundary gate
    Work->>ProductionReview: review bounded production scope
    ProductionReview->>Proof: prove green after each accepted production refactor
    Work->>Status: present both dispositions and proofs
    Status->>Store: advance status
```

Prevent stage collapse: test and production review remain separately named
even when one implementation thread invokes both.

## Dependency graph and composition

```mermaid
flowchart LR
    Package["xp-agent-workflow package"]
    Runtime["six runtime skills (LOCAL SIBLINGS)"]
    Shared["minimal preservation wording (INLINE)"]
    Dev["evals and checks (MAINTAINER ONLY)"]
    Tools["repository files, Git, test runner (COMMON SUBSTRATE)"]

    Package --> Runtime --> Shared
    Runtime --> Tools
    Package -. validates with .-> Dev
```

No external runtime module is required. The skills target the common Agent
Skills substrate and use repository-provided deterministic tools.

## Interfaces

| Module | Input | Output | Boundary | Invocation |
|---|---|---|---|---|
| `xp-review-test-refactoring` | Bounded green test scope | Test-only findings with mechanics, proof, and disposition | No production review or behavior change | BOTH |
| `xp-review-production-refactoring` | Bounded green production scope and exercising tests | Production-only findings with mechanics, proof, and disposition | No test-language review or behavior change | BOTH |
| `xp-brainstorm-feature` | Feature intent, persisted Q&A, latest answer | One next question or approval checkpoint plus updated memento | No invented answers or inferred approval | BOTH |
| Planning and plan review | Approved brainstorm or explicit small request | Ordered TDD and refactoring gates | No implementation | BOTH |
| Status update | Plan, dispositions, observed proofs | Evidence-gated status transition | No completion with missing evidence | FORCED and discoverable |

## Design decisions

- R1 split applies because test language and production design have different
  goals, vocabularies, callers, and change pressure.
- R4 retirement removes the old combined entrypoint after all callers name the
  two specialist stages directly.
- Shared scope, green-proof, and disposition wording stays inline because it is
  short and avoids a runtime dependency.
- Test-refactoring output follows work shape: small post-GREEN work stays inline
  for immediate execution; substantial, coordinated, deferred, or auditable
  work is persisted under its active feature and linked to the owning task.
  Without an existing feature/report destination, the caller must supply one or
  the reviewer returns inline; review never creates a planning tree.
- Deterministic commands establish Git state, green tests, package integrity,
  and release contents.
- Test length is only a review signal. Findings require concrete readability or
  cohesion evidence.

## Evaluation plan

- Content evaluations cover planning identifiers and mixed abstraction,
  construction-heavy tests, repeated nested setup, concise tests that need no
  refactor, production simple-design smells, and clean production code.
- Trigger evaluations distinguish test review, production review, planning,
  debugging, implementation, and general code review.
- Workflow checks require RED, minimum GREEN, test review and proof, production
  review and proof, both dispositions, and explicit brainstorm approval.
- Each mechanical test refactoring must start green and immediately rerun its
  complete owning specification. Finding completion runs all affected specs;
  commit and story boundaries run the broader behavior suite or final gate.
- Executed blind comparisons on `gpt-5.6-luna` scored test review `0.5714`
  with-skill versus `0.2857` without, and production review `0.6429` versus
  `0.2857`. Both validation trigger sets reached `1.0` should-trigger and `0.0`
  near-miss-trigger rates. Raw responses and judgments are persisted in
  `dev/eval-results/xp-refactoring-0.4.0.json`.
- A read-only pilot over Tradamatic's complete accepted-order-custody spec
  started from an observed six-test green baseline and found four actionable,
  non-size-based test refactorings. Evidence is persisted in
  `dev/eval-results/accepted-order-custody-pilot.md`; Tradamatic was unchanged.
- Release checks require deterministic contracts, valid skill entrypoints,
  package audit, dry-run packing, committed bundle verification, and a scratch
  install.

## Cost projection

| Workload | Expected input | Expected output | Shape |
|---|---:|---:|---|
| One named file | 1,000-4,000 tokens | under 700 tokens | One focused reviewer |
| One behavior cycle | 3,000-12,000 tokens | 400-1,500 tokens | Two sequential focused reviewers |
| Broad story scope | 8,000-30,000 tokens | 800-3,000 tokens | Bounded sequential pipeline |

Focused skill bodies keep the stable prefix small and avoid loading an unused
review lens. No child threads are designed, so spawn declarations, briefs, and
receipt schemas are not applicable. Human-facing plans and findings use normal
prose; maintainer checks remain machine-oriented.

## Implementation status

- [x] Add test-refactoring contracts and skill.
- [x] Add production-refactoring contracts and skill.
- [x] Migrate workflow callers and retire the combined reviewer.
- [x] Require interactive brainstorm provenance and approval.
- [x] Execute comparative model evaluations and trigger validation.
- [x] Pilot test review read-only on accepted-order custody.
- [x] Validate the 0.4.0 release bundle and scratch installation.
