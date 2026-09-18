#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
PACKAGE="$REPO_ROOT/packages/xp-agent-workflow/.apm"
PLANNER="$PACKAGE/skills/xp-plan-feature/SKILL.md"
REVIEWER="$PACKAGE/skills/xp-review-feature-plan/SKILL.md"
CONTRACT="$PACKAGE/skills/xp-plan-feature/references/behavior-task-contract.md"
PLANNING_RULE="$PACKAGE/instructions/pensieve-planning.instructions.md"
DEVELOPMENT_RULE="$PACKAGE/instructions/xp-development.instructions.md"
EVALS="$REPO_ROOT/dev/evals/base-skills.json"

fail() {
    echo "FAIL: $1" >&2
    exit 1
}

whole_file_matches() {
    local pattern="$1"
    local file="$2"
    tr '\n' ' ' < "$file" | grep -Eqi "$pattern"
}

[[ -f "$CONTRACT" ]] || fail "shared atomic behavior-task contract is missing"

whole_file_matches 'one.*BEHAVIOR CHANGE task.*exactly one named.*(test|assertion)|exactly one named.*(test|assertion).*one.*BEHAVIOR CHANGE task' "$CONTRACT" ||
    fail "default one-test-or-assertion task cardinality is missing"
whole_file_matches 'task.status table.*heading.*test mapping.*BEHAVIOR CHANGE.*(NEW TEST|CHANGE EXISTING)' "$CONTRACT" ||
    fail "full behavior subtype is not required in every task surface"
whole_file_matches 'numbered (sub.)?bullets.*same business behavior|same business behavior.*numbered (sub.)?bullets' "$CONTRACT" ||
    fail "numbered same-behavior variants are undefined"
whole_file_matches 'each.*numbered variant.*subtype.*exact.*file.*exact.*test name.*Given.When.Then' "$CONTRACT" ||
    fail "numbered variants lack complete test mappings"
whole_file_matches 'corresponding numbered RED observation|RED observation.*same number' "$CONTRACT" ||
    fail "numbered variants lack corresponding numbered RED observations"
whole_file_matches 'different behaviors.*owners.*boundaries.*independently achievable RED.GREEN cycles.*separate tasks' "$CONTRACT" ||
    fail "independent behavior cycles can remain bundled"
grep -q '| 01 | <task name> | BEHAVIOR CHANGE - NEW TEST | <status> |' "$CONTRACT" ||
    fail "task-table template omits the full subtype"
grep -q 'Task 01: <task name> - BEHAVIOR CHANGE - NEW TEST' "$CONTRACT" ||
    fail "task-heading template omits the full subtype"

for caller in "$PLANNER" "$REVIEWER"; do
    grep -q 'behavior-task-contract.md' "$caller" || fail "$caller does not load the shared atomic contract"
done

whole_file_matches 'reject.*generic.*BEHAVIOR CHANGE|generic.*BEHAVIOR CHANGE.*reject' "$REVIEWER" ||
    fail "reviewer accepts generic behavior types"
whole_file_matches 'reject.*unnumbered.*(multiple|bundled).*tests|unnumbered.*(multiple|bundled).*tests.*reject' "$REVIEWER" ||
    fail "reviewer accepts unnumbered bundled tests"
whole_file_matches 'reject.*unrelated.*tests.*one task|unrelated.*tests.*one task.*reject' "$REVIEWER" ||
    fail "reviewer accepts unrelated tests in one task"
whole_file_matches 'reject.*missing.*exact.*test name.*(action|assertion)|missing.*exact.*test name.*(action|assertion).*reject' "$REVIEWER" ||
    fail "reviewer accepts mappings without exact names and RED actions"

for rule in "$PLANNING_RULE" "$DEVELOPMENT_RULE"; do
    whole_file_matches 'BEHAVIOR CHANGE.*NEW TEST.*BEHAVIOR CHANGE.*CHANGE EXISTING' "$rule" ||
        fail "$rule still exposes only a generic behavior type"
done

node -e '
const data = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
const content = data.content_evals;
const planner = content.filter(item => item.skill === "xp-plan-feature" && item.expected.some(value => /atomic|numbered variant|full subtype/i.test(value)));
const reviewer = content.filter(item => item.skill === "xp-review-feature-plan" && item.expected.some(value => /reject|split|generic|unnumbered/i.test(value)));
if (planner.length < 2 || reviewer.length < 1) process.exit(1);
' "$EVALS" || fail "atomic planning content evaluations are incomplete"

echo "PASS: XP behavior tasks are atomic, subtype-complete, and reviewable"
