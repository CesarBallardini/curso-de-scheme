// make parte-1: Part I code uses only R5RS, its own definitions and the course library.
import { checkRules } from "../../application/check-rules.ts";
import { R5RS_RULES } from "../../core/checks/r5rs.ts";
import { FileSystemRepository } from "../fs/repository.ts";
import { main } from "./main.ts";

await main(({ filter }) => {
  const files = new FileSystemRepository(process.cwd());
  return checkRules("parte-1", R5RS_RULES, { exercises: files, examples: files, pages: files }, filter);
});
