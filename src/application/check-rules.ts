// Applies a list of static rules (purity, R5RS) to the Scheme of Part I.

import { applyRules } from "../core/checks/apply-rules.ts";
import type { Rule } from "../core/checks/rule.ts";
import { report, section, type CheckReport } from "../core/report.ts";
import { partOneUnits, type PartOneSources } from "./part-one-units.ts";

export function checkRules(
  check: string,
  rules: readonly Rule[],
  sources: PartOneSources,
  filter?: string,
): CheckReport {
  const units = partOneUnits(sources, filter);
  const sections = units.map((unit) => {
    const result = applyRules(unit, rules);
    return section(
      result.label,
      result.findings.map((f) => `line ${String(f.line)}: [${f.rule}] ${f.message}`),
    );
  });
  return report(check, sections, `${String(units.length)} files and blocks`);
}
