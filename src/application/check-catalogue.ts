// The catalogue of Part I: every row's file exists and some page uses it,
// and every source item located in Part I is accounted for. Coverage is
// reported for every chapter and enforced for those with a catalogue file.

import { accountedSources, parseCatalogue, type Catalogue } from "../core/catalog/catalogue.ts";
import { chapterCoverage, type ChapterCoverage } from "../core/catalog/coverage.ts";
import { parseInventory, parseL99 } from "../core/catalog/inventory.ts";
import { exampleIdOf, exerciseIdOf } from "../core/exercise/ids.ts";
import { directiveUses } from "../core/markdown/blocks.ts";
import { report, section, type CheckReport, type ReportSection } from "../core/report.ts";
import type { FileExistence, PageSource, PlanSource } from "../ports/sources.ts";

const FILE_DIRECTIVES = new Set(["ejercicio", "predecir", "solucion", "ejemplo"]);

export interface CatalogueSources {
  readonly plan: PlanSource;
  readonly pages: PageSource;
  readonly files: FileExistence;
}

function usedIds(pages: PageSource): Set<string> {
  return new Set(
    pages
      .pages("docs/")
      .flatMap((page) => directiveUses(page.text))
      .filter((use) => FILE_DIRECTIVES.has(use.name))
      .map((use) => use.argument.split(/\s+/)[0] ?? ""),
  );
}

function rowProblems(catalogue: Catalogue, files: FileExistence, used: ReadonlySet<string>): string[] {
  return catalogue.rows.flatMap((row) => {
    const where = `line ${String(row.line)} (${row.id})`;
    if (row.archivo === "" || row.archivo === "—") return [`${where}: no file`];
    if (!files.exists(row.archivo)) return [`${where}: ${row.archivo} does not exist`];
    const name = row.archivo.split("/").pop() ?? "";
    const id = exerciseIdOf(name) ?? exampleIdOf(name);
    if (id === null || !used.has(id)) {
      return [`${where}: no page uses ${row.archivo} (::: ejercicio, ::: predecir or ::: ejemplo ${id ?? "?"})`];
    }
    return [];
  });
}

function coverageSection(chapter: ChapterCoverage): ReportSection {
  const label = `capitulo-${String(chapter.chapter).padStart(2, "0")}`;
  const covered = chapter.located - chapter.uncovered.length;
  const line = `${String(covered)} of ${String(chapter.located)} Part I source items in the catalogue`;
  if (!chapter.enforced) return section(label, [], [`${line} (no catalogue file yet: not enforced)`]);
  const missing = chapter.uncovered.map((id) => `source ${id} is in no catalogue row nor "fuera" table`);
  return section(label, missing, [line]);
}

export function checkCatalogue(sources: CatalogueSources): CheckReport {
  const catalogues = sources.plan.catalogues().map((file) => ({ file, catalogue: parseCatalogue(file.text) }));
  const used = usedIds(sources.pages);
  const accounted = new Set(catalogues.flatMap(({ catalogue }) => [...accountedSources(catalogue)]));
  const l99 = sources.plan.l99();
  const items = [
    ...sources.plan.inventories().flatMap((file) => parseInventory(file.text)),
    ...(l99 === null ? [] : parseL99(l99.text)),
  ];
  const chapters = new Set(catalogues.map(({ file }) => file.chapter));
  const sections: ReportSection[] = [
    ...catalogues.map(({ file, catalogue }) =>
      section(file.path, rowProblems(catalogue, sources.files, used), [`${String(catalogue.rows.length)} rows`]),
    ),
    ...chapterCoverage(items, accounted, chapters).map(coverageSection),
  ];
  return report(
    "catalogo",
    sections,
    `${String(catalogues.length)} catalogue files, ${String(items.length)} source items`,
  );
}
