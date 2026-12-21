import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { applyRules } from "../../../src/core/checks/apply-rules.ts";
import { PURITY_RULES } from "../../../src/core/checks/purity-rules.ts";
import {
  COURSE_LIBRARY,
  EXCLUDED_FROM_PART_ONE,
  excludedForm,
  R5RS_NAMES,
  R5RS_RULES,
  r5rsOnly,
} from "../../../src/core/checks/r5rs.ts";

const fixture = (path: string): string => readFileSync(new URL(`../../fixtures/${path}`, import.meta.url), "utf8");

function findings(source: string, rules = PURITY_RULES): string[] {
  return applyRules({ label: "x", source }, rules).findings.map((f) => `${String(f.line)}:${f.rule}`);
}

describe("the purity rules", () => {
  it.each([
    ["set.scm", ["2:mutation"]],
    ["begin.scm", ["2:effect"]],
    ["display.scm", ["1:effect"]],
    ["when.scm", ["2:effect"]],
    ["bang.scm", ["1:mutation"]],
    ["lambda-two.scm", ["2:body"]],
    ["let-two.scm", ["2:body"]],
    ["cond-two.scm", ["2:body"]],
    ["define-two.scm", ["1:body"]],
  ])("reject purity/%s", (file, expected) => {
    expect(findings(fixture(`purity/${file}`))).toEqual(expected);
  });

  it("accept internal defines followed by one expression, quoted data, =>, case and quasiquote", () => {
    expect(findings(fixture("purity/pure.scm"))).toEqual([]);
  });

  it.each([
    ["(write 1)", "effect"],
    ['(write-string "a")', "effect"],
    ["(read-line)", "effect"],
    ["(read)", "effect"],
    ["(newline)", "effect"],
    ['(load "x.scm")', "effect"],
    ["(unless #t 1)", "effect"],
    ['(open-input-file "f")', "effect"],
    ["(vector-set! v 0 1)", "mutation"],
    ["(case 1 ((1) 2 3))", "body"],
    ["(let* ((a 1)) a a)", "body"],
    ["(letrec ((a 1)) a a)", "body"],
    ["(letrec* ((a 1)) a a)", "body"],
    ["(let loop ((i 0)) i i)", "body"],
    ["(lambda (x))", "body"],
  ])("reject %s", (source, rule) => {
    expect(findings(source).map((f) => f.split(":")[1])).toContain(rule);
  });

  it.each(["(reader 1)", "(writer 1)", "(define (escribir x) x)", "(cond (#t => f))", "(define x 1)"])(
    "accept %s",
    (source) => {
      expect(findings(source)).toEqual([]);
    },
  );

  it("reports a read error as a finding, with its line", () => {
    expect(findings("(a)\n(b")).toEqual(["2:read"]);
  });

  it("lets a rule's own failure through: only a read error becomes a finding", () => {
    const broken = {
      id: "broken",
      description: "a rule with a bug",
      check: () => {
        throw new RangeError("bug in the rule");
      },
    };
    expect(() => applyRules({ label: "x", source: "(a)" }, [broken])).toThrow("bug in the rule");
  });

  it("shifts line numbers by the unit's offset", () => {
    const result = applyRules({ label: "page.md:10", source: "(display 1)", lineOffset: 10 }, PURITY_RULES);
    expect(result).toEqual({
      label: "page.md:10",
      findings: [{ rule: "effect", line: 11, message: expect.stringContaining("display") as unknown }],
    });
  });

  it("describe themselves", () => {
    for (const rule of PURITY_RULES) expect(rule.description.length).toBeGreaterThan(10);
  });
});

