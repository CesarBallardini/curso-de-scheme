// What the site's build adds to the course's Markdown and to VitePress:
// formulas, diagrams, and the search box tuned for the course.

import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import MarkdownIt from "markdown-it";
import type { MarkdownEnv } from "vitepress";
import { beforeAll, describe, expect, it } from "vitest";
import { createDotRenderer } from "../../../src/adapters/graphviz/dot.ts";
import { courseMarkdown } from "../../../src/adapters/markdown-it/course-plugin.ts";
import { diagramFences, type DotRenderer } from "../../../src/adapters/markdown-it/diagrams.ts";
import { installMath } from "../../../src/adapters/markdown-it/math.ts";
import { schemeMarkdown } from "../../../src/adapters/markdown-it/plugin.ts";
import { courseSearchOptions, patchSearchBox, searchOrderPlugin } from "../../../src/adapters/vitepress/search.ts";
import { BOX_AND_POINTER_STYLE, PLAIN_STYLE } from "../../../src/core/diagrams/dot-style.ts";

const root = fileURLToPath(new URL("../../..", import.meta.url));
let renderDot: DotRenderer;

beforeAll(async () => {
  renderDot = await createDotRenderer();
});

function withMath(): MarkdownIt {
  const md = new MarkdownIt();
  installMath(md);
  return md;
}

describe("formulas", () => {
  it("typeset inline formulas at build time, out of Vue's reach", () => {
    const html = withMath().render("Sea $\\lambda x.M$ un término.");
    expect(html).toMatch(/^<p>Sea <span v-pre><span class="katex">/);
    expect(html).toContain('<annotation encoding="application/x-tex">\\lambda x.M</annotation>');
  });

  it("typeset display formulas at build time, out of Vue's reach", () => {
    const html = withMath().render("$$\n((\\lambda x.M)\\ N) \\to_\\beta [N/x]M\n$$\n");
    expect(html).toMatch(/^<p v-pre class="katex-block">/);
    expect(html).toContain('<span class="katex-display">');
  });

  it("fail the build on a formula KaTeX cannot read, with KaTeX's message", () => {
    const failure = /^KaTeX: ParseError: KaTeX parse error: .+ in \$\\frac\{1\}\$$/;
    expect(() => withMath().render("Mal: $\\frac{1}$.")).toThrow(failure);
    expect(() => withMath().render("$$\n\\frac{1}\n$$\n")).toThrow(/^KaTeX: ParseError: KaTeX parse error: /);
    expect(() => withMath().render("Dentro de la línea, $$\\frac{1}$$ también.")).toThrow(failure);
  });

  it("leave a lone dollar alone", () => {
    expect(withMath().render("Cuesta $5.")).toBe("<p>Cuesta $5.</p>\n");
  });
});

describe("diagram fences", () => {
  const render = (source: string, dot: DotRenderer = renderDot): string => {
    const md = new MarkdownIt();
    schemeMarkdown(md, [], diagramFences(dot));
    return md.render(source);
  };

  it("leave a Mermaid diagram to the browser's component", () => {
    expect(render("```mermaid\ngraph LR\n  A --> B\n```\n")).toBe(
      `<DiagramaMermaid codigo="${encodeURIComponent("graph LR\n  A --> B\n")}" />\n`,
    );
  });

  it("draw a DOT diagram into SVG at build time, in the course's font and the page's colour", () => {
    const html = render('```dot\ndigraph { a -> b [label="⏚"] }\n```\n');
    expect(html).toMatch(/^<div class="diagrama-dot" v-pre><svg /);
    expect(html).toContain('font-family="JuliaMono, monospace"');
    expect(html).toContain("⏚");
    expect(html).toContain('stroke="currentColor"');
    expect(html).not.toContain("<!--");
    expect(html).not.toContain("<?xml");
  });

  it("draw with the style the flags ask for", () => {
    const styles: unknown[] = [];
    const spy: DotRenderer = (source, style) => {
      styles.push(style);
      return renderDot(source, style);
    };
    render("```dot\ndigraph { a }\n```\n\n```dot cajas\ndigraph { a }\n```\n", spy);
    expect(styles).toEqual([PLAIN_STYLE, BOX_AND_POINTER_STYLE]);
    expect(() => render("```dot redondo\ndigraph { a }\n```\n")).toThrow("unknown flag redondo");
  });

  it("fail the build on a diagram Graphviz cannot draw", () => {
    expect(() => render("```dot\ndigraph { a -> }\n```\n")).toThrow(/^Graphviz: .*syntax error/);
  });

  it("draw a list in a row with every cdr arrow, a dot at its tail", () => {
    const html = render(
      [
        "```dot cajas",
        "digraph {",
        "  { rank=same; p q }",
        '  p [label="<car> 1|<cdr> "]',
        '  q [label="<car> 2|<cdr> ⏚"]',
        "  p:cdr:c -> q",
        "}",
        "```",
        "",
      ].join("\n"),
    );
    // The cdr arrow, and the pointer from the last cdr to its ground symbol.
    expect(html.match(/class="edge"/g)).toHaveLength(2);
    expect(html).toContain("<ellipse");
    expect(html).toContain("⏚");
  });

  it("fail the build when Graphviz loses an edge, as it does between records side by side", () => {
    const source = [
      "```dot",
      "digraph {",
      "  { rank=same; p q }",
      '  p [shape=record, label="<car> 1|<cdr> "]',
      '  q [shape=record, label="2"]',
      "  p:cdr:c -> q",
      "}",
      "```",
      "",
    ].join("\n");
    expect(() => render(source)).toThrow(/^Graphviz: .*(flat edge between adjacent nodes|lost p q edge)/);
  });
});

