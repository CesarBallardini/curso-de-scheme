// A difference against the registry: a known deviation (a rule of its kind
// matches and the registry lists the file), a known kind in a file the
// registry does not list yet, or a new deviation. The last two fail
// `make racket`, with the text to add to plan/desvios-r5rs.md.

import { observedText, type Difference } from "./difference.ts";
import type { Registry } from "./registry.ts";
import type { DeviationRule } from "./rules.ts";

export const REGISTRY_PATH = "plan/desvios-r5rs.md";

export type Classification =
  | { readonly kind: "known"; readonly clave: string }
  /** Rules of these keys match, but none of their rows lists the file. */
  | { readonly kind: "unlisted"; readonly claves: readonly string[] }
  | { readonly kind: "new" };

export function classify(difference: Difference, registry: Registry, rules: readonly DeviationRule[]): Classification {
  const claves = rules.filter((rule) => rule.matches(difference)).map((rule) => rule.clave);
  const listed = claves.find((clave) =>
    registry.rows.some((row) => row.clave === clave && row.ids.includes(difference.id)),
  );
  if (listed !== undefined) return { kind: "known", clave: listed };
  return claves.length > 0 ? { kind: "unlisted", claves } : { kind: "new" };
}

/** Every rule needs its row in the registry: a rule without one is a mistake of the tool. */
export function rulesWithoutRow(registry: Registry, rules: readonly DeviationRule[]): string[] {
  return rules
    .filter((rule) => !registry.rows.some((row) => row.clave === rule.clave))
    .map((rule) => `the rule ${rule.clave} has no row in ${REGISTRY_PATH}`);
}

const MAX_FORM = 100;

/** A form on one line, cut short. */
export function shortForm(form: string, max = MAX_FORM): string {
  const line = form.replace(/\s+/g, " ").trim();
  return line.length <= max ? line : `${line.slice(0, max - 1)}…`;
}

/** The comparison as the report shows it. */
export function differenceText(difference: Difference): string {
  const against = difference.solution === null ? "" : ` (${difference.solution})`;
  return (
    `line ${String(difference.line)}${against}: ${shortForm(difference.form)}: ` +
    `Hoot ⇒ ${observedText(difference.hoot)}, Racket ⇒ ${observedText(difference.racket)}`
  );
}

const cell = (text: string): string => `\`${text.replace(/\|/g, "\\|")}\``;

/** A row of the registry, ready to paste, with what only a person can fill in marked «?». */
export function registryRow(difference: Difference): string {
  return [
    "",
    cell("?"),
    cell(shortForm(difference.form)),
    cell(observedText(difference.racket)),
    cell(observedText(difference.hoot)),
    "?: completar la sección del informe",
    cell(difference.id),
    "",
  ]
    .join(" | ")
    .trim();
}

/** The line of the report for a classified difference. */
export function classifiedText(difference: Difference, classification: Classification): string {
  const text = differenceText(difference);
  switch (classification.kind) {
    case "known":
      return `${text} [${classification.clave}]`;
    case "unlisted":
      return (
        `${text}: a known kind (${classification.claves.join(", ")}) in a file its row does not list: ` +
        `add \`${difference.id}\` to «Dónde» of the row ${classification.claves[0] ?? ""} of ${REGISTRY_PATH}`
      );
    case "new":
      return `${text}: a new deviation; add a row to ${REGISTRY_PATH} and a rule to src/core/deviations/rules.ts: ${registryRow(difference)}`;
  }
}
