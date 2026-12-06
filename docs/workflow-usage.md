# XP Workflow Usage — 1.0.1

Start with `xp-brainstorm-feature`: grilling rounds plus domain modeling using
project-defined glossary/ADR locations. After approval, `xp-plan-feature` creates
succinct stories with a visible commit-after-checks bullet in every task, using
the [task contract](../packages/xp-agent-workflow/.apm/skills/xp-plan-feature/references/behavior-task-contract.md).

## Completion ownership in 1.0.1

```mermaid
%%{init: {"theme": "base", "themeVariables": {"fontFamily": "Nunito, sans-serif", "primaryColor": "#ffffff", "primaryTextColor": "#2b2f36", "primaryBorderColor": "#c9ced8", "lineColor": "#1c73e8"}}}%%
flowchart TD
    P["XP plan feature<br/>Orchestrator / planner<br/>Writes owned closing checkpoints"]
    R["XP review feature plan<br/>Independent reviewer, preferably implementer<br/>Checks tasks and closing checkpoints"]
    I["Story implementation<br/>Implementer<br/>TDD, task reviews and progress updates"]
    F["Final REFACTOR task<br/>Implementer<br/>Test review, production review, story suite GREEN"]
    C["Feature / epic checkpoint<br/>Orchestrator<br/>After required children and parent acceptance"]
    D["XP definition of done<br/>Story: implementer; parent: orchestrator<br/>Consumes outcomes; satisfies due project checks"]
    U["Ensure actual status<br/>Story: implementer; parent: orchestrator<br/>Verify; call xp-update-feature-status if needed"]
    Done["Done<br/>Story: implementer; parent: orchestrator<br/>Reports only after persisted status is verified"]
    P --> R
    R -->|Ready| I
    I --> F
    F -->|Story closing checkpoint| D
    C --> D
    D -->|Verification passed| U
    U --> Done
```

The planner writes owned closing checkpoints; independent plan review checks
them. The implementer closes stories after the final REFACTOR task; the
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
$xp-review-feature-plan
$xp-review-test-refactoring
$xp-review-production-refactoring
$xp-definition-of-done
$xp-update-feature-status
```

The [refactoring mechanics](../packages/xp-agent-workflow/.apm/skills/xp-plan-feature/references/refactoring-mechanics.md)
apply throughout. Separate specialist review agents remain undecided.

## Project instruction and completion policy setup

Pin global and local APM dependencies to the same versioned bundle; a global
install does not upgrade a project's dependency. See [installation and rollback](../README.md#preview-xp-101-and-keep-a-rollback).
The XP plan contains its own checkpoints. AGENTS.md can reinforce the workflow
and supplies project commands, check cadence, thresholds and tracker locations.

Use the [optional policy template](../packages/xp-agent-workflow/.apm/skills/xp-definition-of-done/assets/project-completion-policy.md)
in existing project guidance. Mutation campaigns and CRAP limits are project
requirements when configured; the reusable skill invents no command or number.

For a new project using APM 0.23.1 packed plugins, stage the lifecycle rule
before compiling (replace the example bundle path):

```bash
mkdir -p .apm/instructions
cp /absolute/path/to/xp-agent-workflow-1.0.1/instructions/xp-completion.instructions.md .apm/instructions/
apm compile --target codex --single-agents
```

Inspect the generated rule; a compiler run with zero instructions is insufficient.
For an existing AGENTS.md, merge the routing rule instead of regenerating it.
Preserve prior project rules alongside the previous bundle for rollback.

## Previous versions

Historical pictures: [0.5 discussion](xp-workflow-0.5.0-discussion.md) and
[0.6 usage diagrams](xp-lifecycle-0.6.0-design.md#archived-usage-diagrams).
Previous [release bundles](../releases/xp-agent-workflow/) remain available.
