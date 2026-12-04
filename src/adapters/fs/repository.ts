// The course's files on disk, behind the source ports. Paths in and out are
// relative to the repository root, with forward slashes.

import { existsSync, readdirSync, readFileSync, statSync } from "node:fs";
import { join, relative, sep } from "node:path";
import { chapterDirOf } from "../../core/exercise/ids.ts";
import type {
  CatalogueFile,
  ExampleSource,
  ExerciseSource,
  FileExistence,
  PageSource,
  PlanSource,
  SourceFile,
} from "../../ports/sources.ts";

const CATALOGUE = /^capitulo-(\d+)\.md$/;

export class FileSystemRepository implements ExerciseSource, ExampleSource, PageSource, PlanSource, FileExistence {
  private readonly root: string;

  constructor(root: string) {
    this.root = root;
  }

  exercises(filter?: string): SourceFile[] {
    return this.tree("ejercicios", ".scm", filter);
  }

  exercise(id: string): SourceFile | null {
    return this.byPrefix("ejercicios", id);
  }

  examples(filter?: string): SourceFile[] {
    return this.tree("ejemplos", ".scm", filter);
  }

  example(id: string): SourceFile | null {
    const path = `ejemplos/${chapterDirOf(id)}/${id}.scm`;
    return this.exists(path) ? this.read(path) : null;
  }

  pages(prefix = "docs/"): SourceFile[] {
    return this.tree("docs", ".md").filter((file) => file.path.startsWith(prefix));
  }

  catalogues(): CatalogueFile[] {
    return this.list("plan/catalogo-parte-1").flatMap((name) => {
      const match = CATALOGUE.exec(name);
      return match === null ? [] : [{ ...this.read(`plan/catalogo-parte-1/${name}`), chapter: Number(match[1]) }];
    });
  }

  inventories(): SourceFile[] {
    return this.tree("plan/banco-de-ejercicios", ".md");
  }

  l99(): SourceFile | null {
    return this.exists("plan/l-99.md") ? this.read("plan/l-99.md") : null;
  }

  deviations(): SourceFile | null {
    return this.exists("plan/desvios-r5rs.md") ? this.read("plan/desvios-r5rs.md") : null;
  }

  exists(path: string): boolean {
    return existsSync(join(this.root, path));
  }

  private read(path: string): SourceFile {
    return { path, text: readFileSync(join(this.root, path), "utf8") };
  }

  private list(dir: string): string[] {
    return this.exists(dir) ? readdirSync(join(this.root, dir)).sort() : [];
  }

  /** Files under `dir` with extension `ext`, sorted, skipping build output. */
  private tree(dir: string, ext: string, filter?: string): SourceFile[] {
    const found: string[] = [];
    const walk = (absolute: string): void => {
      for (const name of readdirSync(absolute).sort()) {
        if (name === "node_modules" || name === ".vitepress" || name === "public") continue;
        const child = join(absolute, name);
        if (statSync(child).isDirectory()) walk(child);
        else if (name.endsWith(ext)) found.push(relative(this.root, child).split(sep).join("/"));
      }
    };
    if (this.exists(dir)) walk(join(this.root, dir));
    return found.filter((path) => filter === undefined || path.includes(filter)).map((path) => this.read(path));
  }

  private byPrefix(dir: string, id: string): SourceFile | null {
    const chapter = `${dir}/${chapterDirOf(id)}`;
    const name = this.list(chapter).find((n) => n.startsWith(`${id}-`) && n.endsWith(".scm"));
    return name === undefined ? null : this.read(`${chapter}/${name}`);
  }
}
