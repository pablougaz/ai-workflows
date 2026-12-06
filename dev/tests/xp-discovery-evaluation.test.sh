#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
node - "$ROOT/dev/eval-results/xp-discovery-0.5.0.json" <<'NODE'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const result = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));
assert.equal(result.kind, 'xp-discovery-comparative-evaluation');
assert.ok(result.executedAt && result.command);
assert.equal(result.calls.length, 4);
assert.ok(result.calls.every(call => call.model && call.label));
assert.deepEqual(result.content.map(c => c.id).sort(), ['approved-xp-plan', 'partial-and-reopened', 'ready-frontier']);
for (const c of result.content) {
  assert.ok(c.withSkillResponse && c.withoutSkillResponse);
  assert.equal(c.withMet.length, c.expected.length);
  assert.equal(c.withoutMet.length, c.expected.length);
  assert.ok(c.withMet.every(met => met === true));
}
assert.equal(result.triggerCases.length, 20);
assert.equal(result.triggerCases.filter(c => c.split === 'validation').length, 8);
assert.ok(result.triggerValidation.positiveRate >= 0.5);
assert.ok(result.triggerValidation.nearMissRate < 0.5);
assert.ok(result.totals.withSkill > result.totals.withoutSkill);
assert.equal(result.passed, true);
console.log('PASS: historical evaluation only: comparative XP discovery evidence covers rounds, reopening, planning and dispatch');
NODE
