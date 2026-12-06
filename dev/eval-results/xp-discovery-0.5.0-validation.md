# XP discovery 0.5.0 validation

The new local bundle integrates Matt Pocock's decision-tree interview and
domain documentation into XP discovery. XP story/task planning remains the
downstream format. Nothing was committed, pushed, published or installed
globally during this change.

## Automated evidence

- Base Git revision: `4c9dba9`, with the intended uncommitted changes.
- RED: `bash dev/tests/xp-grilled-discovery.test.sh` initially failed with
  `independent ready decisions are not batched` against the old source.
- GREEN: all 10 scripts in `dev/tests/*.test.sh` pass. The prior one-question
  test now checks the unchanged 0.4.0 release; the new source has a separate
  round/dependency/approval contract. Existing atomic-task and refactoring
  contracts continue checking the source package.
- `node --check dev/scripts/run-xp-discovery-evals.mjs` passes.
- `git diff --check` passes.
- Package directory: `apm lock`, `apm pack --dry-run --verbose`, and
  `apm audit --ci --no-policy` pass; all nine source audit checks are green.
- New release: `apm pack -o ../../releases/xp-agent-workflow`; the same new
  0.5.0 bundle was repacked with `--force` after correcting attribution paths.
  No older release was repacked.
- Clean consumer: `/tmp/xp-050-clean-install-7fit2lhd`, declaring the local
  versioned bundle as its single XP dependency. `apm install --target
  agent-skills` and all nine `apm audit --ci --no-policy` checks pass.
- All runtime source files match the new bundle byte for byte; the six
  installed skills and their supporting files match source. Upstream license
  and provenance are included. Skill entrypoints pass ASCII, name/directory,
  description length and line-budget checks.
- Preservation snapshot `/tmp/xp-050-preservation.json`: all 210 pre-existing
  release/global skill files remain unchanged. Global XP is still 0.4.0.
- The pre-existing untracked `docs/definition-of-done-design.md` was left alone.

## Comparative model evaluations

Command: `CODEX_BIN=/Applications/ChatGPT.app/Contents/Resources/codex-cli/bin/codex
node dev/scripts/run-xp-discovery-evals.mjs`.

The CLI selected `gpt-6.1-sol`; the runner did not override the model. Four
fresh, read-only, no-tool trials covered baseline content, skill-loaded content,
blind rubric scoring and description classification. Full proposed artifacts,
rubrics, scores and model receipts are in `xp-discovery-0.5.0.json`.

| Check | Result |
|---|---|
| Initial independent questions / dependent scheduling | All 4 criteria met |
| Partial answers / changed prerequisite / stale approval / glossary conflict | All 5 criteria met |
| Approved discovery -> XP plan, atomic task and final refactoring task | All 6 criteria met |
| With-skill vs without-skill | 15/15 vs 8/15 |
| Description cases | 20 total, 60/40 train/validation |
| Held-out positive / near-miss trigger rates | 100% / 0% |

These are simulated workflow turns with skill bodies supplied explicitly,
not a real user interview or a tool-enabled persistence test. Description
classification is a proxy, not a captured harness dispatch. The baseline
could receive global skill descriptions but was forbidden to read/invoke
their bodies. A live feature interview and user acceptance remain pending.

## Separate cleanup reviews

Test review first: inspected the complete discovery contracts, content fixtures,
evaluation runner and receipt assertions after green. No worthwhile mechanical
refactoring found; explicit scenario differences and assertions stay visible.

Production review second: inspected both modified runtime skills and the
conditional domain-doc asset against the preserved planner contract. No
worthwhile behavior-preserving structural refactoring found; discovery,
conditional domain documentation and XP planning have distinct responsibilities.
These were separate self-review passes, not an independent automatic review.
No cleanup changes were required after green.

## APM failures and rollback recovery

The initial direct local-bundle scratch install deployed the files, but its
audit reported orphaned files because the manifest did not declare that
dependency. Adding a declaration after that direct install caused conflicting
ownership/cleanup state. This failed scratch trial is not counted as green.
The clean declared-dependency consumer above passed without bypassing checks.

Switching that consumer from the 0.5.0 bundle path to 0.4.0 exposed another
APM 0.23.1 issue: cleanup for the previous dependency path removed shared files
already deployed by the new path. The first rollback audit failed. A second
`apm install --target agent-skills` restored them and all nine checks passed.
The same two-install recovery was verified switching back to 0.5.0; its final
audit passed. The README documents the required audit and recovery.

No global paths were used for these experiments. The current installed 0.4.0
copy therefore remains immediately available, without requiring rollback.
