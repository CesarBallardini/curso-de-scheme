import { describe, expect, it } from "vitest";
import { ExerciseFormatError } from "../../../src/core/exercise/exercise-file.ts";
import { parseCourseExercise } from "../../../src/core/predict/course-exercise.ts";
import { PredictFormatError, type PredictFile } from "../../../src/core/predict/predict-file.ts";

const TABLES = `; fuentes: A-1, B-2
; La sesión es la de abajo.
;
; Segundo párrafo.
;;; contexto
(define base 8)
;;; predecir
; Con base 8:
base          ; ⇒ 8
; Una nota
; en dos líneas.
(define lado
  (+ base 1))
(* lado 2)    ; ⇒ 18
perimetro     ; ⇒ error
;;; clasificar
; Clasificar cada frase.
; opciones: expresión, definición, error
x             ; ⇒ expresión
"una frase"   ; ⇒ error
; porque sí
;;; predecir
; contraejemplo
(cond (> 2 5) 1 2) ; ⇒ 2
;;; escribir
; Con car y cdr.
; ? El segundo
;   de la lista.
(car (cdr '(a b)))
; Una nota.
; ? Otro
(cdr '(a b))
`;

function tables(text: string): PredictFile {
  const file = parseCourseExercise(text, "f.scm").tablas;
  if (file === null) throw new Error("no tables");
  return file;
}

