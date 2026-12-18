import { describe, expect, it } from "vitest";
import { ExerciseFormatError, parseExerciseFile, splitSources } from "../../../src/core/exercise/exercise-file.ts";
import { chapterDirOf, exampleIdOf, exerciseIdOf, isExampleId, isExerciseId } from "../../../src/core/exercise/ids.ts";
import { countForms, countTests } from "../../../src/core/exercise/tests.ts";

const FILE = `; fuentes: HtDP2e-ej-2, CHI-EJ-1.14
; Un comentario más del encabezado.
;;; propuesto
(define (unir-con-guion a b) ...)
;;; solucion
(define (unir-con-guion a b)
  (string-append a "_" b))
;;; pruebas
(probar "dos palabras" (unir-con-guion "hola" "mundo") "hola_mundo")
(probar-error "no son cadenas" (unir-con-guion 1 2))
`;

describe("parseExerciseFile", () => {
  it("splits the three sections and the sources", () => {
    expect(parseExerciseFile(FILE, "f.scm")).toEqual({
      fuentes: ["HtDP2e-ej-2", "CHI-EJ-1.14"],
      propuesto: "(define (unir-con-guion a b) ...)\n",
      solucion: '(define (unir-con-guion a b)\n  (string-append a "_" b))\n',
      pruebas:
        '(probar "dos palabras" (unir-con-guion "hola" "mundo") "hola_mundo")\n(probar-error "no son cadenas" (unir-con-guion 1 2))\n',
      alternativas: [],
      lines: { propuesto: 4, solucion: 6, pruebas: 9 },
    });
  });

  const WITH_ALTERNATIVES = FILE.replace(
    ";;; pruebas",
    [
      ";;; alternativa con-lista",
      "(define (unir-con-guion a b)",
      '  (apply string-append (list a "_" b)))',
      ";;;alternativa  dos-2  ",
      "",
      "(define (unir-con-guion a b) (string-append a (string #\\_) b))",
      "",
      ";;; pruebas",
    ].join("\n"),
  );

  it("reads the alternatives between the solucion and the pruebas, in file order", () => {
    const parsed = parseExerciseFile(WITH_ALTERNATIVES, "f.scm");
    expect(parsed.alternativas).toEqual([
      {
        nombre: "con-lista",
        codigo: '(define (unir-con-guion a b)\n  (apply string-append (list a "_" b)))\n',
        line: 9,
      },
      { nombre: "dos-2", codigo: "(define (unir-con-guion a b) (string-append a (string #\\_) b))\n", line: 12 },
    ]);
    expect(parsed.solucion).toBe('(define (unir-con-guion a b)\n  (string-append a "_" b))\n');
    expect(parsed.pruebas).toContain('(probar "dos palabras"');
    expect(parsed.lines).toEqual({ propuesto: 4, solucion: 6, pruebas: 16 });
  });

  it("compares an alternative's name only with the other alternatives, not with the sections", () => {
    const text = FILE.replace(
      ";;; pruebas",
      ";;; alternativa solucion\n(f)\n;;; alternativa propuesto\n(g)\n;;; pruebas",
    );
    expect(parseExerciseFile(text, "f.scm").alternativas.map((a) => a.nombre)).toEqual(["solucion", "propuesto"]);
  });

  it("takes a comment of several words that starts with alternativa as code, not a section", () => {
    expect(() => parseExerciseFile(FILE.replace(";;; pruebas", ";;; alternativas\n;;; pruebas"), "f.scm")).toThrow(
      "f.scm: line 8: unknown section ;;; alternativas",
    );
    const parsed = parseExerciseFile(FILE.replace(";;; solucion\n", ";;; solucion\n;;;; alternativa x\n"), "f.scm");
    expect(parsed.alternativas).toEqual([]);
    expect(parsed.solucion).toBe(';;;; alternativa x\n(define (unir-con-guion a b)\n  (string-append a "_" b))\n');
  });

  it.each([
    [";;; alternativa", "f.scm: line 8: ;;; alternativa needs a name (e.g. ;;; alternativa con-plegar)"],
    [";;; alternativa   ", "f.scm: line 8: ;;; alternativa needs a name"],
    [";;; alternativa Con-Lista", 'f.scm: line 8: alternative name "Con-Lista" is not kebab-case (e.g. con-plegar)'],
    [";;; alternativa con lista", 'f.scm: line 8: alternative name "con lista" is not kebab-case'],
    [";;; alternativa con--lista", 'alternative name "con--lista" is not kebab-case'],
    [";;; alternativa -lista", 'alternative name "-lista" is not kebab-case'],
    [";;; alternativa lista-", 'alternative name "lista-" is not kebab-case'],
    [";;; alternativa con_lista", 'alternative name "con_lista" is not kebab-case'],
    [";;; alternativa a\n(f)\n;;; alternativa a", "f.scm: line 10: alternative a appears twice"],
  ])("rejects a malformed alternative (%j)", (marker, message) => {
    const text = FILE.replace(";;; pruebas", `${marker}\n(f)\n;;; pruebas`);
    expect(() => parseExerciseFile(text, "f.scm")).toThrow(ExerciseFormatError);
    expect(() => parseExerciseFile(text, "f.scm")).toThrow(message);
  });

  it.each([
    ["before the propuesto", FILE.replace(";;; propuesto", ";;; alternativa a\n;;; propuesto"), 3],
    ["before the solucion", FILE.replace(";;; solucion", ";;; alternativa a\n;;; solucion"), 5],
    ["after the pruebas", `${FILE};;; alternativa a\n(f)\n`, 11],
  ])("rejects an alternative %s", (_where, text, line) => {
    expect(() => parseExerciseFile(text, "f.scm")).toThrow(
      `f.scm: line ${String(line)}: ;;; alternativa a must go between ;;; solucion and ;;; pruebas`,
    );
  });

  it("accepts CRLF line ends", () => {
    expect(parseExerciseFile(FILE.replace(/\n/g, "\r\n"), "f.scm").propuesto).toBe(
      "(define (unir-con-guion a b) ...)\n",
    );
  });

  it.each([
    [FILE.replace(";;; pruebas", ";;; otra"), "unknown section ;;; otra"],
    [FILE.replace(/;;; pruebas[^]*$/, ""), "missing section ;;; pruebas"],
    [FILE.replace("; fuentes: HtDP2e-ej-2, CHI-EJ-1.14\n", ""), 'missing "; fuentes:" line'],
    [FILE.replace(";;; solucion", ";;; pruebas"), "expected ;;; solucion, found ;;; pruebas"],
    [`${FILE};;; propuesto\n`, "section ;;; propuesto appears twice"],
  ])("rejects a malformed file (%#)", (text, message) => {
    expect(() => parseExerciseFile(text, "f.scm")).toThrow(ExerciseFormatError);
    expect(() => parseExerciseFile(text, "f.scm")).toThrow(message);
  });

  it("names the file in its errors", () => {
    expect(() => parseExerciseFile("", "ejercicios/x.scm")).toThrow(/^ejercicios\/x\.scm: /);
  });
});

