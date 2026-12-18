// The R5RS lists of src/core/checks/r5rs.ts checked against the runtime: a
// misspelt name would let a student's mistake through make parte-1, so every
// procedure the list names must be one runner.wasm defines (save the few
// R5RS procedures Hoot leaves out), and every keyword must be syntax.

import { afterAll, describe, expect, it } from "vitest";
import { createHootNodeEvaluator } from "../../../src/adapters/hoot-node/evaluator.ts";
import { R5RS_PROCEDURES, R5RS_SYNTAX } from "../../../src/core/checks/r5rs.ts";

const scheme = createHootNodeEvaluator();
afterAll(() => scheme.close());

/** R5RS procedures Hoot 0.9.0 does not define (files, environments, transcripts). */
const ABSENT_FROM_HOOT = ["scheme-report-environment", "null-environment", "transcript-on", "transcript-off"];

describe("the R5RS lists", () => {
  it("name procedures that runner.wasm defines", async () => {
    const missing: string[] = [];
    for (const name of R5RS_PROCEDURES) {
      const evaluation = await scheme.evaluate(`(procedure? ${name})`);
      const value = evaluation.status === "ok" ? evaluation.forms[0]?.values[0] : undefined;
      if (value !== "#t") missing.push(name);
    }
    expect(missing).toEqual(ABSENT_FROM_HOOT);
  });

  it("name keywords that are syntax, not variables", async () => {
    const variables: string[] = [];
    for (const name of R5RS_SYNTAX.filter((n) => !["else", "=>", "unquote", "unquote-splicing", "..."].includes(n))) {
      const evaluation = await scheme.evaluate(name);
      if (evaluation.status === "ok") variables.push(name);
    }
    expect(variables).toEqual([]);
  });
});
