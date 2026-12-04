// make ejercicios [e=capitulo-01]: every solution passes its tests (at least 3).
import { runExercises } from "../../application/run-exercises.ts";
import { FileSystemRepository } from "../fs/repository.ts";
import { createHootNodeEvaluator } from "../hoot-node/evaluator.ts";
import { main } from "./main.ts";

await main(async ({ filter }) => {
  const evaluator = createHootNodeEvaluator();
  try {
    return await runExercises(new FileSystemRepository(process.cwd()), evaluator, filter);
  } finally {
    await evaluator.close();
  }
});
