#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
node - "$ROOT" <<'NODE'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { createHash } = require('node:crypto');
const root = process.argv[2];
const readJson = name => JSON.parse(fs.readFileSync(path.join(root, name), 'utf8'));
const result = readJson('dev/eval-results/xp-lifecycle-0.6.0.json');
const fixtures = readJson('dev/evals/xp-lifecycle-0.6.0.json');
const sha = value => createHash('sha256').update(value).digest('hex');
const base = path.join(root, 'releases/xp-agent-workflow/xp-agent-workflow-0.6.0/skills');
assert.equal(result.kind, 'xp-lifecycle-comparative-evaluation');
assert.ok(result.executedAt && result.command);
assert.equal(result.inputHashes.fixtures, sha(JSON.stringify(fixtures)));
for (const [name, hash] of Object.entries(result.inputHashes.skills)) {
  assert.equal(sha(fs.readFileSync(path.join(base, name, 'SKILL.md'), 'utf8')), hash, name);
}
for (const [name, hash] of Object.entries(result.inputHashes.assets)) {
  assert.equal(sha(fs.readFileSync(path.join(base, name), 'utf8')), hash, name);
}
assert.equal(result.calls.length, 4);
assert.ok(result.calls.every(c => c.model && c.label));
assert.deepEqual(result.content.map(c => c.id).sort(), fixtures.content_evals.map(c => c.id).sort());
for (const c of result.content) {
  assert.ok(c.withSkillResponse && c.withoutSkillResponse);
  assert.equal(c.withMet.length, c.expected.length);
  assert.equal(c.withoutMet.length, c.expected.length);
  assert.ok(c.withMet.every(met => met === true), c.id);
}
assert.equal(result.triggerCases.length, 20);
assert.equal(result.triggerCases.filter(c => c.split === 'validation').length, 8);
assert.ok(result.triggerValidation.positiveRate >= 0.5);
assert.ok(result.triggerValidation.nearMissRate < 0.5);
assert.ok(result.totals.withSkill > result.totals.withoutSkill);
assert.equal(result.passed, true);
console.log('PASS: historical XP 0.6.0 lifecycle evaluations cover independent review, completion failures, status and design timing');
NODE
