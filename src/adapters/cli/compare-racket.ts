// make racket [e=capitulo-01]: every example and exercise, in Hoot and in
// Racket 9.0 with R5RS, against the registry plan/desvios-r5rs.md.
import { compareImplementations } from "../../application/compare-implementations.ts";
import { FileSystemRepository } from "../fs/repository.ts";
import { createHootNodeEvaluator } from "../hoot-node/evaluator.ts";
import { createRacketNodeEvaluator } from "../racket-node/evaluator.ts";
import { main } from "./main.ts";

await main(async ({ filter }) => {
  const hoot = createHootNodeEvaluator();
  const racket = createRacketNodeEvaluator();
  try {
    return await compareImplementations(new FileSystemRepository(process.cwd()), { hoot, racket }, filter);
  } finally {
    await Promise.all([hoot.close(), racket.close()]);
  }
});
