# ai-workflows

Personal monorepo of independently installable APM workflow packages.

## Packages

### `base-workflows` 0.2.0

General cross-harness skills:

- `remind-me`
- `start-worktree`
- `clean-worktree`

Source: [`packages/base-workflows`](packages/base-workflows)

### `xp-agent-workflow` 1.1.0

Reusable XP planning and delivery skills:

- `xp-brainstorm-feature`: compose Matt Pocock's actual grilling/domain-modeling skills.
- `xp-plan-feature`: assess design and order useful stories.
- `xp-plan-story`: task-first stories with the complete task contract in the skill.
- `xp-review-feature-plan`: independent readiness review, preferably by the implementer.
- `xp-review-test-refactoring`, then `xp-review-production-refactoring`: distinct review stages.
- `xp-definition-of-done`: project checks and verified status finalization.
- `xp-update-feature-status`: evidence-backed task and parent status.

The 1.1.0 source package splits feature/story planning and uses Matt's installed
skills instead of copied discovery references. Every story task ends with an
explicit Commit bullet; independent plan review checks it, and task completion
checks the actual commit. Precise tests, RED/GREEN, both specialist reviews and
owned DoD checkpoints remain. Current outcomes live with their tasks; Git holds
chronology. Shared glossary/ADR destinations come from project instructions;
discovery asks when unspecified. Previous packed releases remain available.

The XP manifest declares four required [Matt Pocock skills](https://github.com/mattpocock/skills/tree/4ae2317ddb22b046e26455e4f9c9b3aaaf62212d)
at one pinned commit: `grill-with-docs`, `grilling`, `domain-modeling` and
`codebase-design`. APM resolves them with XP; consumers need only the XP entry.
Discovery/design load the actual installed skills, reading SKILL.md when the
harness lacks an invocation tool. Missing dependencies block that stage;
the skills themselves do not install dependencies or substitute copied adaptations.

Source: [`packages/xp-agent-workflow`](packages/xp-agent-workflow).
[Usage and preserved workflow diagrams](docs/workflow-usage.md).
Keep project commands, architecture and completion policy in project guidance.

## What Is Pensieve?

`pensieve/` is the workspace memory folder for agent-assisted development. The name comes from the Harry Potter memory storage/retrieval device: it is where the agent and human keep feature plans, brainstorm notes, story breakdowns, work status, and durable progress context between sessions.

Many repos might call this folder `plans/`, `docs/`, or `work/`. This workflow uses `pensieve/` because it is descriptive for agent memory and unlikely to collide with an existing project directory.

## Versioned Releases

XP through 1.0.1 and the base package have packed bundles under [`releases/`](releases/).
They remain available for rollback, with their original manifests and skills.

XP 1.1.0 uses the native source package at `packages/xp-agent-workflow`, pinned by
the tag `xp-agent-workflow-v1.1.0`. Its manifest, lockfile and `.apm/`
content at that revision form the release. APM resolves the four upstream skill
folders individually. This avoids APM 0.23.1's packed-plugin collection of
unrelated upstream files and metadata collisions; no 1.1.0 packed plugin is needed.

## Install Both Into a Project

Publish the 1.1.0 tag before consumers use this source-package dependency.

Declare both packages in the consuming project's `apm.yml`:

```yaml
name: your-project
version: 0.1.0
dependencies:
  apm:
    - pablougaz/ai-workflows/releases/base-workflows/base-workflows-0.2.0
    - pablougaz/ai-workflows/packages/xp-agent-workflow#xp-agent-workflow-v1.1.0
```

Then run:

```bash
apm install --target agent-skills
```

Skills deploy to `.agents/skills/`, including XP's four pinned upstream skills.
For a new project, compile native package instructions and inspect the result:

```bash
apm compile --target codex --single-agents
```

For existing AGENTS.md files, merge the [project routing rules](docs/workflow-usage.md#project-instruction-and-completion-policy-setup)
instead of replacing project guidance. Existing installations with a full Matt
package also need ownership/collision verification in the upgrade pilot.

The packaged skills are namespaced with an `xp-` prefix so they can run alongside older hand-copied prompts:

```text
/xp-brainstorm-feature
/xp-plan-feature
/xp-plan-story
/xp-review-feature-plan
/xp-review-test-refactoring
/xp-review-production-refactoring
/xp-update-feature-status
/xp-definition-of-done
```

The base skills are intentionally not XP-prefixed:

```text
/remind-me
/start-worktree
/clean-worktree
```

## Install Base Skills Globally

Install only the base package at user scope:

```bash
apm install \
  pablougaz/ai-workflows/releases/base-workflows/base-workflows-0.2.0 \
  --global \
  --target agent-skills
```

This makes the skills available from `~/.agents/skills/` to harnesses that
support the shared Agent Skills convention. Use APM to update the installation
rather than copying files between Claude, Codex, Cursor, or other harness
directories.

See [docs/workflow-usage.md](docs/workflow-usage.md) for the XP workflow
diagram and pilot guidance.

## Preview XP 1.1.0 and Keep a Rollback

Previous bundles, including 0.4.0, 0.5.0 and 1.0.1, remain unchanged under
`releases/xp-agent-workflow/`. Pin the source package to its release tag for
deployment; a local source path follows local edits. Creating a release does
not update installed skills.

After installation is authorized, use an empty scratch project with this
`apm.yml`, replacing the example path with your checkout:

```yaml
name: xp-discovery-preview
version: 0.1.0
targets:
  - agent-skills
dependencies:
  apm:
    - /absolute/path/to/ai-workflows/packages/xp-agent-workflow
includes: auto
```

Then run `apm install` and `apm audit --ci --no-policy` there. In Korus, use
`$xp-brainstorm-feature` in a conversation for that project, followed by
`$xp-plan-feature` once you approve the brainstorm. Verify exact grilling rounds,
shared domain-document locations, story layout, both review stages and commits
without reminders. Confirm only four required upstream skills are added in a
clean project, including domain/design format files. The local-source clean
installation, upgrade with full Matt, and rollback to 1.0.1 passed audit with
all 158 non-XP files preserved in the upgrade fixture. Rollback needed a second
`apm install` after stale-package cleanup removed shared upstream files.
Verify the published-tag installation separately; a behavioral agent pilot
has not been run. Preserve unrelated skills and require a clean audit.

If you activate a new project lifecycle rule, also restore the pre-upgrade
`AGENTS.md` and staged instruction when rolling back. Preserve those files
before activation; downgrading skill files alone does not revert project rules.

Keep one XP dependency entry in each consumer manifest. Replace its old entry
when switching between a packed release and the tagged source package.

## Release a New Package Version

For XP 1.1.0, keep the release in the source package:

1. Set the source version, declare pinned dependencies and regenerate `apm.lock.yaml`
   with `apm lock` (resolves/cache only; no skill deployment).
2. Run `bash dev/tests/xp-atomic-behavior-tasks.test.sh` and
   `bash dev/tests/xp-refactoring-workflow.test.sh` from the repository root.
   Preview resolution with `apm install --dry-run --target agent-skills` in the package.
3. Review the diff; after installation approval, complete the isolated pilots above.
4. After commit/publication approval, commit the source/lock/docs, tag that commit
   `xp-agent-workflow-v1.1.0` and push. Consumers then select the tagged source path.

For packed base-workflows releases, bump the source version, regenerate its lock,
run `apm pack --dry-run --verbose`, then pack with
`apm pack --force -o ../../releases/base-workflows`. Include `apm.yml` in the
generated directory, pilot installation/audit, then commit and tag after approval.
