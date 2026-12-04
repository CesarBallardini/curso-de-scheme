// An exercise file holds code to write (`propuesto`, `solucion`, `alternativa`,
// `pruebas`: exercise-file.ts), tables of values to predict or forms to
// classify (`contexto`, `predecir`, `clasificar`: predict-file.ts), or both,
// code first. Both kinds share the `; fuentes:` header.

import { ExerciseFormatError, parseExerciseFile, splitSources, type ExerciseFile } from "../exercise/exercise-file.ts";
import { parsePredictSections, PREDICT_MARKER, type PredictFile } from "./predict-file.ts";

export interface CourseExercise {
  readonly fuentes: readonly string[];
  /** The code to write, or null for a file of tables only. */
  readonly codigo: ExerciseFile | null;
  /** The tables, or null for a file of code only. */
  readonly tablas: PredictFile | null;
}

const FUENTES = /^;\s*fuentes:\s*(.*)$/;

export function parseCourseExercise(text: string, label: string): CourseExercise {
  const lines = text.replace(/\r\n/g, "\n").split("\n");
  const firstTable = lines.findIndex((line) => PREDICT_MARKER.test(line));
  if (firstTable === -1) {
    const codigo = parseExerciseFile(text, label);
    return { fuentes: codigo.fuentes, codigo, tablas: null };
  }
  const firstSection = lines.findIndex((line) => line.startsWith(";;;"));
  const header = lines.slice(0, firstSection);
  const hasCode = firstSection < firstTable;
  const codigo = hasCode ? parseExerciseFile(lines.slice(0, firstTable).join("\n"), label) : null;
  const sources = header.map((line) => FUENTES.exec(line)?.[1]).find((s) => s !== undefined);
  if (sources === undefined)
    throw new ExerciseFormatError(`${label}: missing "; fuentes:" line before the first section`);
  return {
    fuentes: splitSources(sources),
    codigo,
    tablas: parsePredictSections(lines, hasCode ? [] : header, label),
  };
}
