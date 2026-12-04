// Mermaid, loaded on the client only, the first time a page shows a
// diagram. Its labels may hold KaTeX between $$…$$ (the lambda calculus's
// reduction graphs): Mermaid typesets them with the KaTeX the site bundles,
// in KaTeX's own HTML and fonts (forceLegacyMathML), like the formulas of
// the text. Nothing comes from a CDN.

import mermaid from "mermaid";

export const MERMAID_FONT_FAMILY = "JuliaMono, monospace";

let drawn = 0;

/** The diagram as SVG, in the page's light or dark colours. */
export async function renderMermaid(source: string, dark: boolean): Promise<string> {
  // Mermaid measures its labels while it lays them out: the faces of the
  // font that cover the diagram's characters have to be loaded first.
  await document.fonts.load(`16px JuliaMono`, source);
  mermaid.initialize({
    startOnLoad: false,
    securityLevel: "strict",
    theme: dark ? "dark" : "default",
    fontFamily: MERMAID_FONT_FAMILY,
    themeVariables: { fontFamily: MERMAID_FONT_FAMILY },
    legacyMathML: true,
    forceLegacyMathML: true,
  });
  drawn += 1;
  const { svg } = await mermaid.render(`diagrama-mermaid-${String(drawn)}`, source);
  return svg;
}
