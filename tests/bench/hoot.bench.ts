// runner.wasm under Node (src/adapters/hoot-node): what a student waits for.
// The runtime spike measured, for comparison: cold start 0.7-1.3 s, about
// 50 ms per run in the browser, 2-5 ms per fresh module, about 1.4 s for a
// 10^6-step loop (spikes/hoot/README.md).

import { readFileSync } from "node:fs";
import { afterAll, beforeAll, test } from "vitest";
import { FileSystemRepository } from "../../src/adapters/fs/repository.ts";
import { createHootNodeEvaluator } from "../../src/adapters/hoot-node/evaluator.ts";
import { runExamples } from "../../src/application/run-examples.ts";
import { runExercises } from "../../src/application/run-exercises.ts";
import { verifyExercise } from "../../src/application/verify-exercise.ts";
import { parseExerciseFile } from "../../src/core/exercise/exercise-file.ts";
import { measure } from "./measure.ts";

const root = new URL("../..", import.meta.url);
const repo = new FileSystemRepository(root.pathname);
const scheme = createHootNodeEvaluator({ defaultTimeoutMs: 120_000 });
const exercise = parseExerciseFile(
  readFileSync(new URL("ejercicios/capitulo-01/1-5-01-area-circulo.scm", root), "utf8"),
  "1-5-01",
);
const few = { iterations: 5, time: 0, warmupIterations: 1, warmupTime: 0 };
const many = { iterations: 50, time: 0, warmupIterations: 5, warmupTime: 0 };

beforeAll(async () => {
  await scheme.evaluate("1");
});
afterAll(() => scheme.close());

test("cold start", async ({ bench }) => {
  await measure(
    bench,
    "hoot cold start (worker, runner.wasm, prelude, first run)",
    async () => {
      const cold = createHootNodeEvaluator();
      await cold.evaluate("1");
      await cold.close();
    },
    { iterations: 5, time: 0, warmupIterations: 0, warmupTime: 0 },
  );
});

test("fresh environment per run", async ({ bench }) => {
  await measure(bench, "hoot run of 1 (fresh environment)", () => scheme.evaluate("1"), many);
});

test("typical example", async ({ bench }) => {
  await measure(bench, "hoot example 1-1-hola (run-examples)", () => runExamples(repo, scheme, "1-1-hola"), many);
});

test("typical exercise", async ({ bench }) => {
  await measure(
    bench,
    "hoot Verificar of exercise 1-5-01",
    () => verifyExercise(scheme, exercise.solucion, exercise.pruebas),
    many,
  );
});

test("deep recursion", async ({ bench }) => {
  await measure(
    bench,
    "hoot (suma 100000), non-tail",
    () => scheme.evaluate("(define (suma n) (if (= n 0) 0 (+ n (suma (- n 1))))) (suma 100000)"),
    few,
  );
});

test("tail loop", async ({ bench }) => {
  await measure(
    bench,
    "hoot tail loop of 10^6 steps",
    () => scheme.evaluate("(let loop ((i 0)) (if (< i 1000000) (loop (+ i 1)) i))"),
    few,
  );
});

test("corpus", async ({ bench }) => {
  await measure(
    bench,
    "hoot corpus pass (every example and exercise)",
    async () => {
      await runExamples(repo, scheme);
      await runExercises(repo, scheme);
    },
    few,
  );
});