describe("splitSources", () => {
  it("splits on commas and semicolons and drops dashes and code marks", () => {
    expect(splitSources(" `A-1`, B-2; C-3 , — , -")).toEqual(["A-1", "B-2", "C-3"]);
  });
});

describe("ids", () => {
  it("reads exercise and example ids from file names", () => {
    expect(exerciseIdOf("1-5-01-area-circulo.scm")).toBe("1-5-01");
    expect(exerciseIdOf("1-1-hola.scm")).toBeNull();
    expect(exampleIdOf("1-1-hola.scm")).toBe("1-1-hola");
    expect(exampleIdOf("hola.scm")).toBeNull();
  });

  it("tells exercise ids from example ids", () => {
    expect(isExerciseId("1-5-01")).toBe(true);
    expect(isExerciseId("1-5-hola")).toBe(false);
    expect(isExampleId("1-5-hola")).toBe(true);
    expect(isExampleId("hola")).toBe(false);
  });

  it("maps an id to its chapter directory", () => {
    expect(chapterDirOf("1-5-01")).toBe("capitulo-01");
    expect(chapterDirOf("12-1-hola")).toBe("capitulo-12");
  });
});

describe("countTests and countForms", () => {
  it("count the top-level probar forms", () => {
    expect(countTests('(probar "a" 1 1) (define x 1) (probar-aprox "b" 1 1 0) (probar-error "c" (car 1))')).toBe(3);
    // Neither atoms, nor a quoted form, nor a list whose head is not a symbol.
    expect(countTests(`probar 42 "probar" '(probar "x" 1 1) ((probar "y" 1 1))`)).toBe(0);
  });

  it("count top-level forms, or null when the text does not read", () => {
    expect(countForms("(a) b 1")).toBe(3);
    expect(countForms("(a")).toBeNull();
  });
});
