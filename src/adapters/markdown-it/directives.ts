// The `:::` directives of the course pages. Each directive renders its
// opening and its closing; the plugin registers them all the same way, so a
// new directive is a new entry in a list.
//
//   ::: ejercicio 1-5-01 [título]   statement in Markdown, then the editable
//   :::                             `propuesto` with Verificar
//   ::: solucion 1-5-01             the `solucion`, runnable and verifiable
//   ::: solucion 1-5-01 con-potencia [título]   the `alternativa con-potencia`,
//                                   the same way
//   ::: predecir 1-1-01 [título]   statement in Markdown, then the tables of
//   :::                             the file (predict-tags.ts), answered row by row;
//                                   #ejercicio-1-1-01-tablas in a file with code
//   ::: solucion 1-1-01             for a file with tables, their values too
//   ::: ejemplo 1-1-hola [título]   an example file, runnable
//   ::: actividad / plantilla / haskell / contraejemplo [título]   boxes

import type { ExerciseFile } from "../../core/exercise/exercise-file.ts";
import { parseCourseExercise, type CourseExercise } from "../../core/predict/course-exercise.ts";
import type { PredictFile } from "../../core/predict/predict-file.ts";
import { predictView } from "../../core/predict/view.ts";
import type { ExampleSource, ExerciseSource, SourceFile } from "../../ports/sources.ts";
import { editorTag } from "./editor-tag.ts";
import { predictSolutionHtml, predictTag, type Highlight } from "./predict-tags.ts";

export interface Directive {
  readonly name: string;
  open(argument: string): string;
  close(argument: string): string;
}

export type Escape = (text: string) => string;

function split(argument: string): { id: string; title: string } {
  const [id = "", ...rest] = argument.trim().split(/\s+/);
  return { id, title: rest.join(" ") };
}

function heading(cssClass: string, text: string): string {
  return `<p class="${cssClass}">${text}</p>\n`;
}

function titled(prefix: string, title: string, escape: Escape): string {
  return title === "" ? prefix : `${prefix}: ${escape(title)}`;
}

/** What `::: solucion <id> [<nombre> [título]]` shows: code with its tests, tables, or both. */
interface Solution {
  readonly anchor: string;
  readonly heading: string;
  readonly code: { readonly codigo: string; readonly pruebas: string } | null;
  readonly tables: PredictFile | null;
}

function solutionOf(id: string, exercise: CourseExercise, words: readonly string[], escape: Escape): Solution {
  const [nombre, ...rest] = words;
  const file: ExerciseFile | null = exercise.codigo;
  if (nombre === undefined) {
    return {
      anchor: id,
      heading: `Solución del ejercicio ${id}`,
      code: file === null ? null : { codigo: file.solucion, pruebas: file.pruebas },
      tables: exercise.tablas,
    };
  }
  if (file === null) throw new Error(`::: solucion ${id} ${nombre}: the exercise has no code, so no alternativa`);
  const alternative = file.alternativas.find((a) => a.nombre === nombre);
  if (alternative === undefined) {
    const known = file.alternativas.map((a) => a.nombre).join(", ");
    throw new Error(
      `::: solucion ${id} ${nombre}: no ;;; alternativa ${nombre} in the exercise file (${known === "" ? "it has none" : `it has ${known}`})`,
    );
  }
  return {
    anchor: `${id}-${nombre}`,
    heading: titled(`Otra solución del ejercicio ${id}`, rest.join(" "), escape),
    code: { codigo: alternative.codigo, pruebas: file.pruebas },
    tables: null,
  };
}

/** Code shown static, for a renderer without a highlighter (the tests). */
export function plainHighlight(escape: Escape): Highlight {
  return (code) => `<pre><code>${escape(code)}</code></pre>`;
}

