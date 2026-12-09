import { describe, expect, it } from "vitest";
import {
  decimal,
  expectedAnswer,
  HINTS,
  judge,
  outcomeText,
  quoteForm,
  readAnswer,
  roundedMatch,
  rowRun,
  sameValue,
  writtenAnswer,
  type Outcome,
} from "../../src/core/predict/answer.ts";
import { decodeChoices, decodeText, encodeChoices, encodeText } from "../../src/core/predict/choices.ts";
import { predictView } from "../../src/core/predict/view.ts";
import { parseCourseExercise } from "../../src/core/predict/course-exercise.ts";

const value = (written: string): Outcome => ({ kind: "value", written });

describe("readAnswer", () => {
  it("tells empty boxes, the five words, data and the unreadable apart", () => {
    expect(readAnswer("   ")).toEqual({ kind: "empty" });
    expect(readAnswer(" Error ")).toEqual({ kind: "word", word: "error" });
    expect(readAnswer("no-termina")).toEqual({ kind: "word", word: "no-termina" });
    expect(readAnswer("PROCEDIMIENTO")).toEqual({ kind: "word", word: "procedimiento" });
    expect(readAnswer(" Promesa ")).toEqual({ kind: "word", word: "promesa" });
    expect(readAnswer("nada")).toEqual({ kind: "word", word: "nada" });
    expect(readAnswer(" (1 2) ")).toEqual({ kind: "datum", text: "(1 2)" });
    expect(readAnswer('"hola"')).toEqual({ kind: "datum", text: '"hola"' });
    expect(readAnswer("'error")).toEqual({ kind: "datum", text: "'error" });
    expect(readAnswer("#<procedure>")).toEqual({ kind: "unreadable", hint: HINTS.procedure });
    expect(readAnswer("#<promise>")).toEqual({ kind: "unreadable", hint: HINTS.promise });
    expect(readAnswer(" #<<promise>> ")).toEqual({ kind: "unreadable", hint: HINTS.promise });
    expect(readAnswer("#<promesa>")).toEqual({ kind: "unreadable", hint: HINTS.procedure });
    // A promise inside a list passes this reader; the evaluator cannot read it back (judge).
    expect(readAnswer("(1 . #<promise>)")).toEqual({ kind: "datum", text: "(1 . #<promise>)" });
    expect(readAnswer("1 2")).toEqual({ kind: "unreadable", hint: HINTS.unreadable });
    expect(readAnswer("(1 2")).toEqual({ kind: "unreadable", hint: HINTS.unreadable });
  });
});

describe("quoteForm and writtenAnswer", () => {
  it("quotes on lines of their own, so a comment in the answer stays inside", () => {
    expect(quoteForm("3 ; tres")).toBe("(quote\n3 ; tres\n)");
  });

  it("takes the single value of a single form", () => {
    expect(writtenAnswer({ status: "ok", forms: [{ values: ["3"], output: "" }] })).toBe("3");
    expect(writtenAnswer({ status: "ok", forms: [{ values: [], output: "" }] })).toBeNull();
    expect(writtenAnswer({ status: "ok", forms: [{ values: ["1", "2"], output: "" }] })).toBeNull();
    expect(
      writtenAnswer({
        status: "ok",
        forms: [
          { values: ["1"], output: "" },
          { values: ["2"], output: "" },
        ],
      }),
    ).toBeNull();
    expect(writtenAnswer({ status: "ok", forms: [] })).toBeNull();
    expect(writtenAnswer({ status: "error", forms: [], output: "", message: "read" })).toBeNull();
  });
});

