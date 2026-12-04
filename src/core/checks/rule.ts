// A static check over Scheme code is a list of rules. Each rule looks at one
// visit of the code walker and returns what it found; adding a check means
// adding a rule to a list, not editing the code that applies them.

import type { Visit } from "../sexp/walk.ts";

export interface Finding {
  readonly rule: string;
  readonly message: string;
  readonly line: number;
}

export interface RuleContext {
  /** Every name the unit under check binds (definitions, parameters, let variables). */
  readonly definedNames: ReadonlySet<string>;
  /** False for a block the site shows but never runs (```` ```scheme sin-ejecutar ````). */
  readonly runnable: boolean;
  /** False for code whose names may be undefined on purpose: a row expected to fail. */
  readonly checksNames: boolean;
}

export interface Rule {
  readonly id: string;
  readonly description: string;
  check(visit: Visit, context: RuleContext): readonly Finding[];
}

export function finding(rule: Rule, message: string, line: number): Finding {
  return { rule: rule.id, message, line };
}
