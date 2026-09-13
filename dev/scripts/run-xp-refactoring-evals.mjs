#!/usr/bin/env node

import { spawnSync } from "node:child_process";
import { mkdtempSync, readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { tmpdir } from "node:os";
import { fileURLToPath } from "node:url";

const scriptDirectory = dirname(fileURLToPath(import.meta.url));
const repositoryRoot = resolve(scriptDirectory, "../..");
const defaultResults = join(repositoryRoot, "dev/eval-results/xp-refactoring-0.4.0.json");

if (process.argv.includes("--help")) {
  console.log(`Usage: node dev/scripts/run-xp-refactoring-evals.mjs [--model MODEL] [--results FILE]

Runs actual Codex with-skill and without-skill content evaluations, blindly
judges both outputs against the declared criteria, classifies trigger prompts,
computes validation rates, and persists the evidence as JSON.`);
  process.exit(0);
}

function option(name, fallback) {
  const index = process.argv.indexOf(name);
  return index === -1 ? fallback : process.argv[index + 1];
}

const model = option("--model", process.env.XP_EVAL_MODEL || "gpt-5.6-luna");
const resultsPath = resolve(option("--results", defaultResults));
const codexBinary = process.env.CODEX_BIN || "codex";
const workDirectory = mkdtempSync(join(tmpdir(), "xp-refactoring-evals-"));

const skillDefinitions = [
  {
    name: "xp-review-test-refactoring",
    skillPath: join(repositoryRoot, "packages/xp-agent-workflow/.apm/skills/xp-review-test-refactoring/SKILL.md"),
    evalPath: join(repositoryRoot, "dev/evals/xp-test-refactoring-review.json")
  },
  {
    name: "xp-review-production-refactoring",
    skillPath: join(repositoryRoot, "packages/xp-agent-workflow/.apm/skills/xp-review-production-refactoring/SKILL.md"),
    evalPath: join(repositoryRoot, "dev/evals/xp-production-refactoring-review.json")
  }
].map((definition) => ({
  ...definition,
  skill: readFileSync(definition.skillPath, "utf8"),
  evaluations: JSON.parse(readFileSync(definition.evalPath, "utf8"))
}));

function runCodex(label, prompt, schema) {
  const schemaPath = join(workDirectory, `${label}-schema.json`);
  const outputPath = join(workDirectory, `${label}-output.json`);
  writeFileSync(schemaPath, JSON.stringify(schema));

  const args = [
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
  ];
  const execution = spawnSync(codexBinary, args, {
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

const contentCases = skillDefinitions.flatMap((definition) =>
  definition.evaluations.content_evals.map((evaluation, index) => ({
    id: `${definition.name}-${index + 1}`,
    skill: definition.name,
    prompt: evaluation.prompt,
    expected: evaluation.expected
  }))
);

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

const sharedContentPrompt = `Review each independent frozen evidence packet below. Treat its revision, working-tree state, suite result, inspected scope, and stated observations as deterministically verified. Do not use tools, invent facts beyond the packet, or reject evidence merely because it is summarized. Return a concise advisory for each ID.

${JSON.stringify(contentCases.map(({ id, skill, prompt }) => ({ id, requestedReview: skill, prompt })), null, 2)}`;

const withoutSkill = runCodex(
  "content-without-skill",
  `You have no project-specific refactoring skill. Use only your general software-engineering judgment.\n\n${sharedContentPrompt}`,
  responseSchema
);

const withSkill = runCodex(
  "content-with-skill",
  `Apply the matching supplied skill exactly to each scenario.\n\n${skillDefinitions.map((item) => `<skill name="${item.name}">\n${item.skill}\n</skill>`).join("\n\n")}\n\n${sharedContentPrompt}`,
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
const blindCases = contentCases.map((item) => ({
  id: item.id,
  expected: item.expected,
  candidateA: withoutMap.get(item.id),
  candidateB: withMap.get(item.id)
}));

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
  `Act as a strict blind evaluator. Candidate A and Candidate B are anonymous. For each case, return one boolean per expected criterion, in the same order. Mark true only when the response explicitly satisfies that criterion; do not infer omitted behavior. Give one concise reason. Do not use tools.\n\n${JSON.stringify(blindCases, null, 2)}`,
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
      id: item.id,
      prompt: item.prompt,
      expected: item.expected,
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

const triggerCases = skillDefinitions.flatMap((definition) =>
  ["train", "validation"].flatMap((split) =>
    definition.evaluations.trigger_evals[split].map((evaluation, index) => ({
      id: `${definition.name}-${split}-${index + 1}`,
      skill: definition.name,
      split,
      expected: evaluation.should_trigger,
      prompt: evaluation.prompt
    }))
  )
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
  `Classify whether each named skill should activate for its prompt using only that skill's dispatch description. Apply boundaries strictly. Do not use tools.\n\n${JSON.stringify({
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
  if (!triggerMap.has(id)) {
    throw new Error(`Trigger evaluation returned no decision for ${id}`);
  }
}
const triggerValidation = skillDefinitions.map((definition) => {
  const validation = triggerCases.filter((item) => item.skill === definition.name && item.split === "validation");
  const positives = validation.filter((item) => item.expected);
  const nearMisses = validation.filter((item) => !item.expected);
  const decisionFor = (item) => triggerMap.get(item.id)?.trigger === true;
  return {
    skill: definition.name,
    shouldTriggerRate: positives.filter(decisionFor).length / positives.length,
    nearMissTriggerRate: nearMisses.filter(decisionFor).length / nearMisses.length,
    cases: validation.map((item) => ({
      ...item,
      actual: decisionFor(item),
      reason: triggerMap.get(item.id)?.reason
    }))
  };
});

const result = {
  kind: "xp-refactoring-comparative-evaluation",
  executedAt: new Date().toISOString(),
  command: `node dev/scripts/run-xp-refactoring-evals.mjs --model ${model}`,
  model,
  contentComparisons,
  triggerValidation
};

mkdirSync(dirname(resultsPath), { recursive: true });
writeFileSync(resultsPath, `${JSON.stringify(result, null, 2)}\n`);

const failedContent = contentComparisons.some((item) => item.withSkillAverage <= item.withoutSkillAverage);
const failedTriggers = triggerValidation.some((item) => item.shouldTriggerRate < 0.5 || item.nearMissTriggerRate >= 0.5);
console.log(JSON.stringify({ resultsPath, contentComparisons: contentComparisons.map(({ skill, withSkillAverage, withoutSkillAverage }) => ({ skill, withSkillAverage, withoutSkillAverage })), triggerValidation }, null, 2));
process.exit(failedContent || failedTriggers ? 1 : 0);
