# Preserved 0.5.0 workflow discussion diagrams

These are the pictures discussed before 0.6.0. Solid boxes existed in 0.5.0;
the dashed Definition of Done box and mandatory placement of independent plan
review were proposals. See `xp-lifecycle-0.6.0-design.md` for the historical 0.6.0 flow and
`workflow-usage.md` for current usage.

```mermaid
flowchart TD
    B["Discover requirements<br/>xp-brainstorm-feature<br/>Question rounds + decision tree"]
    A{"You approve<br/>the requirements"}
    P["Create feature plan<br/>xp-plan-feature<br/>Stories + discrete behavior tasks"]
    R["Review plan AND stories<br/>xp-review-feature-plan<br/>Recommended mandatory gate"]
    I["Implement each task<br/>See behavior cycle below"]
    S["Final story REFACTOR task<br/>1. Test review + green proofs<br/>2. Production review + green proofs<br/>3. Complete story test suite"]
    D["PROPOSED: Definition of Done<br/>xp-definition-of-done<br/>Verify completeness and evidence"]
    U["Record story completion<br/>xp-update-feature-status"]
    B --> A
    A -->|Questions remain| B
    A -->|Approved| P
    P --> R
    R -->|Missing or vague behaviors| P
    R -->|Ready to implement| I
    I --> S
    S -->|Current completion checks pass| U
    S -.-> D
    D -.->|Proposed completion gate passes| U
    style D fill:#fff3cd,stroke:#b7791f,stroke-width:2px,stroke-dasharray:6 4
```

```mermaid
flowchart TD
    T["One specified behavior<br/>Named test + concrete assertions"]
    R["RED<br/>Write or change the test<br/>Observe the expected failure"]
    G["Minimum GREEN<br/>Smallest implementation that passes"]
    TR["xp-review-test-refactoring<br/>Review the complete owning specification"]
    TF["Apply accepted test refactorings<br/>Prove green after each step"]
    PR["xp-review-production-refactoring<br/>Review production design"]
    PF["Apply accepted production refactorings<br/>Prove green after each step"]
    U["Record both review outcomes<br/>xp-update-feature-status"]
    N{"More implementation tasks?"}
    T --> R --> G --> TR --> TF --> PR --> PF --> U --> N
    N -->|Yes| T
    N -->|No| S["Run the final story REFACTOR task<br/>Repeat both reviews over the whole story"]
```

Pure REFACTOR tasks preserve behavior with existing tests green before and
after each step. These historical diagrams do not replace versioned runtime
skills or the newer lifecycle rules.
