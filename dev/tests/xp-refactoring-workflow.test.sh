#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
node - "$ROOT" <<'NODE'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const root = process.argv[2];
const pkg = path.join(root,'packages/xp-agent-workflow');
const manifest = fs.readFileSync(path.join(pkg,'apm.yml'),'utf8');
const version = manifest.match(/^version: (.+)$/m)[1];
assert.match(version, /^\d+\.\d+\.\d+$/, 'source release version');
assert.match(manifest, /^name: xp-agent-workflow$/m);
const declarations = [...manifest.matchAll(/^\s+- mattpocock\/skills\/(\S+)#([a-f0-9]{40})$/gm)];
const required = new Set([
  'skills/engineering/grill-with-docs', 'skills/productivity/grilling',
  'skills/engineering/domain-modeling', 'skills/engineering/codebase-design'
]);
assert.equal(declarations.length, required.size, 'exactly four pinned upstream skill folders');
assert.deepEqual(new Set(declarations.map(d => d[1])), required);
assert.equal(new Set(declarations.map(d => d[2])).size, 1, 'upstream skills share a revision');
const locked = fs.readFileSync(path.join(pkg,'apm.lock.yaml'),'utf8')
  .split(/(?=^- repo_url: )/m).filter(entry => entry.startsWith('- repo_url: '));
assert.equal(locked.length, required.size, 'all four dependencies are locked');
for (const [, virtualPath, ref] of declarations) {
  const matches = locked.filter(entry => entry.includes(`  virtual_path: ${virtualPath}\n`));
  assert.equal(matches.length, 1, `one lock entry for ${virtualPath}`);
  const entry = matches[0];
  assert.match(entry, /^- repo_url: mattpocock\/skills$/m);
  assert.ok(entry.includes(`  resolved_commit: ${ref}\n`), 'commit matches declaration');
  assert.ok(entry.includes(`  resolved_ref: ${ref}\n`), 'ref matches declaration');
  assert.match(entry, /^  is_virtual: true$/m, 'resolve skill folder, not whole repository');
  assert.match(entry, /^  content_hash: sha256:[a-f0-9]{64}$/m, 'content is pinned');
}
const source = path.join(pkg,'.apm');
for (const name of ['xp-plan-story','xp-review-test-refactoring','xp-review-production-refactoring']) {
  assert.ok(fs.existsSync(path.join(source,'skills',name,'SKILL.md')), `missing source skill: ${name}`);
}
assert.ok(!fs.existsSync(path.join(source,'skills/xp-review-refactoring')), 'obsolete combined reviewer');
for (const old of ['0.4.0','0.5.0','0.6.0','1.0.0','1.0.1']) {
  const metadata = JSON.parse(fs.readFileSync(path.join(root,'releases/xp-agent-workflow',`xp-agent-workflow-${old}`,'plugin.json')));
  assert.equal(metadata.version, old, `rollback version changed: ${old}`);
}
console.log(`PASS: XP ${version} source release declares four locked skill dependencies; specialists and rollback bundles remain available`);
NODE
