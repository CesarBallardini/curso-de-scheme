// Walks Scheme code the way the evaluator sees it: quoted data is skipped,
// the variables a form binds are told apart from the ones it refers to, and
// every list in code position is reported as a form.

import type { Datum, ListDatum, SymbolDatum } from "./reader.ts";

export type Visit =
  | { readonly kind: "form"; readonly datum: ListDatum }
  | { readonly kind: "reference"; readonly datum: SymbolDatum }
  | { readonly kind: "binding"; readonly datum: SymbolDatum };

export type Visitor = (visit: Visit) => void;

const LET_FORMS = new Set(["let", "let*", "letrec", "letrec*"]);
const MACRO_FORMS = new Set(["define-syntax", "let-syntax", "letrec-syntax", "syntax-rules"]);

/** The name of a symbol datum, or null for anything else. */
export function symbolName(datum: Datum | undefined): string | null {
  return datum?.kind === "symbol" ? datum.name : null;
}

/** The head symbol of a list in code position, or null. */
export function headName(datum: Datum): string | null {
  return datum.kind === "list" ? symbolName(datum.items[0]) : null;
}

export function walkCode(data: readonly Datum[], visitor: Visitor): void {
  for (const datum of data) code(datum, visitor);
}

/** Every name the code binds anywhere: definitions, parameters, let variables. */
export function boundNames(data: readonly Datum[]): Set<string> {
  const names = new Set<string>();
  walkCode(data, (visit) => {
    if (visit.kind === "binding") names.add(visit.datum.name);
  });
  return names;
}

function code(datum: Datum, visitor: Visitor): void {
  if (datum.kind === "symbol") {
    visitor({ kind: "reference", datum });
    return;
  }
  if (datum.kind !== "list" || datum.items.length === 0) return;
  visitor({ kind: "form", datum });
  const [head, ...rest] = datum.items;
  if (head === undefined) return;
  if (head.kind === "symbol") {
    visitor({ kind: "reference", datum: head });
    if (special(head.name, datum, visitor)) return;
  } else {
    code(head, visitor);
  }
  rest.forEach((item) => {
    code(item, visitor);
  });
  if (datum.tail !== null) code(datum.tail, visitor);
}

/** Walks a special form's parts; false when `name` is not one. */
function special(name: string, form: ListDatum, visitor: Visitor): boolean {
  const items = form.items;
  if (name === "quote") return true;
  if (name === "quasiquote") {
    quasi(items[1], 1, visitor);
    return true;
  }
  if (name === "lambda") {
    parameters(items[1], visitor);
    walkCode(items.slice(2), visitor);
    return true;
  }
  if (name === "define") {
    define(form, visitor);
    return true;
  }
  if (LET_FORMS.has(name)) {
    letForm(form, visitor);
    return true;
  }
  if (name === "do") {
    doForm(form, visitor);
    return true;
  }
  if (name === "case") {
    caseForm(form, visitor);
    return true;
  }
  if (MACRO_FORMS.has(name)) {
    if (name === "define-syntax") bind(items[1], visitor);
    return true;
  }
  return false;
}

function bind(datum: Datum | undefined, visitor: Visitor): void {
  if (datum?.kind === "symbol") visitor({ kind: "binding", datum });
}

function parameters(datum: Datum | undefined, visitor: Visitor): void {
  if (datum === undefined) return;
  if (datum.kind === "symbol") {
    bind(datum, visitor);
    return;
  }
  if (datum.kind !== "list") return;
  datum.items.forEach((item) => {
    bind(item, visitor);
  });
  bind(datum.tail ?? undefined, visitor);
}

function define(form: ListDatum, visitor: Visitor): void {
  // (define name e), (define (name . params) body ...), and the curried
  // (define ((name a) b) body ...): parameters of every level are bound.
  let target = form.items[1];
  while (target?.kind === "list") {
    parameters({ ...target, items: target.items.slice(1) }, visitor);
    target = target.items[0];
  }
  bind(target, visitor);
  walkCode(form.items.slice(2), visitor);
}

function letForm(form: ListDatum, visitor: Visitor): void {
  let index = 1;
  if (form.items[1]?.kind === "symbol") {
    bind(form.items[1], visitor); // named let
    index = 2;
  }
  const bindings = form.items[index];
  if (bindings?.kind === "list") {
    for (const binding of bindings.items) {
      if (binding.kind === "list") {
        bind(binding.items[0], visitor);
        walkCode(binding.items.slice(1), visitor);
      }
    }
  }
  walkCode(form.items.slice(index + 1), visitor);
}

function doForm(form: ListDatum, visitor: Visitor): void {
  const specs = form.items[1];
  if (specs?.kind === "list") {
    for (const spec of specs.items) {
      if (spec.kind === "list") {
        bind(spec.items[0], visitor);
        walkCode(spec.items.slice(1), visitor);
      }
    }
  }
  const exit = form.items[2];
  if (exit?.kind === "list") walkCode(exit.items, visitor);
  walkCode(form.items.slice(3), visitor);
}

function caseForm(form: ListDatum, visitor: Visitor): void {
  const key = form.items[1];
  if (key !== undefined) code(key, visitor);
  for (const clause of form.items.slice(2)) {
    // The clause's first element is a list of data (or `else`): not code.
    if (clause.kind === "list") walkCode(clause.items.slice(1), visitor);
  }
}

function quasi(datum: Datum | undefined, depth: number, visitor: Visitor): void {
  if (datum === undefined) return;
  if (datum.kind === "vector") {
    datum.items.forEach((item) => {
      quasi(item, depth, visitor);
    });
    return;
  }
  if (datum.kind !== "list") return;
  const head = symbolName(datum.items[0]);
  if (head === "unquote" || head === "unquote-splicing") {
    if (depth === 1) walkCode(datum.items.slice(1), visitor);
    else
      datum.items.slice(1).forEach((item) => {
        quasi(item, depth - 1, visitor);
      });
    return;
  }
  const nextDepth = head === "quasiquote" ? depth + 1 : depth;
  datum.items.forEach((item) => {
    quasi(item, nextDepth, visitor);
  });
  quasi(datum.tail ?? undefined, nextDepth, visitor);
}
