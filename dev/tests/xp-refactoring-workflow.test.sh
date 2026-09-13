#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
PACKAGE="$REPO_ROOT/packages/xp-agent-workflow"
PLAN_SKILL="$PACKAGE/.apm/skills/xp-plan-feature/SKILL.md"
PLAN_REVIEW_SKILL="$PACKAGE/.apm/skills/xp-review-feature-plan/SKILL.md"
STATUS_SKILL="$PACKAGE/.apm/skills/xp-update-feature-status/SKILL.md"
XP_INSTRUCTIONS="$PACKAGE/.apm/instructions/xp-development.instructions.md"
PENSIEVE_INSTRUCTIONS="$PACKAGE/.apm/instructions/pensieve-planning.instructions.md"
OLD_SKILL="$PACKAGE/.apm/skills/xp-review-refactoring"
PACKAGE_MANIFEST="$PACKAGE/apm.yml"
README="$REPO_ROOT/README.md"
USAGE="$REPO_ROOT/docs/workflow-usage.md"
RELEASE="$REPO_ROOT/releases/xp-agent-workflow/xp-agent-workflow-0.4.0"

fail() {
    echo "FAIL: $1" >&2
    exit 1
}

whole_file_matches() {
    local pattern="$1"
    local file="$2"
    tr '\n' ' ' < "$file" | grep -Eqi "$pattern"
}

assert_ordered_lifecycle() {
    local file="$1"
    whole_file_matches 'RED.*minimum GREEN.*xp-review-test-refactoring.*green.*xp-review-production-refactoring.*green' "$file" ||
        fail "$file does not require the ordered RED, GREEN, test review, green, production review, green lifecycle"
}

for caller in "$PLAN_SKILL" "$PLAN_REVIEW_SKILL" "$XP_INSTRUCTIONS" "$PENSIEVE_INSTRUCTIONS"; do
    grep -q '\$xp-review-test-refactoring' "$caller" || fail "$caller does not invoke the test reviewer"
    grep -q '\$xp-review-production-refactoring' "$caller" || fail "$caller does not invoke the production reviewer"
    assert_ordered_lifecycle "$caller"
    whole_file_matches 'mechanical.*complete owning specification.*all affected specifications.*broader.*(behavior suite|completion gate|final gate)' "$caller" ||
        fail "$caller does not preserve the owning-spec, affected-specs, and broader-gate test cadence"
done

grep -q '\$xp-review-test-refactoring' "$STATUS_SKILL" || fail "status gate does not require the test reviewer"
grep -q '\$xp-review-production-refactoring' "$STATUS_SKILL" || fail "status gate does not require the production reviewer"
whole_file_matches 'cannot.*Completed.*test.*review.*Disposition.*green proof.*production.*review.*Disposition.*green proof|do not.*Completed.*test.*review.*Disposition.*green proof.*production.*review.*Disposition.*green proof' "$STATUS_SKILL" ||
    fail "status can complete without both review dispositions and green proofs"

[[ ! -e "$OLD_SKILL" ]] || fail "obsolete combined refactoring skill remains in the source package"
if rg -q 'xp-review-refactoring' "$PACKAGE/.apm"; then
    fail "a package caller still references the obsolete combined reviewer"
fi

grep -q '^version: 0.4.0$' "$PACKAGE_MANIFEST" || fail "XP package version is not 0.4.0"
grep -q '`xp-review-test-refactoring`' "$README" || fail "README omits the test reviewer"
grep -q '`xp-review-production-refactoring`' "$README" || fail "README omits the production reviewer"
grep -q '/xp-review-test-refactoring' "$USAGE" || fail "workflow usage omits the test reviewer"
grep -q '/xp-review-production-refactoring' "$USAGE" || fail "workflow usage omits the production reviewer"
[[ -f "$RELEASE/plugin.json" ]] || fail "XP 0.4.0 release bundle is missing"
[[ -f "$RELEASE/skills/xp-review-test-refactoring/SKILL.md" ]] || fail "release omits the test reviewer"
[[ -f "$RELEASE/skills/xp-review-production-refactoring/SKILL.md" ]] || fail "release omits the production reviewer"
[[ ! -e "$RELEASE/skills/xp-review-refactoring" ]] || fail "release retains the combined reviewer"
grep -q '"version": "0.4.0"' "$RELEASE/plugin.json" || fail "release metadata is not 0.4.0"

echo "PASS: XP behavior changes use separate ordered refactoring gates"
