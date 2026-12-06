# Grilling

Interview the user relentlessly until you reach a shared understanding. Map a
**design tree**: every decision branches into decisions that hang off it.

Work in **rounds**. The **frontier** is every unresolved decision whose
prerequisites are settled. Ask the whole frontier in one round, then wait for
the user's answers. Use Matt Pocock's format for every ready question:

```markdown
❓ **Q1** - **<question title>**: <question body; include choices where useful>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body>

➡️ <your recommended answer>
```

Word each question so "yes" accepts your recommended answer. Keep question
numbers unambiguous across rounds. Recompute the tree after each reply; a
question depending on another open answer belongs in a later round. Ask one
question when only one is ready. Recommendations never stand in for answers.

Finding facts is the agent's job; decisions belong to the user. Inspect what
you can, continuing independent questions while other facts remain unsettled.
Finish when every in-scope branch has been visited and nothing is silently
assumed; wait for the user's shared-understanding confirmation before acting.