describe("rowRun", () => {
  const ok = (values: string[]) => ({
    status: "ok" as const,
    forms: [
      { values: [], output: "" },
      { values, output: "" },
    ],
  });

  it("reads the row's value, a procedure and no value", () => {
    expect(rowRun(ok(["12"]), 1)).toEqual({ kind: "outcome", outcome: value("12") });
    expect(rowRun(ok(["1", "2"]), 1)).toEqual({ kind: "outcome", outcome: value("1 2") });
    expect(rowRun(ok(["#<procedure>"]), 1)).toEqual({ kind: "outcome", outcome: { kind: "procedimiento" } });
    expect(rowRun(ok(["#<procedure car>"]), 1)).toEqual({ kind: "outcome", outcome: { kind: "procedimiento" } });
    expect(rowRun(ok(["#<procedure>", "1"]), 1)).toEqual({ kind: "outcome", outcome: value("#<procedure> 1") });
    expect(rowRun(ok([]), 1)).toEqual({ kind: "outcome", outcome: { kind: "nada" } });
    expect(rowRun({ status: "ok", forms: [] }, 0)).toEqual({ kind: "outcome", outcome: { kind: "nada" } });
  });

  it("reads a promise as Hoot and Racket write it, but not one inside a value", () => {
    expect(rowRun(ok(["#<<promise>>"]), 1)).toEqual({ kind: "outcome", outcome: { kind: "promesa" } });
    expect(rowRun(ok(["#<promise>"]), 1)).toEqual({ kind: "outcome", outcome: { kind: "promesa" } });
    expect(rowRun(ok(["#<promise!1>"]), 1)).toEqual({ kind: "outcome", outcome: { kind: "promesa" } });
    expect(rowRun(ok(["(1 . #<<promise>>)"]), 1)).toEqual({ kind: "outcome", outcome: value("(1 . #<<promise>>)") });
    expect(rowRun(ok(["#<<promise>>", "1"]), 1)).toEqual({ kind: "outcome", outcome: value("#<<promise>> 1") });
    expect(rowRun(ok(["#<promises>"]), 1)).toEqual({ kind: "outcome", outcome: value("#<promises>") });
  });

  it("tells the row's error from an earlier form's", () => {
    const failing = (forms: number) => ({
      status: "error" as const,
      forms: Array.from({ length: forms }, () => ({ values: [], output: "" })),
      output: "",
      message: "car: boom",
    });
    expect(rowRun(failing(2), 2)).toEqual({ kind: "outcome", outcome: { kind: "error", message: "car: boom" } });
    expect(rowRun(failing(1), 2)).toEqual({ kind: "failed-before", form: 1, message: "car: boom" });
  });

  it("takes a timeout or a stack overflow as not terminating, and passes other interruptions on", () => {
    expect(rowRun({ status: "interrupted", reason: "timeout", detail: "5 s" }, 3)).toEqual({
      kind: "outcome",
      outcome: { kind: "no-termina" },
    });
    const trap = {
      status: "error" as const,
      forms: [],
      output: "",
      message: "error interno: SchemeTrap($grow-scm-stack, <data>)",
    };
    expect(rowRun(trap, 3)).toEqual({ kind: "outcome", outcome: { kind: "no-termina" } });
    const stopped = { status: "interrupted" as const, reason: "stopped" as const, detail: "" };
    expect(rowRun(stopped, 0)).toEqual({ kind: "interrupted", evaluation: stopped });
  });
});

