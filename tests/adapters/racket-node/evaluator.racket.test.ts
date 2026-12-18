// The real adapter: racket/runner.rkt as a child process (make unit-racket).

import { createRacketNodeEvaluator } from "../../../src/adapters/racket-node/evaluator.ts";
import { evaluatorContract } from "../../ports/scheme-evaluator.contract.ts";

evaluatorContract("Racket 9.0 (R5RS) as a child process", () => {
  const evaluator = createRacketNodeEvaluator();
  return { evaluator, close: () => evaluator.close() };
});
