// An in-memory SchemeEvaluator for fast tests: a tiny Scheme that knows
// integers, strings, quote, define, if, delay, +, -, *, =, car, the course's probar
// forms and one loop that never ends, `(let loop () (loop))`. It honours the
// SchemeEvaluator and Stoppable contract like the real adapter does
// (tests/ports/scheme-evaluator.contract.ts).

import type { Evaluation, FormResult } from "../../src/core/results/evaluation.ts";
import { readScheme, type Datum } from "../../src/core/sexp/reader.ts";
import type { EvaluateOptions, SchemeEvaluator, Stoppable } from "../../src/ports/scheme-evaluator.ts";

type Value = number | string | boolean | Value[] | Procedure | { symbol: string } | { delayed: Datum };

interface Procedure {
  readonly params: readonly string[];
  readonly body: Datum;
}

class SchemeError extends Error {}
class Forever extends Error {}

function written(value: Value): string {
  if (typeof value === "number") return String(value);
  if (typeof value === "string") return JSON.stringify(value);
  if (typeof value === "boolean") return value ? "#t" : "#f";
  if (Array.isArray(value)) return `(${value.map(written).join(" ")})`;
  if ("symbol" in value) return value.symbol;
  // As Hoot writes a promise.
  if ("delayed" in value) return "#<<promise>>";
  return "#<procedure>";
}

function datumValue(datum: Datum): Value {
  if (datum.kind === "list") return datum.items.map(datumValue);
  if (datum.kind === "symbol") return { symbol: datum.name };
  if (datum.kind === "string") return datum.value;
  if (datum.kind === "atom") return datum.text === "#t" ? true : datum.text === "#f" ? false : Number(datum.text);
  return datum.items.map(datumValue);
}

const RECORD = (passed: boolean, description: string, obtained: string, expected: string): string =>
  `\u001c${passed ? "+" : "-"}\u001f${description}\u001f${obtained}\u001f${expected}\u001d`;

class Interpreter {
  output = "";
  private readonly globals = new Map<string, Value>();

  evaluate(datum: Datum, env: ReadonlyMap<string, Value> = new Map()): Value | undefined {
    if (datum.kind === "atom" || datum.kind === "string") return datumValue(datum);
    if (datum.kind === "symbol") return this.lookup(datum.name, env);
    if (datum.kind !== "list") throw new SchemeError("vector");
    const [head, ...args] = datum.items;
    const name = head?.kind === "symbol" ? head.name : "";
    if (name === "quote") return datumValue(args[0] ?? datum);
    if (name === "define") {
      this.define(args);
      return undefined;
    }
    if (name === "if") {
      const test = this.value(args[0], env);
      return this.evaluate((test === false ? args[2] : args[1]) ?? datum, env);
    }
    if (name === "delay") return { delayed: args[0] ?? datum };
    if (name === "let" && args[0]?.kind === "symbol") throw new Forever();
    if (name === "probar") {
      this.probar(args, env);
      return undefined;
    }
    const values = args.map((a) => this.value(a, env));
    return this.apply(name, values);
  }

  private value(datum: Datum | undefined, env: ReadonlyMap<string, Value>): Value {
    if (datum === undefined) throw new SchemeError("forma incompleta");
    const result = this.evaluate(datum, env);
    if (result === undefined) throw new SchemeError("sin valor");
    return result;
  }

  private lookup(name: string, env: ReadonlyMap<string, Value>): Value {
    const value = env.get(name) ?? this.globals.get(name);
    if (value === undefined) throw new SchemeError(`variable no definida: ${name}`);
    return value;
  }

  private define(args: readonly Datum[]): void {
    const [target, body] = args;
    if (target?.kind === "list") {
      const [fname, ...params] = target.items.map((d) => (d.kind === "symbol" ? d.name : ""));
      if (body?.kind === "symbol" && body.name === "...") {
        throw new SchemeError("...: bad use of '...' syntactic keyword");
      }
      this.globals.set(fname ?? "", { params, body: body ?? target });
    } else if (target?.kind === "symbol") {
      this.globals.set(target.name, this.value(body, new Map()));
    }
  }

  private probar(args: readonly Datum[], env: ReadonlyMap<string, Value>): void {
    const first = args[0];
    const description = first?.kind === "string" ? first.value : "";
    const expected = written(this.value(args[2], env));
    let obtained: string;
    try {
      obtained = written(this.value(args[1], env));
    } catch (error) {
      if (!(error instanceof SchemeError)) throw error;
      this.output += RECORD(false, description, `error: ${error.message}`, expected);
      return;
    }
    this.output += RECORD(obtained === expected, description, obtained, expected);
  }

  private apply(name: string, values: Value[]): Value {
    const numbers = (): number[] =>
      values.map((v) => {
        if (typeof v !== "number")
          throw new SchemeError(`${name}: argumento de tipo incorrecto (se esperaba number): ${written(v)}`);
        return v;
      });
    switch (name) {
      case "+":
        return numbers().reduce((a, b) => a + b, 0);
      case "*":
        return numbers().reduce((a, b) => a * b, 1);
      case "-": {
        const [first = 0, ...rest] = numbers();
        return rest.length === 0 ? -first : rest.reduce((a, b) => a - b, first);
      }
      case "=": {
        const [a, b] = numbers();
        return a === b;
      }
      case "car": {
        const [list] = values;
        if (!Array.isArray(list) || list.length === 0) {
          throw new SchemeError(`car: argumento de tipo incorrecto (se esperaba pair): ${written(list ?? [])}`);
        }
        return list[0] ?? [];
      }
      default: {
        const procedure = this.globals.get(name);
        if (procedure === undefined || typeof procedure !== "object" || !("params" in procedure)) {
          throw new SchemeError(`variable no definida: ${name}`);
        }
        const env = new Map(procedure.params.map((p, i): [string, Value] => [p, values[i] ?? 0]));
        return this.value(procedure.body, env);
      }
    }
  }
}

export class MiniScheme implements SchemeEvaluator, Stoppable {
  /** Sources evaluated so far, in order (for assertions). */
  readonly sources: string[] = [];
  private stopCurrent: (() => void) | null = null;

  evaluate(source: string, options?: EvaluateOptions): Promise<Evaluation> {
    this.sources.push(source);
    let data: readonly Datum[];
    try {
      data = readScheme(source).data;
    } catch (error) {
      return Promise.resolve({
        status: "error",
        forms: [],
        output: "",
        message: `error de sintaxis: ${(error as Error).message}`,
      });
    }
    const interpreter = new Interpreter();
    const forms: FormResult[] = [];
    for (const datum of data) {
      interpreter.output = "";
      try {
        const value = interpreter.evaluate(datum);
        forms.push({ values: value === undefined ? [] : [written(value)], output: interpreter.output });
      } catch (error) {
        if (error instanceof Forever) return this.hang(options?.timeoutMs ?? 20_000);
        if (!(error instanceof SchemeError)) throw error;
        return Promise.resolve({ status: "error", forms, output: interpreter.output, message: error.message });
      }
    }
    return Promise.resolve({ status: "ok", forms });
  }

  stop(): void {
    this.stopCurrent?.();
  }

  private hang(timeoutMs: number): Promise<Evaluation> {
    return new Promise((resolve) => {
      const timer = setTimeout(() => {
        this.stopCurrent = null;
        resolve({ status: "interrupted", reason: "timeout", detail: `${String(timeoutMs / 1000)} s` });
      }, timeoutMs);
      this.stopCurrent = () => {
        clearTimeout(timer);
        this.stopCurrent = null;
        resolve({ status: "interrupted", reason: "stopped", detail: "" });
      };
    });
  }
}