describe("the R5RS rule", () => {
  it("rejects a non-R5RS identifier", () => {
    expect(findings(fixture("r5rs/non-r5rs.scm"), R5RS_RULES)).toEqual(["2:r5rs"]);
  });

  it("accepts the file's own definitions, parameters and the course library", () => {
    expect(findings(fixture("r5rs/own-definitions.scm"), R5RS_RULES)).toEqual([]);
  });

  it("rejects when, unless and other R7RS names", () => {
    expect(findings('(when #t 1) (string-map char-upcase "a")', R5RS_RULES)).toEqual(["1:r5rs", "1:r5rs"]);
  });

  it("allows undefined names in a block the site never runs, and rejects them in one it runs", () => {
    const r5rs = (runnable: boolean): string[] =>
      applyRules({ label: "x", source: "(define (nombre parámetros) cuerpo)", runnable }, [r5rsOnly]).findings.map(
        (f) => `${String(f.line)}: ${f.message}`,
      );
    expect(r5rs(false)).toEqual([]);
    expect(r5rs(true)).toEqual(["1: `cuerpo` is not R5RS, not defined here and not in the course library"]);
  });

  it("allows undefined names, and only them, in code that is meant to fail", () => {
    const source = "(do ((i 0)) (#t) sin-definir)";
    const unit = { label: "x", source, checksNames: false };
    expect(applyRules(unit, R5RS_RULES).findings.map((f) => f.rule)).toEqual(["excluded"]);
    expect(applyRules({ ...unit, checksNames: true }, R5RS_RULES).findings.map((f) => f.rule)).toEqual([
      "excluded",
      "r5rs",
    ]);
  });

  it("knows the whole cxr family and the R5RS syntax", () => {
    for (const name of ["cadddr", "cddddr", "caaaar", "letrec", "delay", "else", "=>", "..."]) {
      expect(R5RS_NAMES.has(name)).toBe(true);
    }
  });

  it("describe themselves", () => {
    for (const rule of R5RS_RULES) expect(rule.description.length).toBeGreaterThan(10);
  });

  it("lists exactly the prelude's exports, plus error", () => {
    const prelude = readFileSync(new URL("../../../hoot/prelude.scm", import.meta.url), "utf8");
    const exports = /\(define \*exports\* '\(([^)]*)\)\)/.exec(prelude)?.[1]?.split(/\s+/) ?? [];
    expect([...COURSE_LIBRARY].sort()).toEqual([...exports, "error"].sort());
  });
});

describe("the excluded-forms rule", () => {
  function excluded(source: string, runnable?: boolean): string[] {
    return applyRules({ label: "x", source, ...(runnable === undefined ? {} : { runnable }) }, [
      excludedForm,
    ]).findings.map((f) => `${String(f.line)}: ${f.message}`);
  }

  it.each([
    ["(do ((i 0 (+ i 1))) ((= i 3) i))", "`do` is not used in Part I; use a named `let`"],
    ["(for-each car '((1)))", "`for-each` is not used in Part I; use `map`, without effects"],
    ["(eval '(+ 1 2) e)", "`eval` is not used in Part I"],
    ["(interaction-environment)", "`interaction-environment` is not used in Part I"],
    ["(scheme-report-environment 5)", "`scheme-report-environment` is not used in Part I"],
    ["(null-environment 5)", "`null-environment` is not used in Part I"],
    ["(define-syntax m (syntax-rules () ((_ x) x)))", "`define-syntax` is not used in Part I"],
    ["(let-syntax ((m (syntax-rules () ((_) 1)))) (m))", "`let-syntax` is not used in Part I"],
    ["(letrec-syntax ((m (syntax-rules () ((_) 1)))) (m))", "`letrec-syntax` is not used in Part I"],
    ["(syntax-rules () ((_ x) x))", "`syntax-rules` is not used in Part I"],
  ])("rejects %s", (source, message) => {
    expect(excluded(source)).toEqual([`1: ${message}`]);
  });

  it("covers every excluded name", () => {
    expect([...EXCLUDED_FROM_PART_ONE.keys()].sort()).toEqual(
      [
        "define-syntax",
        "do",
        "eval",
        "for-each",
        "interaction-environment",
        "let-syntax",
        "letrec-syntax",
        "null-environment",
        "scheme-report-environment",
        "syntax-rules",
      ].sort(),
    );
  });

  it("rejects a bare reference, such as a procedure passed as an argument, on its own line", () => {
    expect(excluded("(define (f g l) (g car l))\n(f for-each '())\n(map eval '())")).toEqual([
      "2: `for-each` is not used in Part I; use `map`, without effects",
      "3: `eval` is not used in Part I",
    ]);
  });

  it.each([
    ["a quoted datum", "'(do ((i 0)) (#t)) 'eval (quote for-each)"],
    ["a quasiquoted datum outside unquote", "`(do ,(car '(1)) eval (syntax-rules))"],
    ["a string", '"do for-each eval define-syntax"'],
    ["a comment", "; (for-each display l)\n#| (eval x) |#\n1"],
    ["a case datum", "(case x ((do eval) 1) (else 2))"],
    ["a longer name", "(define (do-it) 1) (define for-each-par 2) (evaluar 3)"],
  ])("accepts %s", (_, source) => {
    expect(excluded(source)).toEqual([]);
  });

  it("rejects what an unquote evaluates", () => {
    expect(excluded("`(a ,(eval x))")).toEqual(["1: `eval` is not used in Part I"]);
  });

  it.each([
    ["a parameter", "(define (aplicado eval x) (eval x))"],
    ["a let variable", "(let ((for-each 1)) (+ for-each 1))"],
    ["the unit's own definition", "(define (for-each f l) l)\n(for-each car '())"],
  ])("accepts a name the unit binds itself: %s", (_, source) => {
    expect(excluded(source)).toEqual([]);
  });

  it("allows a block the site never runs, and rejects one it runs", () => {
    const source = "(eval '(* 6 7) (scheme-report-environment 5))";
    expect(excluded(source, false)).toEqual([]);
    expect(excluded(source, true)).toHaveLength(2);
  });

  it("is one of the rules of make parte-1, and not of make pureza", () => {
    expect(R5RS_RULES).toContain(excludedForm);
    expect(findings("(for-each car '())", R5RS_RULES)).toEqual(["1:excluded"]);
    expect(findings("(for-each car '())")).toEqual([]);
  });
});
