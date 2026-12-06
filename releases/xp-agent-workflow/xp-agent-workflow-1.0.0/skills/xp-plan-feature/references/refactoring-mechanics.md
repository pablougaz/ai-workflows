# Design and Refactoring Mechanics

> for each desired change, make the change easy (warning: this may be hard), then make the easy change
> — [Kent Beck](https://twitter.com/kentbeck/status/250733358307500032)

Read before planning or performing refactoring, including structural preparation
and cleanup within a behavior task. The task contract owns the TDD/review order.

## When and why

Name the concrete friction: hidden dependencies, duplicated knowledge, an
implicit domain concept, mixed responsibilities, too many parameters or side
effects mixed with pure decisions. Inspect current code, tests and domain
decisions. Choose the smallest structural change that removes that friction.
Favor cohesive units, explicit values, immutability and stable interfaces where
current behavior justifies them; let real examples earn shared abstractions.

Preparation before or during a story becomes an explicit REFACTOR task.
An explicitly requested refactor-only story can stand alone. Ordinary cleanup
occurs at the task contract's post-GREEN and final story review stages.

## Keep every structural step green

Name the purpose, mechanical operation and exact existing preservation-test
command. Start from observed GREEN, make one small change, and rerun its proof
immediately. Fix or revert a failing step before advancing; never continue a
refactoring on a broken baseline. Keep test and production refactorings separate.
Preserve observable behavior and existing assertions; a behavior change uses
the contract's test-first RED/GREEN cycle. Fixture restructuring can be test-only.

Useful mechanics: Rename, Extract/Inline Function, Extract Class/Module,
Move Function, Introduce Parameter Object, Replace Primitive with Value Object,
Replace Conditional with Polymorphism, Encapsulate Collection, Split Phase,
Separate Query from Modifier, Introduce Adapter/Port, Move Side Effect to Boundary.

For a migration, add the new structure alongside the old, migrate callers
incrementally, and remove the old only after preservation tests pass.

## Use a design skill for an unresolved design decision

When an interface, dependency or testability decision needs exploration, use
Matt Pocock's `codebase-design` if available and within the authorized scope.
It is an optional design aid; these mechanics apply to every refactoring.
Settle product decisions through discovery; use bounded research for unknown
facts. Keep the chosen rationale in the existing work item. Material changes
to behavior or design constraints require renewed independent plan review.
Broader scans, alternate-design subagents and architecture rewrites need their
own scope and authority; an advisory does not authorize implementation.
