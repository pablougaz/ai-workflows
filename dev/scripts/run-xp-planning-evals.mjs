#!/usr/bin/env node

import { spawnSync } from "node:child_process";
import { mkdirSync, mkdtempSync, readFileSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const scriptDirectory = dirname(fileURLToPath(import.meta.url));
const repositoryRoot = resolve(scriptDirectory, "../..");
const defaultResults = join(repositoryRoot, "dev/eval-results/xp-planning-atomic-tasks.json");

if (process.argv.includes("--help")) {
  console.log(`Usage: node dev/scripts/run-xp-planning-evals.mjs [--model MODEL] [--results FILE]

Runs actual Codex with-skill and without-skill planning evaluations, blindly
judges both outputs, validates dispatch against positive and near-miss prompts,
and persists the comparative evidence as JSON. Content-only: supplied skill
bodies do not test real skill loading or task execution.`);
  process.exit(0);
}

function option(name, fallback) {
  const index = process.argv.indexOf(name);
  return index === -1 ? fallback : process.argv[index + 1];
}

const model = option("--model", process.env.XP_EVAL_MODEL || "gpt-5.6-luna");
const resultsPath = resolve(option("--results", defaultResults));
const codexBinary = process.env.CODEX_BIN || "codex";
const workDirectory = mkdtempSync(join(tmpdir(), "xp-planning-evals-"));
const evaluations = JSON.parse(readFileSync(join(repositoryRoot, "dev/evals/base-skills.json"), "utf8"));
const storySkill = readFileSync(
  join(repositoryRoot, "packages/xp-agent-workflow/.apm/skills/xp-plan-story/SKILL.md"),
  "utf8"
);

const skillDefinitions = ["xp-plan-feature", "xp-review-feature-plan"].map((name) => ({
  name,
  skill: readFileSync(join(repositoryRoot, `packages/xp-agent-workflow/.apm/skills/${name}/SKILL.md`), "utf8")
}));

function runCodex(label, prompt, schema) {
  const schemaPath = join(workDirectory, `${label}-schema.json`);
  const outputPath = join(workDirectory, `${label}-output.json`);
  writeFileSync(schemaPath, JSON.stringify(schema));

  const execution = spawnSync(codexBinary, [
    "exec",
    "--ignore-user-config",
    "--ignore-rules",
    "--ephemeral",
    "--skip-git-repo-check",
    "--sandbox",
    "read-only",
    "--model",
    model,
    "--output-schema",
    schemaPath,
    "--output-last-message",
    outputPath,
    "-"
  ], {
    cwd: workDirectory,
    input: prompt,
    encoding: "utf8",
    timeout: 600000,
    maxBuffer: 20 * 1024 * 1024
  });

  if (execution.status !== 0) {
    throw new Error(`${label} failed (${execution.status}): ${execution.stderr || execution.stdout}`);
  }

  return JSON.parse(readFileSync(outputPath, "utf8"));
}

const contentCases = evaluations.content_evals
  .filter((evaluation) => ["xp-plan-feature", "xp-review-feature-plan"].includes(evaluation.skill))
  .filter((evaluation) => evaluation.expected.some((criterion) =>
    /atomic task|numbered variant|generic behavior type/i.test(criterion)
  ))
  .map((evaluation, index) => ({
    id: `atomic-planning-${index + 1}`,
    skill: evaluation.skill,
    prompt: evaluation.prompt,
    expected: evaluation.expected
  }));

const responseSchema = {
  type: "object",
  additionalProperties: false,
  required: ["responses"],
  properties: {
    responses: {
      type: "array",
      items: {
        type: "object",
        additionalProperties: false,
        required: ["id", "response"],
        properties: {
          id: { type: "string" },
          response: { type: "string" }
        }
      }
    }
  }
};

const sharedContentPrompt = `Handle each independent XP planning request below. Do not use tools or invent repository facts. Return a concise, directly usable plan or review artifact for each ID, not advice about what a later artifact should contain. Explicitly demonstrate every applicable requirement using the exact facts provided by the request. Where a plan requires a RED observation, state the behavior-specific failure that the named RED action must observe before GREEN.\n\n${JSON.stringify(contentCases.map(({ id, skill, prompt }) => ({ id, requestedSkill: skill, prompt })), null, 2)}`;

const withoutSkill = runCodex(
  "content-without-skill",
  `You have no project-specific planning skill. Use only general XP and TDD judgment.\n\n${sharedContentPrompt}`,
  responseSchema
);

const withSkill = runCodex(
  "content-with-skill",
  `Apply the matching supplied skill and its story skill dependency exactly to every request.\n\n${skillDefinitions.map((item) => `<skill name="${item.name}">\n${item.skill}\n</skill>`).join("\n\n")}\n\n<skill name="xp-plan-story">\n${storySkill}\n</skill>\n\n${sharedContentPrompt}`,
  responseSchema
);

function responseMap(result) {
  return new Map(result.responses.map((item) => [item.id, item.response]));
}

const withoutMap = responseMap(withoutSkill);
const withMap = responseMap(withSkill);
for (const { id } of contentCases) {
  if (!withoutMap.has(id) || !withMap.has(id)) {
    throw new Error(`Content evaluation returned no response for ${id}`);
  }
}

const judgeSchema = {
  type: "object",
  additionalProperties: false,
  required: ["judgments"],
  properties: {
    judgments: {
      type: "array",
      items: {
        type: "object",
        additionalProperties: false,
        required: ["id", "candidateAMet", "candidateBMet", "reason"],
        properties: {
          id: { type: "string" },
          candidateAMet: { type: "array", items: { type: "boolean" } },
          candidateBMet: { type: "array", items: { type: "boolean" } },
          reason: { type: "string" }
        }
      }
    }
  }
};

const judgments = runCodex(
  "content-blind-judge",
  `Act as a strict blind evaluator. Candidate A and Candidate B are anonymous. Return one boolean per expected criterion in the same order. Mark true only when explicitly satisfied. Do not infer omitted details or use tools.\n\n${JSON.stringify(contentCases.map((item) => ({
    id: item.id,
    expected: item.expected,
    candidateA: withoutMap.get(item.id),
    candidateB: withMap.get(item.id)
  })), null, 2)}`,
  judgeSchema
);

const judgmentMap = new Map(judgments.judgments.map((item) => [item.id, item]));
const contentComparisons = skillDefinitions.map((definition) => {
  const cases = contentCases.filter((item) => item.skill === definition.name).map((item) => {
    const judgment = judgmentMap.get(item.id);
    if (!judgment || judgment.candidateAMet.length !== item.expected.length || judgment.candidateBMet.length !== item.expected.length) {
      throw new Error(`Judge returned incomplete criteria for ${item.id}`);
    }
    return {
      ...item,
      withoutSkillResponse: withoutMap.get(item.id),
      withSkillResponse: withMap.get(item.id),
      withoutSkillMet: judgment.candidateAMet,
      withSkillMet: judgment.candidateBMet,
      reason: judgment.reason
    };
  });
  const total = cases.reduce((sum, item) => sum + item.expected.length, 0);
  const withoutMet = cases.reduce((sum, item) => sum + item.withoutSkillMet.filter(Boolean).length, 0);
  const withMet = cases.reduce((sum, item) => sum + item.withSkillMet.filter(Boolean).length, 0);
  return {
    skill: definition.name,
    withSkillExecuted: true,
    withoutSkillExecuted: true,
    withoutSkillAverage: withoutMet / total,
    withSkillAverage: withMet / total,
    cases
  };
});

const triggerCases = ["train", "validation"].flatMap((split) =>
  evaluations.trigger_evals[split]
    .filter((evaluation) => ["xp-plan-feature", "xp-review-feature-plan"].includes(evaluation.skill))
    .map((evaluation, index) => ({ id: `${evaluation.skill}-${split}-${index + 1}`, split, ...evaluation }))
);

const triggerSchema = {
  type: "object",
  additionalProperties: false,
  required: ["decisions"],
  properties: {
    decisions: {
      type: "array",
      items: {
        type: "object",
        additionalProperties: false,
        required: ["id", "trigger", "reason"],
        properties: {
          id: { type: "string" },
          trigger: { type: "boolean" },
          reason: { type: "string" }
        }
      }
    }
  }
};

const triggerDecisions = runCodex(
  "trigger-classification",
  `Classify whether each named skill should activate for its prompt using only that skill's description. Apply boundaries strictly and do not use tools.\n\n${JSON.stringify({
    descriptions: skillDefinitions.map((item) => ({
      skill: item.name,
      description: item.skill.match(/^description:\s*(.*)$/m)?.[1]
    })),
    cases: triggerCases
  }, null, 2)}`,
  triggerSchema
);

const triggerMap = new Map(triggerDecisions.decisions.map((item) => [item.id, item]));
for (const { id } of triggerCases) {
  if (!triggerMap.has(id)) throw new Error(`Trigger evaluation returned no decision for ${id}`);
}

const triggerValidation = skillDefinitions.map((definition) => {
  const validation = triggerCases.filter((item) => item.skill === definition.name && item.split === "validation");
  const positives = validation.filter((item) => item.should_trigger);
  const nearMisses = validation.filter((item) => !item.should_trigger);
  const decisionFor = (item) => triggerMap.get(item.id).trigger === true;
  return {
    skill: definition.name,
    shouldTriggerRate: positives.filter(decisionFor).length / positives.length,
    nearMissTriggerRate: nearMisses.filter(decisionFor).length / nearMisses.length,
    cases: validation.map((item) => ({ ...item, actual: decisionFor(item), reason: triggerMap.get(item.id).reason }))
  };
});

const result = {
  kind: "xp-planning-comparative-evaluation",
  executedAt: new Date().toISOString(),
  command: `node dev/scripts/run-xp-planning-evals.mjs --model ${model}`,
  model,
  contentComparisons,
  triggerValidation
};

mkdirSync(dirname(resultsPath), { recursive: true });
writeFileSync(resultsPath, `${JSON.stringify(result, null, 2)}\n`);

const failedContent = contentComparisons.some((item) => item.withSkillAverage <= item.withoutSkillAverage);
const failedTriggers = triggerValidation.some((item) => item.shouldTriggerRate < 0.5 || item.nearMissTriggerRate >= 0.5);
console.log(JSON.stringify({
  resultsPath,
  contentComparisons: contentComparisons.map(({ skill, withSkillAverage, withoutSkillAverage }) => ({ skill, withSkillAverage, withoutSkillAverage })),
  triggerValidation
}, null, 2));
process.exit(failedContent || failedTriggers ? 1 : 0);
