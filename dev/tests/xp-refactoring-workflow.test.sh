#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
node - "$ROOT" <<'NODE'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const root = process.argv[2];
const pkg = path.join(root,'packages/xp-agent-workflow');
const version = fs.readFileSync(path.join(pkg,'apm.yml'),'utf8').match(/^version: (.+)$/m)[1];
const release = path.join(root, 'releases/xp-agent-workflow', `xp-agent-workflow-${version}`);
assert.equal(JSON.parse(fs.readFileSync(path.join(release,'plugin.json'))).version, version);
assert.deepEqual(fs.readFileSync(path.join(release,'apm.yml')), fs.readFileSync(path.join(pkg,'apm.yml')), 'APM manifest must preserve package name/version');
const source = path.join(pkg,'.apm');
for (const relative of fs.readdirSync(source, {recursive:true})) {
  const file = path.join(source,relative);
  if (!fs.statSync(file).isFile()) continue;
  assert.deepEqual(fs.readFileSync(path.join(release,relative)), fs.readFileSync(file), `packed content drift: ${relative}`);
}
for (const name of ['xp-review-test-refactoring','xp-review-production-refactoring']) {
  assert.ok(fs.existsSync(path.join(release,'skills',name,'SKILL.md')), `missing separate specialist: ${name}`);
}
assert.ok(!fs.existsSync(path.join(release,'skills/xp-review-refactoring')), 'obsolete combined reviewer');
for (const old of ['0.4.0','0.5.0','0.6.0','1.0.0']) {
  const metadata = JSON.parse(fs.readFileSync(path.join(root,'releases/xp-agent-workflow',`xp-agent-workflow-${old}`,'plugin.json')));
  assert.equal(metadata.version, old, `rollback version changed: ${old}`);
}
console.log(`PASS: XP ${version} packed files match source; separate specialists and rollback bundles remain available`);
NODE