/** A file of the repository, with LF line endings whatever the checkout wrote. */
const text = (path: string): string => readFileSync(new URL(path, import.meta.url), "utf8").replace(/\r\n/g, "\n");

describe("the box-and-pointer diagrams of the site", () => {
  const md = (): MarkdownIt => {
    const it = new MarkdownIt();
    courseMarkdown(root, renderDot)(it);
    return it;
  };
  const fences = (path: string): string[] =>
    [...text(path).matchAll(/```dot cajas\n[\s\S]*?\n```\n/g)].map((m) => m[0]);

  it("draw every arrow and every ground of the notation page", () => {
    const examples = fences("../../../docs/notacion.md");
    expect(examples.length).toBeGreaterThanOrEqual(3);
    for (const example of examples) {
      const html = md().render(example);
      // Every arrow of the source, and a pointer to a ground symbol for every empty list.
      const pointers = (example.match(/->/g)?.length ?? 0) + (example.match(/⏚/g)?.length ?? 0);
      expect(html.match(/class="edge"/g)?.length ?? 0).toBe(pointers);
    }
  });
});

describe("the box-and-pointer example of the README", () => {
  it("renders with the course's Markdown", () => {
    const readme = text("../../../README.md");
    const example = /```dot cajas\n[\s\S]*?\n```\n/.exec(readme)?.[0];
    expect(example).toBeDefined();
    const md = new MarkdownIt();
    courseMarkdown(root, renderDot)(md);
    const html = md.render(example ?? "");
    expect(html).toContain('<div class="diagrama-dot" v-pre><svg');
    expect(html).toContain("⏚");
  });
});

describe("the search box", () => {
  const { miniSearch, _render } = courseSearchOptions();
  const md = { render: (src: string) => `<p>${src}</p>` } as unknown as Parameters<NonNullable<typeof _render>>[2];
  const env = (relativePath: string, frontmatter?: Record<string, unknown>): MarkdownEnv => ({
    path: `/x/${relativePath}`,
    relativePath,
    cleanUrls: false,
    ...(frontmatter === undefined ? {} : { frontmatter }),
  });

  it("reads words without accents, and indexes no stop words", () => {
    expect(miniSearch?.options?.processTerm?.("Función")).toBe("funcion");
    expect(miniSearch?.options?.processTerm?.("de")).toBeNull();
    expect(miniSearch?.searchOptions?.processTerm?.("Árbol")).toBe("arbol");
  });

  it("indexes no solutions page, and no page that opts out", async () => {
    expect(await _render?.("texto", env("parte-1/capitulo-01/index.md"), md)).toBe("<p>texto</p>");
    expect(await _render?.("texto", env("parte-1/capitulo-01/soluciones-1-1.md"), md)).toBe("");
    expect(await _render?.("texto", env("notacion.md", { search: false }), md)).toBe("");
  });

  it("patches VitePress's search box to list its results in the order of the course", () => {
    const path = fileURLToPath(
      new URL(
        "../../../node_modules/vitepress/dist/client/theme-default/components/VPLocalSearchBox.vue",
        import.meta.url,
      ),
    );
    const patched = patchSearchBox(readFileSync(path, "utf8"));
    expect(patched).toContain('import { inCourseOrder as __enOrdenDelCurso } from "virtual:curso/orden-de-busqueda"');
    expect(patched).toContain(
      "results.value = __enOrdenDelCurso(index.search(filterTextValue).slice(0, 16), theme.value.sidebar ?? [], vitePressData.site.value.base)",
    );
    expect(() => patchSearchBox('<script lang="ts" setup>\nresults.value = index.search(x)\n</script>')).toThrow(
      "VPLocalSearchBox.vue no longer has the line searchOrderPlugin rewrites",
    );
  });

  it("is a Vite plugin that resolves the ordering module and patches only the search box", () => {
    const plugin = searchOrderPlugin();
    const call = (hook: unknown, ...args: unknown[]): unknown =>
      (hook as (...a: unknown[]) => unknown).call({}, ...args);
    expect(call(plugin.resolveId, "virtual:curso/orden-de-busqueda")).toBe(
      fileURLToPath(new URL("../../../src/core/search/course-order.ts", import.meta.url)),
    );
    expect(call(plugin.resolveId, "vue")).toBeNull();
    expect(call(plugin.transform, "code", "/x/Other.vue")).toBeNull();
    expect(() => call(plugin.transform, "code", "/x/VPLocalSearchBox.vue")).toThrow("no longer has the line");
  });
});