describe("judge", () => {
  it("compares the written answer with the written value", () => {
    expect(judge({ kind: "datum", text: ".5" }, value("0.5"), "0.5")).toEqual({ correct: true, exact: true });
    expect(judge({ kind: "datum", text: "3" }, value("3.0"), "3")).toEqual({ correct: false, hint: null });
    expect(judge({ kind: "datum", text: "x" }, value("x"), null)).toEqual({ correct: false, hint: HINTS.unreadable });
  });

  it("matches a word with the kind of outcome", () => {
    expect(judge({ kind: "word", word: "error" }, { kind: "error", message: "m" }, null)).toEqual({
      correct: true,
      exact: true,
    });
    expect(judge({ kind: "word", word: "nada" }, { kind: "nada" }, null)).toEqual({ correct: true, exact: true });
    expect(judge({ kind: "word", word: "error" }, value("error"), null)).toEqual({ correct: false, hint: null });
    expect(judge({ kind: "word", word: "procedimiento" }, { kind: "nada" }, null)).toEqual({
      correct: false,
      hint: null,
    });
    expect(judge({ kind: "word", word: "promesa" }, { kind: "promesa" }, null)).toEqual({ correct: true, exact: true });
    expect(judge({ kind: "word", word: "procedimiento" }, { kind: "promesa" }, null)).toEqual({
      correct: false,
      hint: null,
    });
    expect(judge({ kind: "word", word: "promesa" }, { kind: "procedimiento" }, null)).toEqual({
      correct: false,
      hint: null,
    });
  });

  it("judges an empty box as nothing and an unreadable one with its hint", () => {
    expect(judge({ kind: "empty" }, value("1"), null)).toEqual({ correct: false, hint: null });
    expect(judge({ kind: "unreadable", hint: "h" }, value("1"), null)).toEqual({ correct: false, hint: "h" });
  });

  it("accepts an inexact value rounded to six digits or more", () => {
    expect(judge({ kind: "datum", text: "3.142857" }, value("3.142857142857143"), "3.142857")).toEqual({
      correct: true,
      exact: false,
    });
    expect(judge({ kind: "datum", text: "3.14" }, value("3.142857142857143"), "3.14")).toEqual({
      correct: false,
      hint: null,
    });
    expect(judge({ kind: "datum", text: "3.142857" }, { kind: "nada" }, "3.142857")).toEqual({
      correct: false,
      hint: null,
    });
  });

  it("hints at a quote in front of the value or of a word", () => {
    expect(judge({ kind: "datum", text: "'(1 2)" }, value("(1 2)"), "(quote (1 2))")).toEqual({
      correct: false,
      hint: HINTS.quote,
    });
    expect(judge({ kind: "datum", text: "'error" }, { kind: "error", message: "m" }, "(quote error)")).toEqual({
      correct: false,
      hint: HINTS.quotedWord,
    });
    expect(judge({ kind: "datum", text: "'promesa" }, { kind: "promesa" }, "(quote promesa)")).toEqual({
      correct: false,
      hint: HINTS.quotedWord,
    });
    expect(judge({ kind: "datum", text: "'a" }, value("(quote a)"), "(quote a)")).toEqual({
      correct: true,
      exact: true,
    });
    expect(judge({ kind: "datum", text: "'b" }, value("a"), "(quote b)")).toEqual({ correct: false, hint: null });
    expect(judge({ kind: "datum", text: "'a" }, { kind: "nada" }, "(quote a)")).toEqual({ correct: false, hint: null });
  });
});

describe("decimal and roundedMatch", () => {
  it("reads inexact decimals with their significant digits and last unit", () => {
    expect(decimal("3.25")).toEqual({ value: 3.25, significant: 3, unit: 0.01 });
    expect(decimal("-0.0012")).toEqual({ value: -0.0012, significant: 2, unit: 0.0001 });
    expect(decimal("1.5e3")).toEqual({ value: 1500, significant: 2, unit: 100 });
    expect(decimal("2e-3")).toEqual({ value: 0.002, significant: 1, unit: 0.001 });
    expect(decimal("+7.")).toEqual({ value: 7, significant: 1, unit: 1 });
    expect(decimal(".5")).toEqual({ value: 0.5, significant: 1, unit: 0.1 });
  });

  it("refuses exact numbers and what is not a finite decimal", () => {
    for (const text of ["3", "1/2", ".", "e5", "+inf.0", "abc", "1.0.0", "1e999"]) expect(decimal(text)).toBeNull();
  });

  it("accepts an answer within half a unit of its last digit, from six digits on", () => {
    expect(roundedMatch("1.414214", "1.4142135623730951")).toBe(true);
    expect(roundedMatch("1.414213", "1.4142135623730951")).toBe(false);
    expect(roundedMatch("1.41421", "1.4142135623730951")).toBe(true);
    expect(roundedMatch("1.4142", "1.4142135623730951")).toBe(false);
    expect(roundedMatch("0.300000", "0.30000000000000004")).toBe(true);
    expect(roundedMatch("0.3", "0.30000000000000004")).toBe(false);
    expect(roundedMatch("123457.", "123456.5")).toBe(true);
    expect(roundedMatch("3.142857", "22/7")).toBe(false);
    expect(roundedMatch("3142857", "3142857.0")).toBe(false);
  });
});

describe("outcomeText and expectedAnswer", () => {
  it("says what «Ver el valor» shows and what a student writes", () => {
    const outcomes: Outcome[] = [
      value("(1 2)"),
      { kind: "procedimiento" },
      { kind: "promesa" },
      { kind: "nada" },
      { kind: "error", message: "car: boom" },
      { kind: "no-termina" },
    ];
    expect(outcomes.map(outcomeText)).toEqual([
      "(1 2)",
      "un procedimiento (procedimiento)",
      "una promesa (promesa)",
      "ningún valor (nada)",
      "error: car: boom",
      "no termina (no-termina)",
    ]);
    expect(outcomes.map(expectedAnswer)).toEqual(["(1 2)", "procedimiento", "promesa", "nada", "error", "no-termina"]);
  });
});