describe("parseCourseExercise", () => {
  it("reads a file of tables: sources, statement, context, rows, steps and notes", () => {
    const exercise = parseCourseExercise(TABLES, "f.scm");
    expect(exercise.fuentes).toEqual(["A-1", "B-2"]);
    expect(exercise.codigo).toBeNull();
    expect(exercise.tablas).toEqual({
      enunciado: "La sesión es la de abajo.\n\nSegundo párrafo.",
      contexto: "(define base 8)\n",
      tables: [
        {
          kind: "predecir",
          prosa: "Con base 8:",
          comparar: null,
          rows: [
            {
              source: "base",
              line: 9,
              endLine: 9,
              definicion: false,
              expected: "8",
              nota: "Una nota\nen dos líneas.",
              contraejemplo: false,
            },
            {
              source: "(define lado\n  (+ base 1))",
              line: 12,
              endLine: 13,
              definicion: true,
              expected: null,
              nota: "",
              contraejemplo: false,
            },
            {
              source: "(* lado 2)",
              line: 14,
              endLine: 14,
              definicion: false,
              expected: "18",
              nota: "",
              contraejemplo: false,
            },
            {
              source: "perimetro",
              line: 15,
              endLine: 15,
              definicion: false,
              expected: "error",
              nota: "",
              contraejemplo: false,
            },
          ],
        },
        {
          kind: "clasificar",
          prosa: "Clasificar cada frase.",
          opciones: ["expresión", "definición", "error"],
          rows: [
            { source: "x", line: 19, endLine: 19, texto: null, expected: "expresión", nota: "", contraejemplo: false },
            {
              source: '"una frase"',
              line: 20,
              endLine: 20,
              texto: "una frase",
              expected: "error",
              nota: "porque sí",
              contraejemplo: false,
            },
          ],
        },
        {
          kind: "predecir",
          prosa: "",
          comparar: null,
          rows: [
            {
              source: "(cond (> 2 5) 1 2)",
              line: 24,
              endLine: 24,
              definicion: false,
              expected: "2",
              nota: "",
              contraejemplo: true,
            },
          ],
        },
        {
          kind: "escribir",
          prosa: "Con car y cdr.",
          comparar: null,
          rows: [
            {
              source: "(car (cdr '(a b)))",
              line: 29,
              endLine: 29,
              pedido: "El segundo\nde la lista.",
              nota: "Una nota.",
            },
            { source: "(cdr '(a b))", line: 32, endLine: 32, pedido: "Otro", nota: "" },
          ],
        },
      ],
    });
  });

  it("reads a file of code only as before", () => {
    const exercise = parseCourseExercise("; fuentes: X\n;;; propuesto\n1\n;;; solucion\n1\n;;; pruebas\n2\n", "c.scm");
    expect(exercise.fuentes).toEqual(["X"]);
    expect(exercise.codigo?.solucion).toBe("1\n");
    expect(exercise.tablas).toBeNull();
  });

  it("reads code followed by tables; the header is not the tables' statement", () => {
    const text =
      "; fuentes: X\n; Prosa\n;;; propuesto\n1\n;;; solucion\n1\n;;; pruebas\n2\n;;; predecir\n(+ 1 1) ; ⇒ 2\n";
    const exercise = parseCourseExercise(text, "m.scm");
    expect(exercise.codigo?.pruebas).toBe("2\n");
    expect(exercise.tablas?.enunciado).toBe("");
    expect(exercise.tablas?.contexto).toBe("");
    expect(exercise.tablas?.tables[0]?.rows[0]).toMatchObject({ source: "(+ 1 1)", line: 10, expected: "2" });
  });

  it("normalises CRLF line ends", () => {
    expect(tables("; fuentes: X\r\n;;; predecir\r\n1 ; ⇒ 1\r\n").tables[0]?.rows[0]).toMatchObject({ expected: "1" });
  });

  it("needs the sources line", () => {
    expect(() => parseCourseExercise(";;; predecir\n1 ; ⇒ 1\n", "f.scm")).toThrow(ExerciseFormatError);
    expect(() => parseCourseExercise(";;; predecir\n1 ; ⇒ 1\n", "f.scm")).toThrow(
      'f.scm: missing "; fuentes:" line before the first section',
    );
  });

  it.each([
    ["code after the tables", ";;; predecir\n1 ; ⇒ 1\n;;; pruebas\n", "f.scm: line 4: ;;; pruebas after the tables"],
    [
      "two contexts",
      ";;; contexto\n;;; contexto\n;;; predecir\n1 ; ⇒ 1\n",
      "f.scm: section ;;; contexto appears twice",
    ],
    ["a late context", ";;; predecir\n1 ; ⇒ 1\n;;; contexto\n", "f.scm: ;;; contexto must come before the tables"],
    ["a context alone", ";;; contexto\n(define x 1)\n", "f.scm: ;;; contexto without a table"],
    ["no question", ";;; predecir\n(define x 1)\n", "f.scm: the tables ask no question"],
    ["an empty table", ";;; predecir\n1 ; ⇒ 1\n;;; predecir\n; nada\n", "f.scm: ;;; predecir has no rows"],
    ["an empty value", ";;; predecir\n1 ; ⇒\n", "f.scm: line 3: ; ⇒ without a value"],
    ["unreadable rows", ";;; predecir\n1 ; ⇒ 1\n(+ 1\n", "f.scm: line 4: unterminated list"],
    ["an unreadable context", ";;; contexto\n(define\n;;; predecir\n1 ; ⇒ 1\n", "f.scm: line 3: unterminated list"],
    [
      "a write row without prompt",
      ";;; escribir\n(car l)\n",
      'f.scm: line 3: a row of ;;; escribir needs a "; ? <what to write>"',
    ],
    ["an empty prompt", ";;; escribir\n; ?\n(car l)\n", "f.scm: line 4: ; ? without a prompt"],
    [
      "a value in a write row",
      ";;; escribir\n; ? a\n(car l) ; ⇒ 1\n",
      "f.scm: line 4: a row of ;;; escribir is the expression",
    ],
    [
      "a trap in a write row",
      ";;; escribir\n; contraejemplo\n; ? a\n(car l)\n",
      "f.scm: line 5: a row of ;;; escribir is the expression",
    ],
    ["no options", ";;; clasificar\nx ; ⇒ a\n", 'f.scm: ;;; clasificar needs a "; opciones: a, b, c" line'],
    ["one option", ";;; clasificar\n; opciones: a,\nx ; ⇒ a\n", "f.scm: ; opciones: needs at least two options"],
    [
      "a repeated option",
      ";;; clasificar\n; opciones: a, b, a\nx ; ⇒ a\n",
      "f.scm: ; opciones: an option appears twice",
    ],
    ["a row without option", ";;; clasificar\n; opciones: a, b\nx\n", "f.scm: line 4: a row of ;;; clasificar needs"],
    [
      "a comparison in a classification",
      ";;; clasificar\n; comparar: alfa\n; opciones: a, b\nx ; ⇒ a\n",
      "f.scm: line 3: ; comparar: applies only to ;;; predecir and ;;; escribir",
    ],
    [
      "a comparison after the first row",
      ";;; predecir\n1 ; ⇒ 1\n; comparar: alfa\n2 ; ⇒ 2\n",
      "f.scm: line 4: ; comparar: goes before the table's first row",
    ],
    [
      "a comparison inside a prompt",
      ";;; escribir\n; ? a\n; comparar: alfa\n'x\n",
      "f.scm: line 4: ; comparar: goes before the table's first row",
    ],
    [
      "an unknown comparison",
      ";;; predecir\n; comparar: gamma\n1 ; ⇒ 1\n",
      "f.scm: line 3: ; comparar: gamma: the comparisons are alfa, beta",
    ],
    ["an empty comparison", ";;; escribir\n; comparar:\n; ? a\n'x\n", "f.scm: line 3: ; comparar: : the comparisons"],
    [
      "two comparisons in a table",
      ";;; predecir\n; comparar: alfa\n; comparar: beta\n1 ; ⇒ 1\n",
      "f.scm: line 4: ; comparar: appears twice in the table",
    ],
    [
      "an unknown option",
      ";;; clasificar\n; opciones: a, b\nx ; ⇒ c\n",
      "f.scm: line 4: ⇒ c is not one of the options (a, b)",
    ],
  ])("rejects %s", (_, body, message) => {
    expect(() => parseCourseExercise(`; fuentes: X\n${body}`, "f.scm")).toThrow(message);
  });

  it("rejects more options than letters", () => {
    const options = Array.from({ length: 27 }, (_, i) => `o${String(i)}`).join(", ");
    expect(() => tables(`; fuentes: X\n;;; clasificar\n; opciones: ${options}\nx ; ⇒ o1\n`)).toThrow(
      "f.scm: ; opciones: more than 26 options",
    );
    const fits = Array.from({ length: 26 }, (_, i) => `o${String(i)}`).join(", ");
    expect(() => tables(`; fuentes: X\n;;; clasificar\n; opciones: ${fits}\nx ; ⇒ o1\n`)).not.toThrow();
  });

  it("raises PredictFormatError for a malformed table", () => {
    expect(() => tables("; fuentes: X\n;;; predecir\n1 ; ⇒\n")).toThrow(PredictFormatError);
    try {
      tables("; fuentes: X\n;;; predecir\n1 ; ⇒\n");
    } catch (error) {
      expect((error as Error).name).toBe("PredictFormatError");
    }
  });

  it("reads the sources line after prose, and markers, options and arrows without spaces", () => {
    const exercise = parseCourseExercise(
      "; Prosa\n;fuentes:X\n;;;predecir\n1 ;⇒1\n;;;clasificar\n;opciones:a,b\nx ;⇒b\n",
      "f.scm",
    );
    expect(exercise.fuentes).toEqual(["X"]);
    expect(
      exercise.tablas?.tables.map((t) => [t.kind, t.rows[0] && "expected" in t.rows[0] ? t.rows[0].expected : null]),
    ).toEqual([
      ["predecir", "1"],
      ["clasificar", "b"],
    ]);
    expect(exercise.tablas?.tables[1]).toMatchObject({ opciones: ["a", "b"] });
  });

  it("does not take a longer word for a section marker", () => {
    expect(() => tables("; fuentes: X\n;;; predecir\n1 ; ⇒ 1\n;;; predecirlo\n")).toThrow(
      "f.scm: line 4: ;;; predecirlo after the tables",
    );
  });

  it("accepts a table of steps when another table asks, and the options line anywhere before the rows", () => {
    const file = tables(
      "; fuentes: X\n;;; predecir\n(define x 1)\n;;; clasificar\n; Texto\n; opciones: a, b\nx ; ⇒ b\n",
    );
    expect(file.tables.map((t) => t.kind)).toEqual(["predecir", "clasificar"]);
    expect(file.tables[1]).toMatchObject({ prosa: "Texto", opciones: ["a", "b"] });
  });

  it("asks a question with a table of «escribir» alone, and marks a classification as a trap", () => {
    const file = tables(
      "; fuentes: X\n;;; clasificar\n; opciones: a, b\n; contraejemplo\nx ; ⇒ a\n; contraejemplo\ny ; ⇒ b\n; nota\n",
    );
    expect(file.tables[0]?.rows.map((r) => ["contraejemplo" in r && r.contraejemplo, r.nota])).toEqual([
      [true, ""],
      [true, "nota"],
    ]);
    expect(tables("; fuentes: X\n;;; escribir\n; ? a\n1\n").tables[0]?.kind).toBe("escribir");
  });

  it("takes the first ⇒ after a form, and a comment before it is not a note", () => {
    const file = tables("; fuentes: X\n;;; predecir\n1 ; antes\n; ⇒ 1\n; después\n2 ; ⇒ 2\n");
    expect(file.tables[0]?.rows.map((r) => ["expected" in r ? r.expected : null, r.nota])).toEqual([
      ["1", "después"],
      ["2", ""],
    ]);
  });

  it("reads the mark ; comparar: alfa or beta of a table, out of its text", () => {
    const file = tables(
      "; fuentes: X\n;;; predecir\n; Términos.\n; comparar: alfa\n'(λ x x) ; ⇒ (λ x x)\n" +
        ";;; predecir\n'y ; ⇒ y\n" +
        ";;; escribir\n;comparar:beta\n; Texto.\n; ? La identidad.\n'(λ x x)\n",
    );
    expect(file.tables).toMatchObject([
      { kind: "predecir", prosa: "Términos.", comparar: "alfa" },
      { kind: "predecir", prosa: "", comparar: null },
      { kind: "escribir", prosa: "Texto.", comparar: "beta", rows: [{ pedido: "La identidad.", nota: "" }] },
    ]);
  });

  it("takes as the mark only a comment that starts with comparar:, and a ; ? only in «escribir»", () => {
    const file = tables(
      "; fuentes: X\n;;; predecir\n; Para comparar: dos términos.\n'y ; ⇒ y\n" +
        ";;; predecir\n; ? Una pregunta.\n; comparar: alfa\n'(λ x x) ; ⇒ (λ x x)\n",
    );
    expect(file.tables).toMatchObject([
      { kind: "predecir", prosa: "Para comparar: dos términos.", comparar: null },
      { kind: "predecir", prosa: "? Una pregunta.", comparar: "alfa" },
    ]);
  });
});
