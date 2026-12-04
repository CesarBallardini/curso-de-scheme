// Spanish wording for the evaluator messages that stay in English (the
// reader's and the expander's). Each rule replaces the part of the message it
// matches; adding a translation means adding a rule.

interface ErrorRule {
  readonly pattern: RegExp;
  readonly text: string;
}

export const ERROR_RULES: readonly ErrorRule[] = [
  {
    pattern: /^.*bad use of '\.\.\.' syntactic keyword.*$/,
    text: "falta completar: reemplazar `...` por el código que corresponde",
  },
  {
    pattern: /read: unexpected end of input.*$/,
    text: "falta cerrar un paréntesis o unas comillas",
  },
];

export function errorText(message: string): string {
  const rule = ERROR_RULES.find((r) => r.pattern.test(message));
  return rule === undefined ? message : message.replace(rule.pattern, rule.text);
}
