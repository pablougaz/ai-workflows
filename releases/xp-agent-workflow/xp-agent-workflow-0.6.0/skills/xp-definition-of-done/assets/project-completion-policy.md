# Project completion policy template

Copy into the project's established policy location and fill it from actual
repository tooling and agreed cadence. This template is not an executable
policy until its placeholders are resolved.

## Invocation and ownership

- Orchestrator: <role/identity that routes plans and receives findings>
- Review assignment: <independent implementer/reviewer, distinct from authors>
- Tracking: <Pensieve paths, or existing tracker/status adapter>
- Core gate: xp-definition-of-done at every story, feature and epic completion.
- Project extension: <additional acceptance/check requirements, supplied before core finalization>

## Required checks

| Check | Exact command / procedure | Boundary due | Report and freshness evidence | Threshold / applicability |
|---|---|---|---|---|
| Owning tests | <command> | <task / story / feature / epic> | <inputs, output, exit code> | <project requirement> |
| Broader suite / integration | <command> | <due boundaries> | <scope and current result> | <project requirement> |
| Deterministic quality | <typecheck/lint/coverage/analysis command> | <due boundaries> | <report, version and source identity> | <project requirement> |
| Mutation tests | <command, changed/full target campaign> | <due boundaries> | <complete target inventory, reports and input identity> | <project requirement or explicit non-applicability decision> |
| Other project acceptance | <procedure> | <due boundaries> | <receipt> | <project requirement> |

Missing or unfinished required evidence blocks completion. Record explicit
project decisions for checks not applicable or not due; a blank row is not a
waiver. No universal CRAP threshold, mutation tool or full-campaign cadence is
imposed by the reusable XP gate.

## Status finalization

The core gate incorporates this extension, verifies all due evidence, invokes
xp-update-feature-status, verifies the actual tracker/files, then returns Done.
A wrapper must not mark Completed before the core gate finishes or run required
checks only after it has finalized status.
