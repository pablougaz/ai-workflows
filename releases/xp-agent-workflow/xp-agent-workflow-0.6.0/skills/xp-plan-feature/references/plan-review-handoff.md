# Independent plan review handoff

The orchestrator owns assignment; a different actual agent/session from all
discovery and plan authors owns the review, preferably the implementer.
Martin coordinating and Kent reviewing/implementing is an example, not a
hard-coded project dependency. An author switching role names is still the
same agent. Where only one agent exists, persist Awaiting independent review.

Save the packet in the feature's existing planning folder as
`plan-review.md`; use the project's equivalent location if it has one.

```markdown
# Independent Plan Review

- Scope: <feature and story/task range>
- Discovery authors: <actual agent/session identities>
- Plan authors: <actual agent/session identities>
- Orchestrator: <identity or user coordinating assignment>
- Assigned reviewer / implementer: <distinct actual identity, or Unassigned>
- Inputs: <plan/story/discovery/contract paths and current hashes; repo revision>
- Behavior inventory: <link>
- Domain/design decisions: <links>
- Open decisions and known gaps: <explicit list, or None with evidence>
- Relevant code/specification and runnable test commands: <paths and commands>
- Existing authorization and limits: <review-only; implementation already authorized or not>
- Verdict: Awaiting independent review / Needs changes / Ready

## Findings and disposition

| Finding | Behavior/task | Required clarification | Status / author response |
|---|---|---|---|
| <ID> | <scope> | <concrete issue> | <open or resolved with evidence> |

## Review receipt

- Actual reviewer identity: <identity, distinct from authors>
- Reviewed inputs: <paths and hashes, not just a branch name>
- Verdict and reasons: <Ready or Needs changes>
- Remaining limits: <explicit scope limits>
```

The author prepares the packet but leaves the review receipt pending. The
reviewer reads current files and relevant code/tests; expected RED failures
can be reviewed before execution, while actual observations remain pending.
The orchestrator routes findings back to the author and returns revised input
hashes to the reviewer. No review is complete until the distinct reviewer
actually provides a verdict. Material edits invalidate the affected receipt;
mechanical spelling/link fixes are recorded without pretending they change
product behavior. The review is not authorization to implement unapproved work.
