# XP Workflow Usage — 1.1.0

The [source manifest](../packages/xp-agent-workflow/apm.yml) declares four Matt
skills at a pinned commit; APM resolves them with XP, and skills check availability.
`xp-brainstorm-feature` loads Matt's actual grilling/domain-modeling skills and
records the Q&A in `brainstorm.md`. Project guidance locates shared glossary/ADRs;
ask when unspecified. After approval, `xp-plan-feature` assesses design using
Matt's `codebase-design`, orders stories and loads
[xp-plan-story](../packages/xp-agent-workflow/.apm/skills/xp-plan-story/SKILL.md).
Its task contract requires a final Commit bullet in every task; review checks
the bullet and execution/status check the actual scoped commit.

## Workflow and completion ownership

```mermaid
%%{init: {"theme": "base", "themeVariables": {"fontFamily": "Nunito, sans-serif", "primaryColor": "#ffffff", "primaryTextColor": "#2b2f36", "primaryBorderColor": "#c9ced8", "lineColor": "#1c73e8"}}}%%
flowchart TD
    B["XP brainstorm feature<br/>Discovery agent + user<br/>Grill with docs; Q&A and approval"]
    P["XP plan feature<br/>Orchestrator / planner<br/>Assess design; order stories; parent checkpoint"]
    S["XP plan story<br/>Planner<br/>Task contract; Commit bullets; story checkpoint"]
    R["XP review feature plan<br/>Independent reviewer, preferably implementer<br/>Checks tasks and closing checkpoints"]
    I["Story implementation<br/>Implementer<br/>TDD, both reviews, scoped commit after each task"]
    F["Final REFACTOR task<br/>Implementer<br/>Test review, production review, story suite GREEN"]
    C["Feature / epic checkpoint<br/>Orchestrator<br/>After required children and parent acceptance"]
    D["XP definition of done<br/>Story: implementer; parent: orchestrator<br/>Consumes outcomes; satisfies due project checks"]
    U["Ensure actual status<br/>Story: implementer; parent: orchestrator<br/>Verify; call xp-update-feature-status if needed"]
    Done["Done<br/>Story: implementer; parent: orchestrator<br/>Reports only after persisted status is verified"]
    B -->|Approved| P
    P --> S
    S --> R
    R -->|Ready| I
    I --> F
    F -->|Story closing checkpoint| D
    C --> D
    D -->|Verification passed| U
    U --> Done
```

Feature/story planners write their owned closing checkpoints; independent plan
review checks them and every task's Commit bullet. The implementer closes stories
after the final REFACTOR task; the
orchestrator closes features/epics after required children and acceptance work.
These checkpoints are instructions in existing plans, not additional stories.

DoD consumes completed-work outcomes without re-auditing task TDD history.
It satisfies due project checks, reuses valid current results, and ensures
actual status. Missing work returns to its owner. Status finalization consumes
passed verification and never calls DoD back. Keep results with the work item;
separate evidence files/logs require an explicit request or project policy.

## Commands

In Korus use `$`; other harnesses may use `/`:

```text
$xp-brainstorm-feature
$xp-plan-feature
$xp-plan-story
$xp-review-feature-plan
$xp-review-test-refactoring
$xp-review-production-refactoring
$xp-definition-of-done
$xp-update-feature-status
```

The [refactoring mechanics](../packages/xp-agent-workflow/.apm/skills/xp-plan-feature/references/refactoring-mechanics.md)
apply throughout. Separate specialist review agents remain undecided.

## Project instruction and completion policy setup

Pin global and local APM dependencies to the same source-package release tag;
a global install does not upgrade project dependencies. See [installation and rollback](../README.md#preview-xp-110-and-keep-a-rollback).
The XP plan contains its own checkpoints. AGENTS.md can reinforce the workflow
and supplies project commands, check cadence, thresholds and tracker locations.

Use the [optional policy template](../packages/xp-agent-workflow/.apm/skills/xp-definition-of-done/assets/project-completion-policy.md)
in existing project guidance. Mutation campaigns and CRAP limits are project
requirements when configured; the reusable skill invents no command or number.

After an authorized native source-package installation, compile instructions
for a new project and inspect the result:

```bash
apm compile --target codex --single-agents
```

Inspect the generated rule; a compiler run with zero instructions is insufficient.
For an existing AGENTS.md, merge planning/development/completion routing from
the package's `.apm/instructions/` instead of regenerating project guidance.
Preserve prior project rules for rollback; packed 1.0.1 retains its older setup.

## Previous versions

Historical pictures: [0.5 discussion](xp-workflow-0.5.0-discussion.md) and
[0.6 usage diagrams](xp-lifecycle-0.6.0-design.md#archived-usage-diagrams).
Previous [release bundles](../releases/xp-agent-workflow/) remain available.
