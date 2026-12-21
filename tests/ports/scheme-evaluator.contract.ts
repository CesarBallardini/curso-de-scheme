// The contract every SchemeEvaluator + Stoppable adapter honours. The same
// suite runs against the in-memory fake (tests/support/mini-scheme.test.ts,
// fast), against runner.wasm under Node
// (tests/adapters/hoot-node/evaluator.hoot.test.ts) and against Racket
// (tests/adapters/racket-node/evaluator.racket.test.ts); the browser adapter
// shares the worker evaluator and is covered by the BDD features.

import { afterAll, describe, expect, it } from "vitest";
import type { SchemeEvaluator, Stoppable } from "../../src/ports/scheme-evaluator.ts";

export interface ContractSubject {
  readonly evaluator: SchemeEvaluator & Stoppable;
  readonly close?: () => Promise<void>;
}

export function evaluatorContract(name: string, create: () => ContractSubject): void {
  describe(`${name} honours the SchemeEvaluator contract`, () => {
    const subject = create();
    const scheme = subject.evaluator;
    afterAll(async () => {
      await subject.close?.();
    });

    it("gives one result per top-level form, with the written values", async () => {
      expect(await scheme.evaluate("(+ 1 2) (define x 4) x (+ x 1)")).toEqual({
        status: "ok",
        forms: [
          { values: ["3"], output: "" },
          { values: [], output: "" },
          { values: ["4"], output: "" },
          { values: ["5"], output: "" },
        ],
      });
    });

    it("stops at the first error and keeps the forms before it", async () => {
      const evaluation = await scheme.evaluate("(+ 1 2) (car '()) (+ 3 4)");
      expect(evaluation.status).toBe("error");
      if (evaluation.status !== "error") return;
      expect(evaluation.forms).toEqual([{ values: ["3"], output: "" }]);
      expect(evaluation.message).toContain("car");
    });

    it("reports an unbound variable in Spanish", async () => {
      const evaluation = await scheme.evaluate("indefinida");
      expect(evaluation).toMatchObject({ status: "error", message: "variable no definida: indefinida" });
    });

    it("reports a syntax error as an error", async () => {
      expect((await scheme.evaluate("(+ 1 2")).status).toBe("error");
    });

    it("starts every evaluation from a fresh environment", async () => {
      await scheme.evaluate("(define secreto 42)");
      expect(await scheme.evaluate("secreto")).toMatchObject({ status: "error" });
    });

    it("writes one test record per probar", async () => {
      const evaluation = await scheme.evaluate('(probar "suma" (+ 1 1) 2) (probar "mal" (+ 1 1) 3)');
      expect(evaluation.status).toBe("ok");
      if (evaluation.status !== "ok") return;
      expect(evaluation.forms.map((f) => f.output)).toEqual([
        "\u001c+\u001fsuma\u001f2\u001f2\u001d",
        "\u001c-\u001fmal\u001f2\u001f3\u001d",
      ]);
    });

    it("interrupts a run that exceeds its time limit, then works again", async () => {
      expect(await scheme.evaluate("(let loop () (loop))", { timeoutMs: 300 })).toEqual({
        status: "interrupted",
        reason: "timeout",
        detail: "0.3 s",
      });
      expect(await scheme.evaluate("(+ 1 2)")).toMatchObject({ status: "ok" });
    });

    it("stops a run on demand, then works again", async () => {
      const running = scheme.evaluate("(let loop () (loop))", { timeoutMs: 30_000 });
      setTimeout(() => {
        scheme.stop();
      }, 100);
      expect(await running).toEqual({ status: "interrupted", reason: "stopped", detail: "" });
      expect(await scheme.evaluate("(+ 1 2)")).toMatchObject({ status: "ok" });
    });
  });
}
