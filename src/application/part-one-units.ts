// The Scheme of Part I that the static checks read: exercise and example
// files of chapters 1 to 10 (every section, the solucion and each alternativa
// included, since a file is read whole), and the ```scheme blocks of docs/parte-1/
// (except those inside a `::: contraejemplo` container). A ```scheme sin-ejecutar
// block is read too, marked as not runnable for the rules that allow it.
// The rows of an exercise's tables are read by what they are:
// - a classification is never run, so it is read as a ```scheme sin-ejecutar block;
// - a row whose expected value is `error` runs and fails on purpose, often on
//   an undefined name: only the undefined-name rule skips it;
// - a row marked `; contraejemplo` is a trap the rules forbid on purpose
//   (`(cond (> 2 5) 1 2)`): it is left out, like a `::: contraejemplo` block.
// Every other row, the context and the answers of «escribir» rows are Part I
// code. Each kind is a unit of its own, with blank lines keeping the numbering.

import type { SchemeUnit } from "../core/checks/apply-rules.ts";
import { codeBlocks } from "../core/markdown/blocks.ts";
import { readAnswer } from "../core/predict/answer.ts";
import { parseCourseExercise } from "../core/predict/course-exercise.ts";
import type { PredictFile } from "../core/predict/predict-file.ts";
import type { ExampleSource, ExerciseSource, PageSource, SourceFile } from "../ports/sources.ts";

const PART_ONE_FILE = /(^|\/)capitulo-(0[1-9]|10)\//;

export interface PartOneSources {
  readonly exercises: ExerciseSource;
  readonly examples: ExampleSource;
  readonly pages: PageSource;
}

function tablesOf(file: SourceFile): PredictFile | null {
  try {
    return parseCourseExercise(file.text, file.path).tablas;
  } catch {
    // make ejercicios reports the format error; the rules read the file whole.
    return null;
  }
}

type RowKind = "classification" | "fails" | "trap";

/** The lines of the rows that are not plain Part I code, by kind. */
function rowLines(tables: PredictFile): Map<number, RowKind> {
  const lines = new Map<number, RowKind>();
  for (const table of tables.tables) {
    if (table.kind === "escribir") continue;
    for (const row of table.rows) {
      let kind: RowKind | null = null;
      if (row.contraejemplo) kind = "trap";
      else if (table.kind === "clasificar") kind = "classification";
      else if (row.expected !== null) {
        const answer = readAnswer(row.expected);
        if (answer.kind === "word" && answer.word === "error") kind = "fails";
      }
      if (kind === null) continue;
      for (let line = row.line; line <= row.endLine; line++) lines.set(line, kind);
    }
  }
  return lines;
}

/** An exercise file as units: its Part I code, its classifications and its rows meant to fail. */
function exerciseUnits(file: SourceFile): SchemeUnit[] {
  const tables = tablesOf(file);
  if (tables === null) return [{ label: file.path, source: file.text }];
  const kinds = rowLines(tables);
  const lines = file.text.split("\n");
  const only = (kind: RowKind | undefined): string =>
    lines.map((text, index) => (kinds.get(index + 1) === kind ? text : "")).join("\n");
  const present = new Set(kinds.values());
  const units: SchemeUnit[] = [{ label: file.path, source: only(undefined) }];
  if (present.has("classification")) {
    units.push({ label: `${file.path} (classifications)`, source: only("classification"), runnable: false });
  }
  if (present.has("fails")) {
    units.push({ label: `${file.path} (rows meant to fail)`, source: only("fails"), checksNames: false });
  }
  return units;
}

export function partOneUnits(sources: PartOneSources, filter?: string): SchemeUnit[] {
  const inPartOne = (file: SourceFile): boolean => PART_ONE_FILE.test(file.path);
  const files = [
    ...sources.exercises.exercises(filter).filter(inPartOne).flatMap(exerciseUnits),
    ...sources.examples
      .examples(filter)
      .filter(inPartOne)
      .map((file) => ({ label: file.path, source: file.text })),
  ];
  const blocks = sources.pages
    .pages("docs/parte-1/")
    .filter((page) => filter === undefined || page.path.includes(filter))
    .flatMap((page) =>
      codeBlocks(page.text)
        .filter((block) => block.lang === "scheme" && !block.containers.includes("contraejemplo"))
        .map((block) => ({
          label: `${page.path}:${String(block.line)}`,
          source: block.code,
          lineOffset: block.line,
          runnable: !block.flags.includes("sin-ejecutar"),
        })),
    );
  return [...files, ...blocks];
}
