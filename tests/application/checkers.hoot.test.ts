// The checkers that evaluate Scheme bite with the real runner.wasm too.

import { fileURLToPath } from "node:url";
import { afterAll, describe, expect, it } from "vitest";
import { FileSystemRepository } from "../../src/adapters/fs/repository.ts";
import { createHootNodeEvaluator } from "../../src/adapters/hoot-node/evaluator.ts";
import { runExamples } from "../../src/application/run-examples.ts";
import { runExercises } from "../../src/application/run-exercises.ts";
import type { CheckReport } from "../../src/core/report.ts";

const repo = new FileSystemRepository(fileURLToPath(new URL("../fixtures/repo", import.meta.url)));
const scheme = createHootNodeEvaluator();
afterAll(() => scheme.close());

const failing = (report: CheckReport): string[] =>
  report.sections.filter((s) => s.problems.length > 0).map((s) => s.label.split("/").pop() ?? "");

describe("with runner.wasm", () => {
  it("run-examples fails on a wrong ⇒ and on unexpected or missing errors", async () => {
    expect(failing(await runExamples(repo, scheme))).toEqual([
      "1-2-mal.scm",
      "1-3-error-inesperado.scm",
      "1-4-no-falla.scm",
    ]);
  });

  it("run-exercises fails on a broken solution or alternative, too few tests or a missing section", async () => {
    const report = await runExercises(repo, scheme);
    expect(failing(report)).toEqual([
      "1-1-02-falla.scm",
      "1-1-03-pocas.scm",
      "1-1-04-sin-pruebas.scm",
      "1-1-06-alternativas.scm",
    ]);
    expect(report.sections.find((s) => s.label.endsWith("1-1-06-alternativas.scm"))?.problems).toEqual([
      "alternativa rota: ✘ uno: se obtuvo 3, se esperaba 2",
      "alternativa rota: ✘ dos: se obtuvo 6, se esperaba 4",
    ]);
  });
});
