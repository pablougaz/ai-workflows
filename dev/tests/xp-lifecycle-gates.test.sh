#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
node - "$ROOT" <<'NODE'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const root = process.argv[2];
const base = path.join(root, 'releases/xp-agent-workflow/xp-agent-workflow-0.6.0');
const read = name => fs.readFileSync(path.join(base, name), 'utf8').replace(/\s+/g, ' ');
const planner = read('skills/xp-plan-feature/SKILL.md');
const reviewer = read('skills/xp-review-feature-plan/SKILL.md');
assert.match(reviewer, /different actual agent.*discovery.*plan author/i, 'readiness review must be independent');
assert.match(reviewer, /Awaiting independent review/, 'no self-review fallback');
assert.match(reviewer, /Needs changes.*Ready|Ready.*Needs changes/, 'formal review verdict is missing');
assert.match(reviewer, /hash.*material.*invalidat|material.*invalidat.*hash/i, 'review freshness is missing');
assert.match(planner, /mandatory.*xp-review-feature-plan/i, 'review is not a required gate');
assert.match(planner, /behavior inventory/i, 'the specification has no completeness inventory');
const contract = read('skills/xp-plan-feature/references/behavior-task-contract.md');
assert.match(contract, /Assertions.*concrete.*expected/i, 'new tests lack concrete assertion requirements');
assert.match(contract, /Actual RED observation.*Pending execution/i, 'planned and observed evidence are mixed');
const done = read('skills/xp-definition-of-done/SKILL.md');
assert.match(done, /story.*feature.*epic/i, 'completion boundaries are incomplete');
assert.match(done, /project.*(extension|policy)/i, 'project-owned completion checks are unsupported');
assert.match(done, /mutation/i, 'mutation evidence cannot be required by project policy');
assert.match(done, /missing.*stale.*failed.*incomplete/i, 'completion does not fail closed');
assert.match(done, /xp-review-test-refactoring.*xp-review-production-refactoring/i, 'ordered final reviews are missing');
assert.match(done, /Only after.*pass.*xp-update-feature-status.*verify/i, 'status advancement must follow verification');
const status = read('skills/xp-update-feature-status/SKILL.md');
assert.match(status, /passed.*xp-definition-of-done|xp-definition-of-done.*passed/i, 'status updater bypasses completion gate');
assert.match(status, /recurs/i, 'completion/status recursion is not addressed');
const rule = read('instructions/xp-completion.instructions.md');
assert.match(rule, /every story.*feature.*epic.*xp-definition-of-done/i, 'project instruction rule does not enforce all boundaries');
assert.match(rule, /different.*agent/i, 'project instruction rule omits independent readiness review');
assert.ok(fs.existsSync(path.join(root, 'docs/xp-workflow-0.5.0-discussion.md')), 'previous pictures are missing');
console.log('PASS: historical XP 0.6.0: independent readiness, precise specification, completion policy and status ownership');
NODE
