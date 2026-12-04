// The result of one check (examples, exercises, purity, R5RS, catalogue), as
// the reporters print it.

export interface ReportSection {
  /** What was checked: a file, a page block, a chapter. */
  readonly label: string;
  /** Problems that make the check fail. */
  readonly problems: readonly string[];
  /** Information that does not fail the check. */
  readonly notes: readonly string[];
}

export interface CheckReport {
  readonly check: string;
  readonly sections: readonly ReportSection[];
  /** One line saying what was checked and how many problems were found. */
  readonly summary: string;
}

export function isPassing(report: CheckReport): boolean {
  return report.sections.every((section) => section.problems.length === 0);
}

export function problemCount(report: CheckReport): number {
  return report.sections.reduce((total, section) => total + section.problems.length, 0);
}

export function section(label: string, problems: readonly string[], notes: readonly string[] = []): ReportSection {
  return { label, problems, notes };
}

export function report(check: string, sections: readonly ReportSection[], what: string): CheckReport {
  const draft = { check, sections, summary: "" };
  const problems = problemCount(draft);
  const plural = problems === 1 ? "problem" : "problems";
  return { ...draft, summary: `${check}: ${what}, ${String(problems)} ${plural}` };
}
