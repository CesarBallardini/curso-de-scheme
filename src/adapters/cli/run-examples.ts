// make ejemplos [e=capitulo-01]: every `; ⇒` of ejemplos/ holds.
import { runExamples } from "../../application/run-examples.ts";
import { FileSystemRepository } from "../fs/repository.ts";
import { createHootNodeEvaluator } from "../hoot-node/evaluator.ts";
import { main } from "./main.ts";

await main(async ({ filter }) => {
  const evaluator = createHootNodeEvaluator();
  try {
    return await runExamples(new FileSystemRepository(process.cwd()), evaluator, filter);
  } finally {
    await evaluator.close();
  }
});
