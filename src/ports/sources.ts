// Read-only access to the course's files, one small port per kind of file.
// Paths are relative to the repository root, with forward slashes.

export interface SourceFile {
  readonly path: string;
  readonly text: string;
}

export interface ExerciseSource {
  /** Exercise files whose path contains `filter` (all when omitted). */
  exercises(filter?: string): readonly SourceFile[];
  exercise(id: string): SourceFile | null;
}

export interface ExampleSource {
  examples(filter?: string): readonly SourceFile[];
  example(id: string): SourceFile | null;
}

export interface PageSource {
  /** Markdown pages under docs/ whose path starts with `prefix`. */
  pages(prefix?: string): readonly SourceFile[];
}

export interface CatalogueFile extends SourceFile {
  readonly chapter: number;
}

export interface PlanSource {
  catalogues(): readonly CatalogueFile[];
  /** The exercise inventories (plan/banco-de-ejercicios/*.md). */
  inventories(): readonly SourceFile[];
  /** plan/l-99.md, or null. */
  l99(): SourceFile | null;
  /** plan/desvios-r5rs.md, the registry of deviations from R5RS, or null. */
  deviations(): SourceFile | null;
}

export interface FileExistence {
  exists(path: string): boolean;
}
