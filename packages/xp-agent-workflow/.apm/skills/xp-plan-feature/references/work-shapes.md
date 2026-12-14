# Work Shapes

Read when size or uncertainty makes the planning structure unclear. Work shape
sets document boundaries; `xp-plan-story` defines task types and their contract.

| Shape | Use when | Smallest useful structure |
|---|---|---|
| Epic | Multiple features or separate shippable release outcomes | Epic `plan.md` linking feature folders |
| Feature | Several independently shippable story increments | Feature `plan.md` and `story-##-name.md` files |
| Single-story feature | One useful increment with several tasks | Feature `plan.md` and one story |
| Refactor-only story | Structure changes; observable behavior stays the same | One story using existing preservation tests |
| Research spike | An unknown prevents responsible behavior planning | Bounded question, stopping condition and decision; use the existing work item |

Example: accepting an invite is one story; accepting, revoking and resending
may be separate stories. A dependency seam needed for acceptance is a task,
not an abstraction-only story. Multiple repositories alone do not require an
epic; separate deliverable features do. Add files only for useful boundaries.
