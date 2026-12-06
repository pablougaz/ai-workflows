# Design when there is a concrete question

Use a bounded design pass when a known interface, dependency or test seam
makes the next observable behavior difficult to specify or test. Inspect the
current code, tests, glossary and relevant ADRs first. Record the problem,
alternatives, chosen trade-off and a preservation test in the active feature.

Before planning: settle consequential product/interface decisions through
discovery. Leave implementation detail free to emerge through TDD. If facts
are unknown, use a research spike rather than inventing an architecture.

During a story: pause the affected task when new evidence invalidates its
specified behavior or design constraints. Update discovery/plan records and
obtain independent review of material changes. For structural preparation that
preserves the specified behavior, add a named REFACTOR step with existing tests
green before and after. Keep it separate from the behavior change.

After minimum GREEN: the existing test-review then production-review sequence
is where ordinary design cleanup happens. Review the whole story again in its
final REFACTOR task. No mandatory speculative design skill is introduced.

If the user asks for broader architecture exploration, the separately installed
Matt Pocock `codebase-design` and `improve-codebase-architecture` skills may be
useful. Probe available skills/files before offering to invoke them; they are
optional companions, not runtime dependencies of XP. Broad scans, alternate
interface subagents and architecture rewrites require their own authorized
scope. An advisory alone does not authorize implementation or replace the
independent plan review.
