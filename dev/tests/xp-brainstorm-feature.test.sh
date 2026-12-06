#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SKILL="$REPO_ROOT/releases/xp-agent-workflow/xp-agent-workflow-0.4.0/skills/xp-brainstorm-feature/SKILL.md"
PLAN_SKILL="$REPO_ROOT/releases/xp-agent-workflow/xp-agent-workflow-0.4.0/skills/xp-plan-feature/SKILL.md"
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

grep -Eqi 'exactly one|one .*question per turn' "$SKILL" || fail "brainstorm can ask multiple questions per turn"
whole_file_matches '(stop|pause).*(wait|answer)|wait.*user.*answer' "$SKILL" || fail "brainstorm does not wait for the answer"
whole_file_matches 'record.*(actual|real).*(question|answer)|question.*answer.*record' "$SKILL" || fail "brainstorm does not preserve actual Q&A provenance"
grep -Eqi 'Confirmed Decisions' "$SKILL" || fail "brainstorm does not separate confirmed decisions"
grep -Eqi 'Provisional (Conclusions|Inferences)' "$SKILL" || fail "brainstorm does not label provisional inference"
grep -Eqi 'Open Questions' "$SKILL" || fail "brainstorm does not persist open questions"
whole_file_matches 'resume.*persisted|persisted.*resume|reload.*brainstorm' "$SKILL" || fail "brainstorm cannot resume from persisted state"
whole_file_matches 'explicit.*approval.*(planning|handoff)|planning.*explicit.*approval' "$SKILL" || fail "brainstorm does not require explicit planning approval"
whole_file_matches 'do not.*(mark|treat).*(complete|approved).*without.*approval|not.*approved.*until.*explicit' "$SKILL" || fail "brainstorm may infer approval"
whole_file_matches 'brainstorm.*approved|approved.*brainstorm' "$PLAN_SKILL" || fail "planning does not require an approved brainstorm"

node -e '
const data = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
const prompts = data.content_evals.filter((item) => item.skill === "xp-brainstorm-feature");
if (prompts.length < 2) process.exit(1);
' "$EVALS" || fail "interactive brainstorm content evaluations are missing"

echo "PASS: preserved XP 0.4.0 brainstorming remains one-question, persisted, and explicitly approved"
