// The contract of the source ports (src/ports/sources.ts). The same suite runs
// against the files on disk (FileSystemRepository) and against the in-memory
// MemorySources the application tests use, both over tests/fixtures/repo, so
// that the fake cannot drift from the real adapter.

import { describe, expect, it } from "vitest";
import type { ExampleSource, ExerciseSource, FileExistence, PageSource, PlanSource } from "../../src/ports/sources.ts";

export type Sources = ExerciseSource & ExampleSource & PageSource & PlanSource & FileExistence;

/**
 * @param open the subject over one of the fixture trees: "repo" (tests/fixtures/repo,
 *   with its decoys) or "purity" (a tree with none of the course's folders)
 */
export function sourcesContract(name: string, open: (fixture: "repo" | "purity") => Sources): void {
  const paths = (files: readonly { path: string }[]): string[] => files.map((f) => f.path);

  describe(`${name} honours the source ports' contract`, () => {
    const repo = open("repo");

    it("lists exercises and examples, sorted, with a filter", () => {
      expect(paths(repo.exercises())).toEqual([
        "ejercicios/capitulo-01/1-1-01-doble.scm",
        "ejercicios/capitulo-01/1-1-02-falla.scm",
        "ejercicios/capitulo-01/1-1-03-pocas.scm",
        "ejercicios/capitulo-01/1-1-04-sin-pruebas.scm",
        "ejercicios/capitulo-01/1-1-06-alternativas.scm",
      ]);
      expect(paths(repo.examples("1-2"))).toEqual(["ejemplos/capitulo-01/1-2-mal.scm"]);
      expect(paths(repo.examples("capitulo-09"))).toEqual([]);
    });

    it("finds an exercise or an example by id", () => {
      expect(repo.exercise("1-1-01")?.text).toContain("(define (doble n)");
      expect(repo.exercise("1-1-99")).toBeNull();
      expect(repo.exercise("9-1-01")).toBeNull();
      expect(repo.example("1-2-mal")?.path).toBe("ejemplos/capitulo-01/1-2-mal.scm");
      expect(repo.example("1-9-nada")).toBeNull();
    });

    it("lists pages under a prefix", () => {
      expect(paths(repo.pages())).toEqual(["docs/parte-1/capitulo-01/index.md"]);
      expect(paths(repo.pages("docs/parte-2/"))).toEqual([]);
    });

    it("reads the plan: catalogues with their chapter, inventories, L-99 and the deviations", () => {
      expect(repo.catalogues().map((c) => [c.path, c.chapter])).toEqual([["plan/catalogo-parte-1/capitulo-01.md", 1]]);
      expect(paths(repo.inventories())).toEqual(["plan/banco-de-ejercicios/prueba.md"]);
      expect(repo.l99()?.path).toBe("plan/l-99.md");
      expect(repo.deviations()?.text).toContain("| `mayusculas` |");
    });

    it("tells whether a file exists", () => {
      expect(repo.exists("plan/l-99.md")).toBe(true);
      expect(repo.exists("plan/nada.md")).toBe(false);
    });

    it("returns nothing for a tree without the course's folders", () => {
      const empty = open("purity");
      expect(empty.exercises()).toEqual([]);
      expect(empty.examples()).toEqual([]);
      expect(empty.pages()).toEqual([]);
      expect(empty.catalogues()).toEqual([]);
      expect(empty.inventories()).toEqual([]);
      expect(empty.l99()).toBeNull();
      expect(empty.deviations()).toBeNull();
    });

    describe("over the decoys of the fixture", () => {
      it("lists only .scm files as exercises and examples", () => {
        expect(repo.exercises().every((f) => f.path.endsWith(".scm"))).toBe(true);
        expect(repo.examples().every((f) => f.path.endsWith(".scm"))).toBe(true);
        expect(repo.exercise("1-1-05")).toBeNull();
      });

      it("lists only the .md pages under docs/, skipping .vitepress, public and node_modules", () => {
        expect(paths(repo.pages())).toEqual(["docs/parte-1/capitulo-01/index.md"]);
      });

      it("takes only capitulo-NN.md as catalogues and .md files as inventories", () => {
        expect(repo.catalogues().map((c) => c.path)).toEqual(["plan/catalogo-parte-1/capitulo-01.md"]);
        expect(paths(repo.inventories())).toEqual(["plan/banco-de-ejercicios/prueba.md"]);
      });
    });
  });
}
