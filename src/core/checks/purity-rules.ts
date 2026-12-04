// The purity rules of Part I (README.md, "Criterios de redacción"): no side
// effects, no mutation, and one expression per body.

import type { ListDatum } from "../sexp/reader.ts";
import { headName, symbolName } from "../sexp/walk.ts";
import { finding, type Finding, type Rule } from "./rule.ts";

/** Forms and procedures with effects, plus R7RS forms Part I does not use. */
export const FORBIDDEN_NAMES: ReadonlySet<string> = new Set([
  "begin",
  "display",
  "newline",
  "load",
  "when",
  "unless",
  "peek-char",
  "char-ready?",
  "eof-object",
  "eof-object?",
  "call-with-input-file",
  "call-with-output-file",
  "with-input-from-file",
  "with-output-to-file",
  "open-input-file",
  "open-output-file",
  "open-input-string",
  "open-output-string",
  "get-output-string",
  "close-port",
  "close-input-port",
  "close-output-port",
  "current-input-port",
  "current-output-port",
  "current-error-port",
  "input-port?",
  "output-port?",
  "flush-output-port",
  "transcript-on",
  "transcript-off",
]);

/** write, write-char, write-string, read, read-char, read-line, ... */
const READ_WRITE = /^(write|read)(-|$)/;

export const forbiddenName: Rule = {
  id: "effect",
  description: "No form or procedure with side effects (begin, display, write…, read…, ports, load, when, unless)",
  check(visit) {
    if (visit.kind !== "reference") return [];
    const name = visit.datum.name;
    if (!FORBIDDEN_NAMES.has(name) && !READ_WRITE.test(name)) return [];
    return [finding(this, `\`${name}\` is not allowed in Part I (side effect or non-R5RS form)`, visit.datum.line)];
  },
};

export const mutation: Rule = {
  id: "mutation",
  description: "No identifier ending in `!` (set!, set-car!, vector-set!, …)",
  check(visit) {
    if (visit.kind === "form") return [];
    const name = visit.datum.name;
    if (!name.endsWith("!")) return [];
    return [finding(this, `\`${name}\` mutates: not allowed in Part I`, visit.datum.line)];
  },
};

const BODY_START: Readonly<Record<string, (form: ListDatum) => number>> = {
  lambda: () => 2,
  define: (form) => (form.items[1]?.kind === "list" ? 2 : -1),
  let: (form) => (form.items[1]?.kind === "symbol" ? 3 : 2),
  "let*": () => 2,
  letrec: () => 2,
  "letrec*": () => 2,
};

/** The number of expressions of a body after its internal definitions. */
function expressionsAfterDefinitions(body: ListDatum["items"]): number {
  const first = body.findIndex((datum) => headName(datum) !== "define");
  return first < 0 ? 0 : body.length - first;
}

function bodyFindings(rule: Rule, form: ListDatum, name: string): Finding[] {
  const start = BODY_START[name]?.(form) ?? -1;
  if (start < 0) return [];
  const count = expressionsAfterDefinitions(form.items.slice(start));
  if (count === 1) return [];
  return [
    finding(
      rule,
      `the body of \`${name}\` has ${String(count)} expressions after its definitions; Part I allows exactly one (an implicit begin is still a begin)`,
      form.line,
    ),
  ];
}

function clauseFindings(rule: Rule, form: ListDatum, name: string): Finding[] {
  const clauses = form.items.slice(name === "case" ? 2 : 1);
  const findings: Finding[] = [];
  for (const clause of clauses) {
    if (clause.kind !== "list") continue;
    const arrow = symbolName(clause.items[1]) === "=>";
    if (clause.items.length > 2 && !arrow) {
      findings.push(
        finding(
          rule,
          `a \`${name}\` clause has ${String(clause.items.length - 1)} expressions; Part I allows one`,
          clause.line,
        ),
      );
    }
  }
  return findings;
}

export const singleExpressionBody: Rule = {
  id: "body",
  description:
    "Bodies of lambda, define, let, let*, letrec and named let, and cond/case clauses, have one expression after their internal defines",
  check(visit) {
    if (visit.kind !== "form") return [];
    const name = headName(visit.datum);
    if (name === null) return [];
    if (name === "cond" || name === "case") return clauseFindings(this, visit.datum, name);
    return bodyFindings(this, visit.datum, name);
  },
};

export const PURITY_RULES: readonly Rule[] = [forbiddenName, mutation, singleExpressionBody];
