# XP 0.6.0 validation and handoff

Implemented and globally installed XP 0.6.0. All prior release bundles,
including 0.5.0, are unchanged. This is an uncommitted working-tree change over
`4c9dba9`; no push, publication, co-agent creation, automatic review or consumer
repository edit was performed.

## Resulting behavior

- The orchestrator routes the exact plan/story inputs to an independent actual
  agent/session, preferably the implementer. Author self-review cannot record
  Ready. Missing assignment or input identity keeps the gate blocked.
- Plans reconcile every known in-scope behavior to concrete test/task evidence,
  including exact assertions and expected values. Actual RED observations stay
  pending until execution; expected failures are separate planning fields.
- A new xp-definition-of-done gate runs at story, feature and epic boundaries.
  It verifies the core plus project-specific completion policy, then calls the
  status updater and verifies persisted state. Failed or missing status writes
  cannot become Done. Project quality/mutation commands and cadence remain
  project-owned; no new analyzer or mutation tool was implemented here.
- Bounded design questions can precede planning or interrupt affected work.
  Structural preparation is an explicit green REFACTOR step; broad Matt
  architecture scans are optional, availability-checked and scope-authorized.
- Both original discussion diagrams are preserved in
  `docs/xp-workflow-0.5.0-discussion.md`. Updated diagrams and project-rule setup
  are in `docs/workflow-usage.md`.

## Tests and evaluations

- RED: `bash dev/tests/xp-lifecycle-gates.test.sh` failed on the original source
  with `readiness review must be independent`.
- GREEN: all 12 `dev/tests/*.test.sh` scripts pass; the runner syntax check and
  `git diff --check` pass. Existing atomic-task, per-task/final refactoring and
  frozen historical checks remain active.
- Model command: `CODEX_BIN=/Applications/ChatGPT.app/Contents/Resources/codex-cli/bin/codex node dev/scripts/run-xp-discovery-evals.mjs --suite lifecycle`.
  The CLI chose gpt-6.1-sol; no model override was requested by the runner.
- Initial trial: 27/29 with skill vs 23/29 baseline. Its failed receipt is
  preserved in `xp-lifecycle-0.6.0-initial.json`. The reviewer noted unavailable
  hashes but did not explicitly request them as a blocking finding. The source
  was strengthened accordingly. The design fixture was also expanded to
  explicitly ask how a future optional Matt invocation must be checked, so
  its availability/authority criterion exercised the applicable branch.
- Final trial: 29/29 with skill vs 24/29 baseline. Six content cases cover
  rejected self-review, vague/incomplete specifications, interrupted mutation,
  pending status writes, verified epic closeout and design timing.
- Twenty description cases use a 60/40 train/validation split. Held-out
  positives: 100%; near-miss triggers: 0%. This is description classification,
  not an observed dispatcher trace.
- The final receipt records input hashes for skill bodies, assets and fixtures;
  `xp-lifecycle-evaluation.test.sh` verifies those hashes against the current
  working tree so stale evidence cannot pass after a source change.
- Historical discovery replay now sources the preserved 0.5.0 bundle rather
  than silently evaluating 0.6.0 under a 0.5.0 receipt name.

The model trials are simulated no-tool turns with explicit body injection and
anonymous candidate scoring. They do not prove a live multi-agent handoff,
real tracker persistence, a real mutation campaign or application acceptance.
No such success is claimed. The baseline may receive global skill descriptions
but is forbidden to load their bodies.

## Package, project rule and rollback

- Source package: `apm lock`, pack preview and `apm audit --ci --no-policy`
  passed all nine checks. Seven skill entrypoints passed name, description,
  ASCII and line-budget checks.
- Packed only `xp-agent-workflow-0.6.0`; its 23 runtime files match source and
  its integrity hashes. Previous 0.5.0 and older bundles were not repacked.
- Declared-dependency consumer: `/tmp/xp-060-consumer-e12u9pn2`. Install and
  audit passed all nine checks, and deployed skills/references match source.
- APM compilation initially produced no output; forcing single-file mode alone
  produced an empty instruction section. This was not counted as successful
  project-rule activation. APM 0.23.1 leaves a packed plugin's instructions in
  a flat directory that its compiler does not consume automatically.
- Tested activation: copy the bundled lifecycle instruction into the scratch
  project's `.apm/instructions/`, then `apm compile --target codex
  --single-agents`. The resulting AGENTS.md contains the independent review,
  every-story/feature/epic DoD and status-update rules. One global-in-project
  applicability warning is expected because the rule has no narrowing glob.
- Rollback: switch the declared bundle to 0.5.0, run APM install twice to recover
  from the known path-switch cleanup issue, require a clean audit, and compare
  all six installed 0.5.0 skills byte for byte. The new DoD skill was absent as
  expected. Restore/remove the scratch-only 0.6.0 staged rule and recompile;
  verified that AGENTS.md no longer referred to the removed skill.
- Returned the same scratch project to 0.6.0, installed twice, restaged the
  lifecycle rule, compiled, audited and verified final hashes. APM warned about
  stale cached package directories during compilation, but the final audit
  passed and the expected instruction was inspected directly.
- The first packaging commands were accidentally invoked from the monorepo
  root with no manifest and failed. They were rerun from the actual source
  package. Those failed invocations are not reported as passing checks.

## Global state and preservation

- Before upgrade, all 232 prior release/global skill files matched the
  preservation snapshot.
- Backup: `/tmp/xp-060-preservation-20261107-152124`, including exact prior
  global APM state and installed 0.5.0 shared skills.
- Ran `apm install /Users/pabloper/dev/xp-agent-workflow/packages/xp-agent-workflow
  --global --target agent-skills`, then `apm lock --global --target agent-skills
  --no-policy` to refresh package metadata.
- Global XP lock metadata is 0.6.0. All seven shared skills and supporting files
  match source. All 400 recorded global deployment hashes match the lockfile.
  Existing unrelated skills, global manifest and every prior release bundle
  are unchanged. The lifecycle instruction is also in APM's global source cache.
- No project AGENTS.md outside scratch was modified. The reusable rule and
  policy template are ready for activation in each chosen consumer project;
  installing global skills alone does not enforce a project instruction.
- The pre-existing untracked `docs/definition-of-done-design.md` is untouched.

## Separate cleanup reviews

Test review first: reviewed the complete lifecycle contract/evidence scripts,
all six fixture scenarios, comparative runner and related existing test support
after the complete suite was green. No worthwhile mechanical test refactoring
found; explicit scenario variation and source-identity assertions remain visible.

Production review second: reviewed planner, reviewer, completion/status skills,
handoff/design assets and instruction binding against the design packet. No
worthwhile behavior-preserving structural refactoring found. Responsibilities
remain separate: authoring, independent readiness, evidence verification and
status persistence. No new speculative design entrypoint was added.

These were sequential self-review passes, not an independent automatic review.
They are not a claim that a consumer feature passed the new independent plan
review gate. No cleanup edits were required after the final green baseline.
