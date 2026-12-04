// make pureza: Part I code has no side effects, no mutation, one-expression bodies.
import { checkRules } from "../../application/check-rules.ts";
import { PURITY_RULES } from "../../core/checks/purity-rules.ts";
import { FileSystemRepository } from "../fs/repository.ts";
import { main } from "./main.ts";

await main(({ filter }) => {
  const files = new FileSystemRepository(process.cwd());
  return checkRules("pureza", PURITY_RULES, { exercises: files, examples: files, pages: files }, filter);
});
