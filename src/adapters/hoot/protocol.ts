// The reply of hoot/runner.scm's `run`: items separated by U+001E, each a tag
// character and its text: "v" a written value, "o" captured output, "e" an
// error (the run stops there), "f" the end of one top-level form.

import { isFields } from "../../core/guards.ts";
import type { Evaluation, FormResult } from "../../core/results/evaluation.ts";

const SEPARATOR = "\u001e";

export function decodeReply(reply: string): Evaluation {
  const forms: FormResult[] = [];
  let values: string[] = [];
  let output = "";
  for (const item of reply === "" ? [] : reply.split(SEPARATOR)) {
    const tag = item[0];
    const text = item.slice(1);
    if (tag === "v") {
      values.push(text);
    } else if (tag === "o") {
      output += text;
    } else if (tag === "f") {
      forms.push({ values, output });
      values = [];
      output = "";
    } else if (tag === "e") {
      return { status: "error", forms, output, message: text };
    }
  }
  return { status: "ok", forms };
}

/** Hoot's string results: a JS string, or a MutableString wrapper. */
export interface HootString {
  readonly reflector: { string_value(value: unknown): string };
}

function isHootString(value: unknown): value is HootString {
  return isFields(value) && isFields(value.reflector) && typeof value.reflector.string_value === "function";
}

export function hootString(value: unknown): string {
  if (typeof value === "string") return value;
  if (isHootString(value)) return value.reflector.string_value(value);
  throw new TypeError(`runner.wasm returned ${String(value)}, not a string`);
}
