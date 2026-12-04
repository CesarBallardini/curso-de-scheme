// Applies a list of rules to a unit of Scheme source.

import { readScheme, SchemeReadError } from "../sexp/reader.ts";
import { boundNames, walkCode } from "../sexp/walk.ts";
import type { Finding, Rule } from "./rule.ts";

/** A piece of Scheme to check: a file, a section of one, or a Markdown block. */
export interface SchemeUnit {
  /** Where the unit comes from, for messages (a path, maybe with a section). */
  readonly label: string;
  readonly source: string;
  /** Added to every line number, so a block reports lines of its page. */
  readonly lineOffset?: number;
  /** False for a block that is shown but never run; true when left out. */
  readonly runnable?: boolean;
  /** False when an undefined name is the point (a row expected to fail); true when left out. */
  readonly checksNames?: boolean;
}

export interface UnitFindings {
  readonly label: string;
  readonly findings: readonly Finding[];
}

export function applyRules(unit: SchemeUnit, rules: readonly Rule[]): UnitFindings {
  const offset = unit.lineOffset ?? 0;
  let findings: Finding[];
  try {
    const { data } = readScheme(unit.source);
    const context = {
      definedNames: boundNames(data),
      runnable: unit.runnable ?? true,
      checksNames: unit.checksNames ?? true,
    };
    findings = [];
    walkCode(data, (visit) => {
      for (const rule of rules) findings.push(...rule.check(visit, context));
    });
  } catch (error) {
    if (!(error instanceof SchemeReadError)) throw error;
    findings = [{ rule: "read", message: error.message, line: error.line }];
  }
  return {
    label: unit.label,
    findings: findings.map((f) => ({ ...f, line: f.line + offset })),
  };
}
