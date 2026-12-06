#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
node - "$ROOT" <<'NODE'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const root = process.argv[2];
const base = path.join(root, 'packages/xp-agent-workflow/.apm');
const skills = path.join(base, 'skills');
const files = fs.readdirSync(base, {recursive:true}).filter(p => p.endsWith('.md'));
const contracts = files.filter(p => path.basename(p) === 'behavior-task-contract.md');
assert.equal(contracts.length, 1, 'one authoritative task contract must ship');
const contract = path.join(base, contracts[0]);
const graph = new Map();
for (const relative of files) {
  const file = path.join(base, relative), text = fs.readFileSync(file, 'utf8');
  const targets = [
    ...[...text.matchAll(/\[[^\]]*\]\(([^)]+)\)/g)].map(m => m[1]),
    ...[...text.matchAll(/`(\.\.\/[^`]+\.md)`/g)].map(m => m[1])
  ].filter(p => !/^(https?:|#)/.test(p))
    .map(p => path.resolve(path.dirname(file), p.split('#')[0]));
  for (const target of targets) {
    assert.ok(target.startsWith(base + path.sep), `reference escapes bundle: ${relative}`);
    assert.ok(fs.existsSync(target), `broken reference: ${relative} -> ${target}`);
  }
  graph.set(file, targets);
  if (path.basename(file) === 'SKILL.md') {
    const name = text.match(/^name: (.+)$/m)?.[1];
    assert.equal(name, path.basename(path.dirname(file)), 'discoverable skill name');
    assert.match(name, /^[a-z0-9]+(?:-[a-z0-9]+)*$/);
    const description = text.match(/^description: (.+)$/m)?.[1];
    assert.ok(description && description.length <= 1024, 'valid dispatch description');
    assert.ok(text.split('\n').length <= 120, `skill exceeds compactness budget: ${name}`);
  } else if (relative.includes('references')) {
    assert.ok(text.split('\n').length <= 90, `reference exceeds compactness budget: ${relative}`);
  }
}
function reachable(start) {
  const seen = new Set(), pending = [start];
  while (pending.length) {
    const file = pending.pop();
    if (seen.has(file)) continue;
    seen.add(file); pending.push(...(graph.get(file) || []));
  }
  return seen;
}
for (const name of ['xp-plan-feature','xp-review-feature-plan','xp-update-feature-status']) {
  assert.ok(reachable(path.join(skills, name, 'SKILL.md')).has(contract), `${name} cannot reach canonical task contract`);
}
assert.ok(!reachable(path.join(skills, 'xp-definition-of-done', 'SKILL.md')).has(contract), 'DoD consumes completed-work outcomes without loading the task audit contract');
const discovery = path.join(skills, 'xp-brainstorm-feature');
for (const ref of ['grilling.md','domain-modeling.md','upstream.md']) {
  assert.ok(reachable(path.join(discovery, 'SKILL.md')).has(path.join(discovery, 'references', ref)), `unreachable discovery component: ${ref}`);
}
assert.ok(fs.existsSync(path.join(discovery,'references/upstream-license.txt')));
console.log('PASS: current XP bundle has resolvable components, one reachable task contract and compact skills/references');
NODE
