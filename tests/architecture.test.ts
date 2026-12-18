// The hexagonal dependency rule bites: the boundary rules of
// eslint.boundaries.ts (part of eslint.config.ts) reject an outward import.

import { ESLint } from "eslint";
import tseslint from "typescript-eslint";
import { describe, expect, it } from "vitest";
import { boundaries } from "../eslint.boundaries.ts";

const eslint = new ESLint({
  overrideConfigFile: true,
  overrideConfig: [{ files: ["**/*.ts"], languageOptions: { parser: tseslint.parser } }, ...boundaries],
});

async function messages(code: string, filePath: string): Promise<string[]> {
  const [result] = await eslint.lintText(code, { filePath });
  return (result?.messages ?? []).map((m) => m.message);
}

// The first lint loads the parser and the boundaries plugin: 6.3 s under
// make pr-check's parallel load (2026-12-18), past Vitest's 5 s default.
describe("the dependency rule", { timeout: 30_000 }, () => {
  it.each([
    ["src/core/x.ts", 'import { a } from "../ports/sources.ts";', "The core depends on nothing outward."],
    ["src/core/x.ts", 'import { a } from "../../adapters/fs/repository.ts";', "The core depends on nothing outward."],
    ["src/core/x.ts", 'import { readFileSync } from "node:fs";', "Only adapters may use Node's modules."],
    ["src/core/x.ts", 'import MarkdownIt from "markdown-it";', "Only adapters may use a framework or library."],
    ["src/ports/x.ts", 'import { a } from "../application/run-examples.ts";', "Ports depend only on the core."],
    [
      "src/application/x.ts",
      'import { a } from "../adapters/fs/repository.ts";',
      "Application services depend only on the core and the ports.",
    ],
    ["src/application/x.ts", 'import { ref } from "vue";', "Only adapters may use a framework or library."],
  ])("rejects in %s: %s", async (file, code, message) => {
    expect(await messages(code, file)).toEqual([expect.stringContaining(message)]);
  });

  it.each([
    ["src/core/x.ts", 'import { a } from "./reader.ts";'],
    ["src/ports/x.ts", 'import type { Evaluation } from "../core/results/evaluation.ts";'],
    ["src/application/x.ts", 'import type { SchemeEvaluator } from "../ports/scheme-evaluator.ts";'],
    ["src/adapters/x.ts", 'import { readFileSync } from "node:fs";\nimport { a } from "../application/x.ts";'],
  ])("accepts in %s: %s", async (file, code) => {
    expect(await messages(code, file)).toEqual([]);
  });
});
