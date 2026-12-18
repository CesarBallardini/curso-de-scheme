// The real adapter: runner.wasm in a Node worker thread (make unit-hoot).

import { createHootNodeEvaluator } from "../../../src/adapters/hoot-node/evaluator.ts";
import { evaluatorContract } from "../../ports/scheme-evaluator.contract.ts";

evaluatorContract("runner.wasm under Node", () => {
  const evaluator = createHootNodeEvaluator();
  return { evaluator, close: () => evaluator.close() };
});
