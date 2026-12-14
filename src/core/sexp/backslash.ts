// Whether a backslash typed in a code editor stands for λ. In R5RS a
// backslash appears only in a character (#\a) and inside a string ("\"" and
// "\\"), so anywhere else in code it can only mean the λ of a lambda term
// written as data, '(λ x M). Strings, comments (; to the end of the line, and
// the #| |# blocks of R7RS, which Hoot reads) and a character keep it.

type State = "code" | "string" | "line-comment" | "block-comment";

/** Whether a backslash typed right after `before` (the code up to the cursor) writes λ. */
export function backslashWritesLambda(before: string): boolean {
  let state: State = "code";
  let depth = 0;
  let index = 0;
  while (index < before.length) {
    const char = before.charAt(index);
    const pair = before.slice(index, index + 2);
    if (state === "code") {
      if (pair === "#\\") {
        // The character's own text: after #\ comes the character, which may
        // be a backslash itself (#\\). A cursor right there types it.
        if (index + 2 >= before.length) return false;
        index += 3;
        continue;
      }
      if (pair === "#|") {
        state = "block-comment";
        depth = 1;
        index += 2;
        continue;
      }
      if (char === "#" && index === before.length - 1) return false;
      if (char === ";") state = "line-comment";
      else if (char === '"') state = "string";
      index += 1;
    } else if (state === "string") {
      if (char === "\\") index += 2;
      else {
        if (char === '"') state = "code";
        index += 1;
      }
    } else if (state === "line-comment") {
      if (char === "\n") state = "code";
      index += 1;
    } else if (pair === "|#" || pair === "#|") {
      depth += pair === "#|" ? 1 : -1;
      if (depth === 0) state = "code";
      index += 2;
    } else index += 1;
  }
  return state === "code";
}
