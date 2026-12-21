import { describe, expect, it } from "vitest";
import { readScheme } from "../../../src/core/sexp/reader.ts";
import { boundNames, headName, symbolName, walkCode, type Visit } from "../../../src/core/sexp/walk.ts";

function visits(source: string): string[] {
  const seen: string[] = [];
  walkCode(readScheme(source).data, (visit: Visit) => {
    if (visit.kind === "form") seen.push(`form:${headName(visit.datum) ?? "?"}`);
    else seen.push(`${visit.kind}:${visit.datum.name}`);
  });
  return seen;
}

const references = (source: string): string[] =>
  visits(source)
    .filter((v) => v.startsWith("reference:"))
    .map((v) => v.slice("reference:".length));

describe("walkCode", () => {
  it("reports forms, references and bindings of a definition", () => {
    expect(visits("(define (f x) (+ x 1))")).toEqual([
      "form:define",
      "reference:define",
      "binding:x",
      "binding:f",
      "form:+",
      "reference:+",
      "reference:x",
    ]);
  });

  it("skips quoted data", () => {
    expect(references("'(set! begin) (quote (display))")).toEqual(["quote", "quote"]);
  });

  it("walks only the unquoted parts of a quasiquote", () => {
    expect(references("`(a ,b (c ,@d) #(,e))")).toEqual(["quasiquote", "b", "d", "e"]);
  });

  it("handles nested quasiquote depth", () => {
    expect(references("`(a `(b ,(c ,d)))")).toEqual(["quasiquote", "d"]);
  });

  it("binds lambda parameters, fixed and rest", () => {
    expect([...boundNames(readScheme("(lambda (a b . c) a) (lambda args args)").data)].sort()).toEqual([
      "a",
      "args",
      "b",
      "c",
    ]);
  });

  it("binds let, let*, letrec and named let variables", () => {
    const source = "(let loop ((i 0)) (loop i)) (let* ((a 1) (b a)) b) (letrec ((f (lambda () f))) f)";
    expect([...boundNames(readScheme(source).data)].sort()).toEqual(["a", "b", "f", "i", "loop"]);
    expect(references("(let ((x y)) x)")).toEqual(["let", "y", "x"]);
  });

  it("binds curried define parameters", () => {
    expect([...boundNames(readScheme("(define ((f a) b) a)").data)].sort()).toEqual(["a", "b", "f"]);
  });

  it("binds do variables and walks its parts", () => {
    const source = "(do ((i 0 (+ i 1))) ((= i 3) i) (f i))";
    expect([...boundNames(readScheme(source).data)]).toEqual(["i"]);
    expect(references(source)).toEqual(["do", "+", "i", "=", "i", "i", "f", "i"]);
  });

  it("does not walk the data of case clauses", () => {
    expect(references("(case x ((a b) 1) (else y))")).toEqual(["case", "x", "y"]);
  });

  // A student's code may be malformed: the walker skips the parts that have
  // the wrong shape instead of failing, and the evaluator reports the error.
  it.each([
    ["(let)", ["let"]],
    ["(let (y) 1)", ["let"]],
    ["(do i)", ["do"]],
    ["(do (x) y)", ["do"]],
    ["(case)", ["case"]],
    ["(case x y)", ["case", "x"]],
  ])("skips the malformed parts of %s", (source, expected) => {
    expect(visits(source).filter((v) => v.startsWith("binding:"))).toEqual([]);
    expect(references(source)).toEqual(expected);
  });

  it("skips macro definitions and binds their names", () => {
    const source = "(define-syntax mio (syntax-rules () ((_ a) (set! a 1))))";
    expect(references(source)).toEqual(["define-syntax"]);
    expect([...boundNames(readScheme(source).data)]).toEqual(["mio"]);
  });

  it("walks applications whose operator is a form", () => {
    expect(references("((lambda (x) x) y)")).toEqual(["lambda", "x", "y"]);
  });

  it("walks the tail of an improper application", () => {
    expect(references("(f . g)")).toEqual(["f", "g"]);
  });

  it("ignores empty lists and literals", () => {
    expect(visits('() 1 "s" #(a)')).toEqual([]);
  });
});

describe("symbolName and headName", () => {
  it("name symbols only", () => {
    const [list, symbol, atom] = readScheme("(f 1) g 2").data;
    expect(symbolName(symbol)).toBe("g");
    expect(symbolName(atom)).toBeNull();
    expect(symbolName(undefined)).toBeNull();
    expect(headName(list!)).toBe("f");
    expect(headName(symbol!)).toBeNull();
  });
});
