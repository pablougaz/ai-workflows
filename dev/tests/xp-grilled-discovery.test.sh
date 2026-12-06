#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
BRAIN="$ROOT/releases/xp-agent-workflow/xp-agent-workflow-0.5.0/skills/xp-brainstorm-feature"
PLAN="$ROOT/releases/xp-agent-workflow/xp-agent-workflow-0.5.0/skills/xp-plan-feature/SKILL.md"

matches() {
    local pattern="$1" file="$2" message="$3"
    if ! tr '\n' ' ' < "$file" | grep -Eqi "$pattern"; then
        echo "FAIL: $message" >&2
        exit 1
    fi
}

matches 'whole (ready )?frontier.*one round|every ready decision.*same round' "$BRAIN/SKILL.md" 'independent ready decisions are not batched'
matches 'prerequisites.*settled.*frontier|frontier.*prerequisites.*settled' "$BRAIN/SKILL.md" 'question dependencies are not gated'
matches 'number.*question.*recommend|Q[0-9].*recommend' "$BRAIN/SKILL.md" 'rounds lack numbered questions and recommendations'
matches 'wait.*(actual|user).*answer' "$BRAIN/SKILL.md" 'rounds do not wait for real answers'
matches 'partial.*answer.*unanswered|unanswered.*partial.*answer' "$BRAIN/SKILL.md" 'partial answers may be inferred'
matches 'changed.*prerequisite.*(reopen|invalidate)|reopen.*changed.*prerequisite' "$BRAIN/SKILL.md" 'changed answers do not reopen dependent decisions'
matches 'Confirmed Decisions.*Provisional Conclusions.*Open Questions' "$BRAIN/SKILL.md" 'Q&A provenance categories are missing'
matches 'explicit.*approval.*planning|planning.*explicit.*approval' "$BRAIN/SKILL.md" 'explicit approval gate is missing'
matches 'approval.*(current|revision)|current.*approval' "$BRAIN/SKILL.md" 'approval is not bound to current decisions'
matches 'legacy.*one.question|one.question.*legacy' "$BRAIN/SKILL.md" 'older saved brainstorms cannot resume'
matches 'domain-docs.md' "$BRAIN/SKILL.md" 'domain documentation reference is unreachable'
matches 'glossary.*ADR|ADR.*glossary' "$BRAIN/references/domain-docs.md" 'domain documentation support is missing'
matches 'hard.to.reverse.*surprising.*trade.off' "$BRAIN/references/domain-docs.md" 'ADR threshold is missing'
matches 'mattpocock/skills.*4ae2317ddb22b046e26455e4f9c9b3aaaf62212d' "$BRAIN/references/upstream.md" 'upstream provenance is not pinned'
matches 'Copyright.*2026 Matt Pocock' "$BRAIN/references/upstream-license.txt" 'upstream copyright is missing'
matches 'current.*approval|approval.*current' "$PLAN" 'planner accepts stale approval'
matches 'source.*(question|decision).*ID|question.*ID.*source' "$PLAN" 'discovery-to-story traceability is missing'
matches 'pending.*(execution|observ)|observ.*pending' "$PLAN" 'planner may invent execution evidence'

echo 'PASS: historical XP 0.5.0: XP discovery batches ready decisions, preserves provenance, and gates XP planning'
