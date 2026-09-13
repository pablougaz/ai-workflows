#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SKILL="$REPO_ROOT/packages/xp-agent-workflow/.apm/skills/xp-review-production-refactoring/SKILL.md"
METADATA="$REPO_ROOT/packages/xp-agent-workflow/.apm/skills/xp-review-production-refactoring/agents/openai.yaml"
EVALS="$REPO_ROOT/dev/evals/xp-production-refactoring-review.json"

fail() {
    echo "FAIL: $1" >&2
    exit 1
}

[[ -f "$SKILL" ]] || fail "xp-review-production-refactoring skill is missing"
[[ -f "$METADATA" ]] || fail "xp-review-production-refactoring UI metadata is missing"
[[ -f "$EVALS" ]] || fail "production-refactoring evaluations are missing"

grep -q '^name: xp-review-production-refactoring$' "$SKILL" || fail "skill name does not match its directory"
grep -Eqi 'explicit.*scope.*takes precedence|explicit.*scope.*wins' "$SKILL" || fail "explicit production scope is not authoritative"
grep -Eqi 'story.*plan.*Git history|Git history.*story.*plan' "$SKILL" || fail "story scope is not grounded in plan and history"
grep -Eqi 'staged.*unstaged|unstaged.*staged' "$SKILL" || fail "working changes are not a fallback scope"
grep -Eqi 'complete.*suite|full.*suite' "$SKILL" || fail "complete relevant suite is not required"
grep -Eqi 'targeted test.*not.*gate|targeted tests.*not.*gate' "$SKILL" || fail "a targeted test can substitute for green proof"
grep -Eqi 'simple design|cohesion' "$SKILL" || fail "simple design and cohesion are not reviewed"
grep -Eqi 'dependencies|hidden dependency' "$SKILL" || fail "dependencies are not reviewed"
grep -Eqi 'duplication|duplicated knowledge' "$SKILL" || fail "duplication is not reviewed"
grep -Eqi 'conditionals|conditional' "$SKILL" || fail "conditionals are not reviewed"
grep -Eqi 'mutation' "$SKILL" || fail "mutation is not reviewed"
grep -Eqi 'comments.*design failure|comments.*design defect' "$SKILL" || fail "comments are not treated as a design failure"
grep -Eqi 'exceptional' "$SKILL" || fail "comment exceptions are not bounded"
grep -Eqi 'mechanical refactor' "$SKILL" || fail "findings do not name a mechanical refactoring"
grep -Eqi 'stable (finding )?ID|finding ID' "$SKILL" || fail "findings lack stable IDs"
grep -Eqi 'preservation proof' "$SKILL" || fail "findings lack preservation proof"
grep -Eqi 'Status.*Disposition|Disposition.*Status' "$SKILL" || fail "findings cannot be dispositioned"
grep -Eqi 'no worthwhile refactoring' "$SKILL" || fail "clean production code cannot receive a no-findings result"
grep -Eqi 'do not review test|test readability.*out of scope' "$SKILL" || fail "production reviewer overlaps test review"
if grep -Eqi 'Given.When.Then|Arrange.Act.Assert|AAA|nested beforeEach|business.named fixture' "$SKILL"; then
    fail "production reviewer contains test-language heuristics"
fi

node -e 'JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"))' "$EVALS" || fail "production-refactoring evaluations are invalid JSON"

echo "PASS: XP production refactoring review is focused and behavior-preserving"
