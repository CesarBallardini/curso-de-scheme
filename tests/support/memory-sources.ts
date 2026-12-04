// In-memory implementations of the source ports, built from a map of
// repository paths to file contents.

import { chapterDirOf } from "../../src/core/exercise/ids.ts";
import type {
  CatalogueFile,
  ExampleSource,
  ExerciseSource,
  FileExistence,
  PageSource,
  PlanSource,
  SourceFile,
} from "../../src/ports/sources.ts";

export class MemorySources implements ExerciseSource, ExampleSource, PageSource, PlanSource, FileExistence {
  private readonly files: ReadonlyMap<string, string>;

  constructor(files: Record<string, string>) {
    this.files = new Map(Object.entries(files));
  }

  exercises(filter?: string): SourceFile[] {
    return this.under("ejercicios/", ".scm", filter);
  }

  exercise(id: string): SourceFile | null {
    return this.under(`ejercicios/${chapterDirOf(id)}/${id}-`, ".scm")[0] ?? null;
  }

  examples(filter?: string): SourceFile[] {
    return this.under("ejemplos/", ".scm", filter);
  }

  example(id: string): SourceFile | null {
    return this.under(`ejemplos/${chapterDirOf(id)}/${id}.scm`, ".scm")[0] ?? null;
  }

  pages(prefix = "docs/"): SourceFile[] {
    return this.under(prefix, ".md");
  }

  catalogues(): CatalogueFile[] {
    return this.under("plan/catalogo-parte-1/", ".md").map((file) => ({
      ...file,
      chapter: Number(/capitulo-(\d+)\.md$/.exec(file.path)?.[1]),
    }));
  }

  inventories(): SourceFile[] {
    return this.under("plan/banco-de-ejercicios/", ".md");
  }

  l99(): SourceFile | null {
    return this.under("plan/l-99.md", ".md")[0] ?? null;
  }

  deviations(): SourceFile | null {
    return this.under("plan/desvios-r5rs.md", ".md")[0] ?? null;
  }

  exists(path: string): boolean {
    return this.files.has(path);
  }

  private under(prefix: string, ext: string, filter?: string): SourceFile[] {
    return [...this.files.entries()]
      .filter(([path]) => path.startsWith(prefix) && path.endsWith(ext))
      .filter(([path]) => filter === undefined || path.includes(filter))
      .sort(([a], [b]) => a.localeCompare(b))
      .map(([path, text]) => ({ path, text }));
  }
}