/** @param highlight the page's highlighter for the static code of the tables */
export function exerciseDirectives(
  exercises: ExerciseSource,
  examples: ExampleSource,
  escape: Escape,
  highlight: Highlight = plainHighlight(escape),
): Directive[] {
  const exercise = (id: string): CourseExercise => {
    const file: SourceFile | null = exercises.exercise(id);
    if (file === null) {
      throw new Error(`::: ejercicio/predecir/solucion ${id}: no file ejercicios/capitulo-NN/${id}-*.scm`);
    }
    return parseCourseExercise(file.text, file.path);
  };
  const code = (id: string): ExerciseFile => {
    const file = exercise(id).codigo;
    if (file === null)
      throw new Error(`::: ejercicio ${id}: the file has no code to write (its tables go in ::: predecir)`);
    return file;
  };
  const tables = (id: string): PredictFile => {
    const file = exercise(id).tablas;
    if (file === null)
      throw new Error(`::: predecir ${id}: the file has no ;;; predecir, ;;; clasificar or ;;; escribir table`);
    return file;
  };
  const solution = (argument: string): Solution => {
    const [id = "", ...words] = argument.trim().split(/\s+/);
    return solutionOf(id, exercise(id), words, escape);
  };
  const example = (id: string): SourceFile => {
    const file = examples.example(id);
    if (file === null) throw new Error(`::: ejemplo ${id}: no file ejemplos/capitulo-NN/${id}.scm`);
    return file;
  };
  return [
    {
      name: "ejercicio",
      open(argument) {
        const { id, title } = split(argument);
        code(id);
        const text = titled(`Ejercicio ${id}`, title, escape);
        return `<div class="ejercicio" id="ejercicio-${id}">\n${heading("ejercicio-titulo", text)}`;
      },
      close(argument) {
        const { propuesto, pruebas } = code(split(argument).id);
        return `${editorTag({ codigo: propuesto, pruebas })}</div>\n`;
      },
    },
    {
      name: "predecir",
      open(argument) {
        const { id, title } = split(argument);
        tables(id);
        const text = titled(`Ejercicio ${id}`, title, escape);
        // A mixed file's code is #ejercicio-<id> already: its tables get an anchor of their own.
        const anchor = exercise(id).codigo === null ? `ejercicio-${id}` : `ejercicio-${id}-tablas`;
        return `<div class="ejercicio predecir" id="${anchor}">\n${heading("ejercicio-titulo", text)}`;
      },
      close(argument) {
        return `${predictTag(predictView(tables(split(argument).id), highlight))}</div>\n`;
      },
    },
    {
      name: "solucion",
      open(argument) {
        const shown = solution(argument);
        return `<div class="solucion" id="solucion-${shown.anchor}">\n${heading("solucion-titulo", shown.heading)}`;
      },
      close(argument) {
        const shown = solution(argument);
        const code = shown.code === null ? "" : editorTag(shown.code);
        const tablesHtml = shown.tables === null ? "" : predictSolutionHtml(shown.tables, highlight, escape);
        return `${code}${tablesHtml}</div>\n`;
      },
    },
    {
      name: "ejemplo",
      open(argument) {
        const { id, title } = split(argument);
        example(id);
        const head = title === "" ? "" : heading("ejemplo-titulo", escape(title));
        return `<div class="ejemplo" id="ejemplo-${id}">\n${head}`;
      },
      close(argument) {
        return `${editorTag({ codigo: example(split(argument).id).text })}</div>\n`;
      },
    },
  ];
}

const BOXES: Readonly<Record<string, string>> = {
  actividad: "Actividad",
  plantilla: "Plantilla",
  haskell: "La misma idea en Haskell / ML",
  contraejemplo: "Contraejemplo (no se ejecuta)",
};

export function boxDirectives(escape: Escape): Directive[] {
  return Object.entries(BOXES).map(([name, defaultTitle]) => ({
    name,
    open(argument) {
      const title = argument.trim() === "" ? defaultTitle : escape(argument.trim());
      return `<div class="custom-block curso-${name}">\n${heading("custom-block-title", title)}`;
    },
    close() {
      return "</div>\n";
    },
  }));
}
