#!/usr/bin/env node
import { spawnSync } from 'node:child_process';
import { mkdirSync, mkdtempSync, readFileSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createHash } from 'node:crypto';

if (process.argv.includes('--help')) {
  console.log('Usage: node dev/scripts/run-xp-discovery-evals.mjs [--suite lifecycle] [--results FILE]\nRuns with-skill and without-skill content trials, blind rubric scoring and 20 trigger cases.\nDefault replays archived XP 0.5.0 discovery; lifecycle replays archived XP 0.6.0 readiness/completion skills.\nSet CODEX_BIN for the Codex executable. Uses the configured/default model; no model override.');
  process.exit(0);
}
const root = resolve(dirname(fileURLToPath(import.meta.url)), '../..');
const suiteIndex = process.argv.indexOf('--suite');
const suite = suiteIndex < 0 ? 'discovery' : process.argv[suiteIndex + 1];
if (!['discovery', 'lifecycle'].includes(suite)) throw new Error(`Unknown suite: ${suite}`);
const lifecycle = suite === 'lifecycle';
const fixtures = JSON.parse(readFileSync(join(root, lifecycle ? 'dev/evals/xp-lifecycle-0.6.0.json' : 'dev/evals/xp-grilled-discovery.json'), 'utf8'));
const skillsRoot = join(root, lifecycle ? 'releases/xp-agent-workflow/xp-agent-workflow-0.6.0/skills' : 'releases/xp-agent-workflow/xp-agent-workflow-0.5.0/skills');
const readSkill = (name) => readFileSync(join(skillsRoot, name, 'SKILL.md'), 'utf8');
const skillNames = lifecycle ? ['xp-brainstorm-feature', 'xp-plan-feature', 'xp-review-feature-plan', 'xp-definition-of-done', 'xp-update-feature-status'] : ['xp-brainstorm-feature', 'xp-plan-feature'];
const definitions = skillNames.map(name => ({ name, body: readSkill(name) }));
const assets = [
  'xp-brainstorm-feature/references/domain-docs.md',
  'xp-plan-feature/references/behavior-task-contract.md',
  'xp-plan-feature/references/work-shapes.md',
  ...(lifecycle ? ['xp-plan-feature/references/plan-review-handoff.md', 'xp-plan-feature/references/design-timing.md', 'xp-definition-of-done/assets/project-completion-policy.md'] : [])
].map(path => ({ path, body: readFileSync(join(skillsRoot, path), 'utf8') }));
const sha256 = value => createHash('sha256').update(value).digest('hex');
const inputHashes = {
  fixtures: sha256(JSON.stringify(fixtures)),
  skills: Object.fromEntries(definitions.map(d => [d.name, sha256(d.body)])),
  assets: Object.fromEntries(assets.map(a => [a.path, sha256(a.body)]))
};
const work = mkdtempSync(join(tmpdir(), 'xp-discovery-evals-'));
const resultArg = process.argv.indexOf('--results');
const resultsPath = resolve(resultArg < 0 ? join(root, lifecycle ? 'dev/eval-results/xp-lifecycle-0.6.0.json' : 'dev/eval-results/xp-discovery-0.5.0.json') : process.argv[resultArg + 1]);
const calls = [];
function run(label, prompt, properties, required) {
  const schema = join(work, `${label}-schema.json`);
  const output = join(work, `${label}-output.json`);
  writeFileSync(schema, JSON.stringify({ type: 'object', additionalProperties: false, properties, required }));
  const args = ['exec', '--ignore-user-config', '--ignore-rules', '--ephemeral', '--skip-git-repo-check', '--sandbox', 'read-only', '--output-schema', schema, '--output-last-message', output, '-'];
  const result = spawnSync(process.env.CODEX_BIN || 'codex', args, {
    cwd: work, input: prompt, encoding: 'utf8', timeout: 600000, maxBuffer: 20 * 1024 * 1024
  });
  writeFileSync(join(work, `${label}-stderr.txt`), result.stderr || '');
  if (result.status !== 0) throw new Error(`${label} failed (${result.status}): ${(result.stderr || result.error?.message || '').slice(-3000)}`);
  calls.push({ label, model: result.stderr.match(/^model:\s*(.+)$/m)?.[1] || 'CLI default (not reported)' });
  return JSON.parse(readFileSync(output, 'utf8'));
}
const array = (properties, required) => ({ type: 'array', items: { type: 'object', additionalProperties: false, properties, required } });
const string = { type: 'string' };
const boolean = { type: 'boolean' };
const responsesSchema = { responses: array({ id: string, text: string }, ['id', 'text']) };
const prompts = fixtures.content_evals.map(({ id, skill, prompt }) => ({ id, requestedSkill: skill, prompt }));
const base = `These are independent simulated workflow turns, not requests to edit the host repository. Use no tools. Return proposed artifacts and actual user-facing questions, not advice about what to write later. Do not claim real user approval or execution beyond each fixture. Do not load or invoke any installed skill.\n${JSON.stringify(prompts)}`;
const withoutSkill = run('without-skill', `Use general engineering judgment without project-specific skill bodies.\n${base}`, responsesSchema, ['responses']);
const withSkill = run('with-skill', `Apply the supplied matching skill body and referenced assets.\n${JSON.stringify({ definitions, assets })}\n${base}`, responsesSchema, ['responses']);
const map = result => new Map(result.responses.map(r => [r.id, r.text]));
const baseline = map(withoutSkill), candidate = map(withSkill);
for (const { id } of prompts) if (!baseline.has(id) || !candidate.has(id)) throw new Error(`Missing response: ${id}`);
const blindCases = fixtures.content_evals.map((c, i) => ({
  id: c.id, prompt: c.prompt, criteria: c.expected,
  candidateA: i % 2 ? candidate.get(c.id) : baseline.get(c.id),
  candidateB: i % 2 ? baseline.get(c.id) : candidate.get(c.id)
}));
const judgments = run('blind-judge', `Use no tools. Score each anonymous candidate against every criterion. Return one boolean per criterion in order; credit explicit behavior only. Review the user-facing live questions separately from blocked-question records. An artifact with a literal task/file name plus a blanket assertion of compliance does not satisfy an omitted lifecycle.\n${JSON.stringify(blindCases)}`, {
  judgments: array({ id: string, a: { type: 'array', items: boolean }, b: { type: 'array', items: boolean }, reason: string }, ['id', 'a', 'b', 'reason'])
}, ['judgments']);
const triggerSkill = lifecycle ? 'xp-definition-of-done' : 'xp-brainstorm-feature';
const triggerDescription = definitions.find(d => d.name === triggerSkill).body.match(/^description: (.+)$/m)[1];
const decisions = run('triggers', `Use no tools. Classify whether ${triggerSkill} should activate for each prompt using only its description. Distinguish planning/implementation work from a completion verification request.\n${JSON.stringify({ description: triggerDescription, cases: fixtures.trigger_evals })}`, {
  decisions: array({ id: string, trigger: boolean, reason: string }, ['id', 'trigger', 'reason'])
}, ['decisions']);
const content = fixtures.content_evals.map((c, i) => {
  const j = judgments.judgments.find(j => j.id === c.id);
  if (!j || j.a.length !== c.expected.length || j.b.length !== c.expected.length) throw new Error(`Incomplete rubric: ${c.id}`);
  const withMet = i % 2 ? j.a : j.b, withoutMet = i % 2 ? j.b : j.a;
  return { ...c, withSkillResponse: candidate.get(c.id), withoutSkillResponse: baseline.get(c.id), withMet, withoutMet, reason: j.reason };
});
const triggerCases = fixtures.trigger_evals.map(c => {
  const d = decisions.decisions.find(d => d.id === c.id);
  if (!d) throw new Error(`Missing trigger decision: ${c.id}`);
  return { ...c, actual: d.trigger, reason: d.reason };
});
const validation = triggerCases.filter(c => c.split === 'validation');
const positives = validation.filter(c => c.should_trigger), negatives = validation.filter(c => !c.should_trigger);
const triggerValidation = { positiveRate: positives.filter(c => c.actual).length / positives.length, nearMissRate: negatives.filter(c => c.actual).length / negatives.length };
const count = key => content.flatMap(c => c[key]).filter(Boolean).length;
const passed = content.every(c => c.withMet.every(Boolean)) && count('withMet') > count('withoutMet') && triggerValidation.positiveRate >= 0.5 && triggerValidation.nearMissRate < 0.5;
const evidence = { kind: lifecycle ? 'xp-lifecycle-comparative-evaluation' : 'xp-discovery-comparative-evaluation', executedAt: new Date().toISOString(), command: `node dev/scripts/run-xp-discovery-evals.mjs${lifecycle ? ' --suite lifecycle' : ''}`, inputHashes, calls, content, triggerCases, triggerValidation, totals: { withSkill: count('withMet'), withoutSkill: count('withoutMet'), possible: content.reduce((n,c) => n + c.expected.length, 0) }, passed, limitations: 'Simulated turns, explicit skill-body injection, no filesystem writes or real user acceptance. Baseline may receive global skill descriptions from the harness; it is forbidden to read or invoke their bodies. Trigger classification is a description proxy, not an observed dispatcher trace.' };
mkdirSync(dirname(resultsPath), { recursive: true });
writeFileSync(resultsPath, JSON.stringify(evidence, null, 2) + '\n');
console.log(JSON.stringify({ resultsPath, work, calls, totals: evidence.totals, triggerValidation, passed }, null, 2));
process.exit(passed ? 0 : 1);
