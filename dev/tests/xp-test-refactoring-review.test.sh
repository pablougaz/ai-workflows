#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SKILL="$REPO_ROOT/releases/xp-agent-workflow/xp-agent-workflow-0.6.0/skills/xp-review-test-refactoring/SKILL.md"
METADATA="$REPO_ROOT/releases/xp-agent-workflow/xp-agent-workflow-0.6.0/skills/xp-review-test-refactoring/agents/openai.yaml"
EVALS="$REPO_ROOT/dev/evals/xp-test-refactoring-review.json"

fail() {
    echo "FAIL: $1" >&2
    exit 1
}

whole_file_matches() {
    local pattern="$1"
    local file="$2"
    tr '\n' ' ' < "$file" | grep -Eqi "$pattern"
}

[[ -f "$SKILL" ]] || fail "xp-review-test-refactoring skill is missing"
[[ -f "$METADATA" ]] || fail "xp-review-test-refactoring UI metadata is missing"
[[ -f "$EVALS" ]] || fail "test-refactoring evaluations are missing"

grep -q '^name: xp-review-test-refactoring$' "$SKILL" || fail "skill name does not match its directory"
whole_file_matches 'complete (owning )?(specification|test scope).*not only.*(changed|diff)|not only.*(changed|diff).*complete (owning )?(specification|test scope)' "$SKILL" || fail "review is limited to changed test lines"
grep -Eqi 'observed.*green|green.*observed|suite.*green' "$SKILL" || fail "review does not require observed green"
grep -Eqi 'business.*(name|language)|planning identifiers' "$SKILL" || fail "review omits business language and planning identifiers"
grep -Eqi 'Given.When.Then|Arrange.Act.Assert|AAA' "$SKILL" || fail "review omits readable scenario structure"
grep -Eqi 'rigid.*line|line.*not.*threshold|length.*signal' "$SKILL" || fail "test length became a rigid rule"
whole_file_matches 'mixed abstraction|one (consistent )?abstraction level' "$SKILL" || fail "mixed abstraction levels are not reviewed"
grep -Eqi 'magic value|magic string' "$SKILL" || fail "magic values are not reviewed"
grep -Eqi 'duplicate.*fixture|fixture.*duplication|repeated.*fixture' "$SKILL" || fail "duplicate fixture graphs are not reviewed"
whole_file_matches 'top-level.*(setup|beforeEach)|common.*baseline' "$SKILL" || fail "common safe setup is not consolidated"
whole_file_matches 'nested.*(hook|beforeEach).*(delta|speciali)|delta.*nested' "$SKILL" || fail "nested hooks need not express contextual deltas"
grep -Eqi 'immutable.*business.named fixture|business.named.*immutable fixture' "$SKILL" || fail "stable test data is not expressed as business-named fixtures"
whole_file_matches 'behavior-defining.*visible|keep.*(action|assertion).*visible|consequential.*visible' "$SKILL" || fail "behavior-defining details may be hidden"
grep -Eqi 'mechanical refactor' "$SKILL" || fail "findings do not name a mechanical refactoring"
grep -Eqi 'stable (finding )?ID|finding ID' "$SKILL" || fail "findings lack stable IDs"
grep -Eqi 'preservation proof' "$SKILL" || fail "findings lack preservation proof"
grep -Eqi 'Status.*Disposition|Disposition.*Status' "$SKILL" || fail "findings cannot be dispositioned"
grep -Eqi 'no worthwhile refactoring' "$SKILL" || fail "clean tests cannot receive an explicit no-findings result"
grep -Eqi 'do not review production|production.*out of scope' "$SKILL" || fail "test reviewer overlaps production review"
whole_file_matches 'recent.*green proof.*same repository revision.*unchanged working.tree|same repository revision.*unchanged working.tree.*green proof' "$SKILL" || fail "safe reusable green evidence is undefined"
whole_file_matches '(mutation|drift).*invalidates.*green proof|green proof.*invalidated.*(mutation|drift)' "$SKILL" || fail "repository changes do not invalidate reusable green evidence"
whole_file_matches 'accepted.*refactor.*rerun|rerun.*after each.*refactor' "$SKILL" || fail "actual refactoring can reuse stale green evidence"
whole_file_matches 'each mechanical.*starts.*green|every.*mechanical.*starts.*green' "$SKILL" || fail "each mechanical test refactoring need not start green"
whole_file_matches 'immediate.*complete owning specification|complete owning specification.*immediate' "$SKILL" || fail "a mechanical test refactoring need not immediately rerun its complete owning specification"
whole_file_matches 'complet(e|ing).*finding.*all affected specifications|all affected specifications.*complet(e|ing).*finding' "$SKILL" || fail "finding completion does not rerun all affected specifications"
whole_file_matches '(commit|story) boundary.*broader.*(behavior suite|completion gate|final gate)|broader.*(behavior suite|completion gate|final gate).*(commit|story) boundary' "$SKILL" || fail "commit and story boundaries lack a broader behavior gate"
whole_file_matches 'preservation proof.*immediate owning.specification command.*broader completion gate|immediate owning.specification command.*broader completion gate.*preservation proof' "$SKILL" || fail "finding preservation proof omits its immediate and broader commands"
whole_file_matches 'bounded scope.*green baseline.*ordered.*TRF|ordered.*TRF.*bounded scope.*green baseline' "$SKILL" || fail "findings report is not a self-contained ordered handoff"
whole_file_matches 'one mechanical step per finding|each finding.*one mechanical step' "$SKILL" || fail "a finding can contain multiple mechanical steps"
whole_file_matches 'exact owning.specification command.*affected.specification command|affected.specification command.*exact owning.specification command' "$SKILL" || fail "findings do not carry exact immediate and affected-spec commands"
grep -q 'Report completion gate:' "$SKILL" || fail "findings report omits its broader completion command"
whole_file_matches 'choose.*work shape.*not.*(finding.count|rigid.*threshold)' "$SKILL" || fail "output mode is selected by a rigid count instead of work shape"
whole_file_matches 'LIGHTWEIGHT INLINE.*default.*post.GREEN.*small behavior change.*same agent.*execute.*immediately' "$SKILL" || fail "lightweight inline mode is not the default for immediate small-cycle work"
whole_file_matches 'LIGHTWEIGHT INLINE.*(return|emit).*findings directly.*do not create.*(markdown|report)' "$SKILL" || fail "lightweight mode creates a ceremonial report file"
whole_file_matches 'DURABLE REPORT.*(substantial pre.existing|multiple findings|coordination|later execution|auditable)' "$SKILL" || fail "durable mode lacks work-shape selection criteria"
whole_file_matches 'DURABLE REPORT.*active feature.*test.refactoring.report.*link.*(story|task)' "$SKILL" || fail "durable reports are not persisted and linked to their owning work"
whole_file_matches 'no active feature.*explicit destination.*return.*inline|explicit destination.*return.*inline.*no active feature' "$SKILL" || fail "missing durable destination does not require caller direction or inline fallback"
if whole_file_matches 'no active feature[^.]*create[[:space:]]+(the[[:space:]]+)?feature' "$SKILL"; then
    fail "reviewer can invent a planning tree for its report"
fi
(( $(wc -l < "$SKILL") <= 139 )) || fail "test-refactoring skill exceeds the compactness ceiling"
grep -q '| ID | Priority | Location | Evidence | Mechanical refactoring | Preservation proof | Status | Disposition |' "$SKILL" || fail "findings template is missing"
whole_file_matches 'No worthwhile refactoring.*Scope.*Green proof' "$SKILL" || fail "no-findings template is missing"

node -e 'JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"))' "$EVALS" || fail "test-refactoring evaluations are invalid JSON"

echo "PASS: historical XP 0.6.0: XP test refactoring review is focused, expressive, and behavior-preserving"
