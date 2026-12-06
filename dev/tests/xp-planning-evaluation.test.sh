#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
RUNNER="$REPO_ROOT/dev/scripts/run-xp-planning-evals.mjs"
RESULTS="$REPO_ROOT/dev/eval-results/xp-planning-atomic-tasks.json"

fail() {
    echo "FAIL: $1" >&2
    exit 1
}

[[ -f "$RUNNER" ]] || fail "planning evaluation runner is missing"
node "$RUNNER" --help | grep -q 'with-skill.*without-skill' || fail "runner does not describe comparative evaluation"
[[ -f "$RESULTS" ]] || fail "persisted planning evaluation results are missing"

node - "$RESULTS" <<'NODE' || fail "persisted planning evaluations do not satisfy the gate"
const fs = require('fs');
const result = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));

if (result.kind !== 'xp-planning-comparative-evaluation') process.exit(1);
if (!result.executedAt || !result.command || !result.model) process.exit(1);
if (!Array.isArray(result.contentComparisons) || result.contentComparisons.length !== 2) process.exit(1);
if (!result.contentComparisons.every((item) =>
  item.withSkillExecuted === true &&
  item.withoutSkillExecuted === true &&
  item.withSkillAverage > item.withoutSkillAverage
)) process.exit(1);
if (!Array.isArray(result.triggerValidation) || result.triggerValidation.length !== 2) process.exit(1);
if (!result.triggerValidation.every((item) =>
  item.shouldTriggerRate >= 0.5 && item.nearMissTriggerRate < 0.5
)) process.exit(1);
NODE

echo "PASS: historical evaluation only: XP planning evaluations were executed and persisted"
