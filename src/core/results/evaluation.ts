// What evaluating a piece of Scheme gives back, form by form.

export interface FormResult {
  /** The written (`write`) form of each value; empty for a `define`. */
  readonly values: readonly string[];
  /** Text the form printed (the course library's test records included). */
  readonly output: string;
}

export type Evaluation =
  | { readonly status: "ok"; readonly forms: readonly FormResult[] }
  | {
      readonly status: "error";
      /** The forms evaluated before the one that failed. */
      readonly forms: readonly FormResult[];
      /** What the failing form printed before failing. */
      readonly output: string;
      readonly message: string;
    }
  | {
      readonly status: "interrupted";
      readonly reason: "stopped" | "timeout" | "unavailable";
      /** The time limit for a timeout; the load error for "unavailable". */
      readonly detail: string;
    };

/** Every form's output, in order, including a failing form's partial output. */
export function allOutput(evaluation: Evaluation): string[] {
  if (evaluation.status === "interrupted") return [];
  const outputs = evaluation.forms.map((f) => f.output);
  return evaluation.status === "error" ? [...outputs, evaluation.output] : outputs;
}