describe("encodeChoices and decodeChoices", () => {
  it("round-trips, and the same option reads differently on different rows", () => {
    const indices = [0, 0, 2, 25, 1, 0, 3, 3, 3];
    const code = encodeChoices(indices);
    expect(code).toHaveLength(indices.length);
    expect(code).toMatch(/^[a-z]+$/);
    expect(code[0]).not.toBe(code[1]);
    expect(decodeChoices(code)).toEqual(indices);
    expect(encodeChoices([0, 1])).toBe("lt");
  });
});

describe("encodeText and decodeText", () => {
  it("round-trips any text, and hides it from a glance", () => {
    const text = "(car (cdr '(a «b» λ)))";
    const code = encodeText(text);
    expect(decodeText(code)).toBe(text);
    expect(code.map((n) => String.fromCharCode(n)).join("")).not.toContain("car");
    expect(encodeText("aa")).toEqual([108, 115]);
  });
});

describe("sameValue", () => {
  it("is true only for two values written alike", () => {
    const value = (written: string) => ({ kind: "value", written }) as const;
    expect(sameValue(value("(a b)"), value("(a b)"))).toBe(true);
    expect(sameValue(value("2"), value("2.0"))).toBe(false);
    expect(sameValue({ kind: "procedimiento" }, { kind: "procedimiento" })).toBe(false);
    expect(sameValue({ kind: "promesa" }, { kind: "promesa" })).toBe(false);
    expect(sameValue(value("1"), { kind: "nada" })).toBe(false);
  });
});

describe("predictView", () => {
  it("numbers the questions, keeps the session's code and encodes the options, never the values", () => {
    const { tablas } = parseCourseExercise(
      `; fuentes: X
; Enunciado
;;; contexto
(define x 2)
;;; predecir
(define y 3)
(+ x y) ; ⇒ 5
;;; clasificar
; opciones: a, b
"frase" ; ⇒ b
x ; ⇒ a
;;; predecir
y ; ⇒ 3
;;; escribir
; ? Lo mismo que y
(+ y 0)
`,
      "f.scm",
    );
    if (tablas === null) throw new Error("no tables");
    const view = predictView(tablas, (code) => `<${code}>`);
    expect(view).toEqual({
      enunciado: "Enunciado",
      contexto: "<(define x 2)\n>",
      sesion: {
        contexto: "(define x 2)\n",
        rows: [
          { source: "(define y 3)", definicion: true },
          { source: "(+ x y)", definicion: false },
          { source: "y", definicion: false },
        ],
      },
      tablas: [
        {
          tipo: "predecir",
          prosa: "",
          filas: [
            { n: null, paso: 0, html: "<(define y 3)>" },
            { n: 1, paso: 1, html: "<(+ x y)>" },
          ],
        },
        {
          tipo: "clasificar",
          prosa: "",
          opciones: ["a", "b"],
          clave: encodeChoices([1, 0]),
          filas: [
            { n: 2, texto: "frase", html: "" },
            { n: 3, texto: null, html: "<x>" },
          ],
        },
        { tipo: "predecir", prosa: "", filas: [{ n: 4, paso: 2, html: "<y>" }] },
        {
          tipo: "escribir",
          prosa: "",
          filas: [{ n: 5, pedido: "Lo mismo que y", paso: 3, clave: encodeText("(+ y 0)") }],
        },
      ],
      preguntas: 5,
    });
    expect(JSON.stringify(view)).not.toContain("⇒");
    expect(JSON.stringify(view)).not.toContain("(+ y 0)");
  });

  it("leaves the context out when there is none", () => {
    const { tablas } = parseCourseExercise("; fuentes: X\n;;; predecir\n1 ; ⇒ 1\n", "f.scm");
    if (tablas === null) throw new Error("no tables");
    expect(predictView(tablas, (code) => `<${code}>`).contexto).toBe("");
  });
});
