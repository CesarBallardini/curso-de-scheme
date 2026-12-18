import { describe, expect, it } from "vitest";
import { codeBlocks, directiveUses } from "../../../src/core/markdown/blocks.ts";

const PAGE = `# Página

\`\`\`scheme
(+ 1 2)
\`\`\`

::: contraejemplo
\`\`\`scheme
(set! x 1)
\`\`\`
:::

::: ejercicio 1-5-01 Área
~~~scheme sin-ejecutar
(f)
~~~
:::

\`\`\`haskell{2}
f :: Int
\`\`\`

\`\`\`\`md
\`\`\`scheme
::: no es un contenedor
\`\`\`
\`\`\`\`
`;

describe("codeBlocks", () => {
  it("finds every fence with its language, flags, line and containers", () => {
    expect(codeBlocks(PAGE)).toEqual([
      { lang: "scheme", flags: [], code: "(+ 1 2)", line: 3, containers: [] },
      { lang: "scheme", flags: [], code: "(set! x 1)", line: 8, containers: ["contraejemplo"] },
      { lang: "scheme", flags: ["sin-ejecutar"], code: "(f)", line: 14, containers: ["ejercicio"] },
      { lang: "haskell", flags: [], code: "f :: Int", line: 19, containers: [] },
      { lang: "md", flags: [], code: "```scheme\n::: no es un contenedor\n```", line: 23, containers: [] },
    ]);
  });
});

describe("directiveUses", () => {
  it("lists the ::: directives outside code", () => {
    expect(directiveUses(PAGE)).toEqual([
      { name: "contraejemplo", argument: "", line: 7 },
      { name: "ejercicio", argument: "1-5-01 Área", line: 13 },
    ]);
  });
});
