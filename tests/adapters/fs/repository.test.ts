// The source ports' contract, against the files on disk and against the
// in-memory fake loaded with the same files.

import { readdirSync, readFileSync, statSync } from "node:fs";
import { join, relative, sep } from "node:path";
import { fileURLToPath } from "node:url";
import { FileSystemRepository } from "../../../src/adapters/fs/repository.ts";
import { MemorySources } from "../../support/memory-sources.ts";
import { sourcesContract } from "../../ports/sources.contract.ts";

const fixture = (name: string): string => fileURLToPath(new URL(`../../fixtures/${name}`, import.meta.url));

/** Every file under `root`, by its path relative to it. */
function filesUnder(root: string): Record<string, string> {
  const files: Record<string, string> = {};
  const walk = (dir: string): void => {
    for (const name of readdirSync(dir)) {
      const path = join(dir, name);
      if (statSync(path).isDirectory()) walk(path);
      else files[relative(root, path).split(sep).join("/")] = readFileSync(path, "utf8");
    }
  };
  walk(root);
  return files;
}

sourcesContract("FileSystemRepository", (name) => new FileSystemRepository(fixture(name)));
sourcesContract("MemorySources", (name) => new MemorySources(filesUnder(fixture(name))));
