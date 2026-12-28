// VitePress configuration of the course site, published on GitHub Pages at
// https://katra.ballardini.com.ar/curso-de-scheme/ (hence the base). The
// build fails on a dead link (VitePress's default) and on an unknown
// `::: ejercicio`/`::: solucion`/`::: ejemplo` id (src/adapters/markdown-it),
// on a formula KaTeX cannot read and on a ```dot diagram Graphviz cannot draw.
// The search box and the assistant («Preguntar al curso») are tuned for the
// course in src/adapters/vitepress/.

import { fileURLToPath } from "node:url";
import type MarkdownIt from "markdown-it";
import { defineConfig } from "vitepress";
import { createDotRenderer } from "../../src/adapters/graphviz/dot.ts";
import { courseMarkdown } from "../../src/adapters/markdown-it/course-plugin.ts";
import { assistantIndexPlugin, writeAssistantIndex } from "../../src/adapters/vitepress/assistant-index.ts";
import { courseSearchOptions, searchOrderPlugin } from "../../src/adapters/vitepress/search.ts";
import { earlyColumnsScript } from "../../src/core/site/columns.ts";

const root = fileURLToPath(new URL("../..", import.meta.url));
// Graphviz (WebAssembly) loads asynchronously; the Markdown plugin is synchronous.
const renderDot = await createDotRenderer();

export default defineConfig({
  lang: "es-AR",
  title: "Curso de Scheme",
  description:
    "Programación funcional con Scheme, para Paradigmas de Programación (UTN). Cada ejemplo se ejecuta en el navegador.",
  base: "/curso-de-scheme/",
  lastUpdated: false,
  // The column buttons' classes, on <html> before the first paint.
  head: [["script", {}, earlyColumnsScript()]],
  markdown: {
    // VitePress types its renderer with its own copy of the markdown-it types.
    config: (md) => {
      courseMarkdown(root, renderDot)(md as unknown as MarkdownIt);
    },
  },
  vite: {
    // No live reload: `make docs-serve` picks up every change, and the page shows it on F5.
    // Course files change often while sections are written, and a reload loses the editors.
    // DOCS_HMR=1 turns live reload back on.
    server: { hmr: process.env.DOCS_HMR === "1" },
    worker: { format: "es" },
    plugins: [searchOrderPlugin(), assistantIndexPlugin(root)],
  },
  buildEnd: (site) => writeAssistantIndex(site, root),
  themeConfig: {
    nav: [
      { text: "Presentación", link: "/" },
      { text: "Parte I", link: "/parte-1/" },
    ],
    sidebar: [
      { text: "Presentación", link: "/" },
      {
        text: "Parte I — Programación funcional pura",
        link: "/parte-1/",
        items: [
          {
            text: "Capítulo 1 — Arranque rápido",
            link: "/parte-1/capitulo-01-arranque-rapido/",
            // One entry per section, linking to its page (seccion-1-M), with its practice and
            // solutions pages under it.
            items: [
              {
                text: "1.1 El intérprete",
                link: "/parte-1/capitulo-01-arranque-rapido/seccion-1-1",
                items: [
                  { text: "Práctica 1.1", link: "/parte-1/capitulo-01-arranque-rapido/practica-1-1" },
                  { text: "Soluciones 1.1", link: "/parte-1/capitulo-01-arranque-rapido/soluciones-1-1" },
                ],
              },
              {
                text: "1.2 Datos simples",
                link: "/parte-1/capitulo-01-arranque-rapido/seccion-1-2",
                items: [
                  { text: "Práctica 1.2", link: "/parte-1/capitulo-01-arranque-rapido/practica-1-2" },
                  { text: "Soluciones 1.2", link: "/parte-1/capitulo-01-arranque-rapido/soluciones-1-2" },
                ],
              },
              {
                text: "1.3 Datos compuestos",
                link: "/parte-1/capitulo-01-arranque-rapido/seccion-1-3",
                items: [
                  { text: "Práctica 1.3", link: "/parte-1/capitulo-01-arranque-rapido/practica-1-3" },
                  { text: "Soluciones 1.3", link: "/parte-1/capitulo-01-arranque-rapido/soluciones-1-3" },
                ],
              },
              {
                text: "1.4 Formas",
                link: "/parte-1/capitulo-01-arranque-rapido/seccion-1-4",
                items: [
                  { text: "Práctica 1.4", link: "/parte-1/capitulo-01-arranque-rapido/practica-1-4" },
                  { text: "Soluciones 1.4", link: "/parte-1/capitulo-01-arranque-rapido/soluciones-1-4" },
                ],
              },
              {
                text: "1.5 Procedimientos",
                link: "/parte-1/capitulo-01-arranque-rapido/seccion-1-5",
                items: [
                  { text: "Práctica 1.5", link: "/parte-1/capitulo-01-arranque-rapido/practica-1-5" },
                  { text: "Soluciones 1.5", link: "/parte-1/capitulo-01-arranque-rapido/soluciones-1-5" },
                ],
              },
              {
                text: "1.6 Condicionales",
                link: "/parte-1/capitulo-01-arranque-rapido/seccion-1-6",
                items: [
                  { text: "Práctica 1.6", link: "/parte-1/capitulo-01-arranque-rapido/practica-1-6" },
                  { text: "Soluciones 1.6", link: "/parte-1/capitulo-01-arranque-rapido/soluciones-1-6" },
                ],
              },
              {
                text: "1.7 Variables léxicas",
                link: "/parte-1/capitulo-01-arranque-rapido/seccion-1-7",
                items: [
                  { text: "Práctica 1.7", link: "/parte-1/capitulo-01-arranque-rapido/practica-1-7" },
                  { text: "Soluciones 1.7", link: "/parte-1/capitulo-01-arranque-rapido/soluciones-1-7" },
                ],
              },
              {
                text: "1.8 Primera recursión",
                link: "/parte-1/capitulo-01-arranque-rapido/seccion-1-8",
                items: [
                  { text: "Práctica 1.8", link: "/parte-1/capitulo-01-arranque-rapido/practica-1-8" },
                  { text: "Soluciones 1.8", link: "/parte-1/capitulo-01-arranque-rapido/soluciones-1-8" },
                ],
              },
              {
                text: "1.9 Otras formas",
                link: "/parte-1/capitulo-01-arranque-rapido/seccion-1-9",
                items: [
                  { text: "Práctica 1.9", link: "/parte-1/capitulo-01-arranque-rapido/practica-1-9" },
                  { text: "Soluciones 1.9", link: "/parte-1/capitulo-01-arranque-rapido/soluciones-1-9" },
                ],
              },
            ],
          },
          {
            text: "Capítulo 2 — Funciones y transparencia referencial",
            link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/",
            // One entry per section, linking to its page (seccion-2-M), with its practice and
            // solutions pages under it.
            items: [
              {
                text: "2.1 Expresiones y sentencias",
                link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-1",
                items: [
                  {
                    text: "Práctica 2.1",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/practica-2-1",
                  },
                  {
                    text: "Soluciones 2.1",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/soluciones-2-1",
                  },
                ],
              },
              {
                text: "2.2 El orden de evaluación no importa",
                link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-2",
                items: [
                  {
                    text: "Práctica 2.2",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/practica-2-2",
                  },
                  {
                    text: "Soluciones 2.2",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/soluciones-2-2",
                  },
                ],
              },
              {
                text: "2.3 Transparencia referencial",
                link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-3",
                items: [
                  {
                    text: "Práctica 2.3",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/practica-2-3",
                  },
                  {
                    text: "Soluciones 2.3",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/soluciones-2-3",
                  },
                ],
              },
              {
                text: "2.4 Interfaces manifiestas",
                link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-4",
                items: [
                  {
                    text: "Práctica 2.4",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/practica-2-4",
                  },
                  {
                    text: "Soluciones 2.4",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/soluciones-2-4",
                  },
                ],
              },
              {
                text: "2.5 Definir funciones",
                link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-5",
                items: [
                  {
                    text: "Práctica 2.5",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/practica-2-5",
                  },
                  {
                    text: "Soluciones 2.5",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/soluciones-2-5",
                  },
                ],
              },
              {
                text: "2.6 El modelo de sustitución",
                link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-6",
                items: [
                  {
                    text: "Práctica 2.6",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/practica-2-6",
                  },
                  {
                    text: "Soluciones 2.6",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/soluciones-2-6",
                  },
                ],
              },
              {
                text: "2.7 Razonamiento ecuacional",
                link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-7",
                items: [
                  {
                    text: "Práctica 2.7",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/practica-2-7",
                  },
                  {
                    text: "Soluciones 2.7",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/soluciones-2-7",
                  },
                ],
              },
              {
                text: "2.8 Contratos",
                link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-8",
                items: [
                  {
                    text: "Práctica 2.8",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/practica-2-8",
                  },
                  {
                    text: "Soluciones 2.8",
                    link: "/parte-1/capitulo-02-funciones-y-transparencia-referencial/soluciones-2-8",
                  },
                ],
              },
            ],
          },
          {
            text: "Capítulo 3 — Recursión sobre secuencias, conjuntos y funciones finitas",
            link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/",
            // One entry per section, linking to its page (seccion-3-M), with its practice and
            // solutions pages under it.
            items: [
              {
                text: "3.1 Listas como secuencias",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-1",
                items: [
                  {
                    text: "Práctica 3.1",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-1",
                  },
                  {
                    text: "Soluciones 3.1",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-1",
                  },
                ],
              },
              {
                text: "3.2 Seleccionar elementos",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-2",
                items: [
                  {
                    text: "Práctica 3.2",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-2",
                  },
                  {
                    text: "Soluciones 3.2",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-2",
                  },
                ],
              },
              {
                text: "3.3 Concatenar",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-3",
                items: [
                  {
                    text: "Práctica 3.3",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-3",
                  },
                  {
                    text: "Soluciones 3.3",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-3",
                  },
                ],
              },
              {
                text: "3.4 Reducir",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-4",
                items: [
                  {
                    text: "Práctica 3.4",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-4",
                  },
                  {
                    text: "Soluciones 3.4",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-4",
                  },
                ],
              },
              {
                text: "3.5 Transformar y filtrar elemento a elemento",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-5",
                items: [
                  {
                    text: "Práctica 3.5",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-5",
                  },
                  {
                    text: "Soluciones 3.5",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-5",
                  },
                ],
              },
              {
                text: "3.6 Generar, comparar y ordenar",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-6",
                items: [
                  {
                    text: "Práctica 3.6",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-6",
                  },
                  {
                    text: "Soluciones 3.6",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-6",
                  },
                ],
              },
              {
                text: "3.7 Recursión de cola y acumuladores",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-7",
                items: [
                  {
                    text: "Práctica 3.7",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-7",
                  },
                  {
                    text: "Soluciones 3.7",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-7",
                  },
                ],
              },
              {
                text: "3.8 Conjuntos finitos",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-8",
                items: [
                  {
                    text: "Práctica 3.8",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-8",
                  },
                  {
                    text: "Soluciones 3.8",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-8",
                  },
                ],
              },
              {
                text: "3.9 Funciones finitas",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-9",
                items: [
                  {
                    text: "Práctica 3.9",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-9",
                  },
                  {
                    text: "Soluciones 3.9",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-9",
                  },
                ],
              },
              {
                text: "3.10 Cuánto cuesta un proceso",
                link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-10",
                items: [
                  {
                    text: "Práctica 3.10",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-10",
                  },
                  {
                    text: "Soluciones 3.10",
                    link: "/parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-10",
                  },
                ],
              },
            ],
          },
          {
            text: "Capítulo 4 — Árboles y grafos",
            link: "/parte-1/capitulo-04-arboles-y-grafos/",
            // One entry per section, linking to its page (seccion-4-M), with its practice and
            // solutions pages under it.
            items: [
              {
                text: "4.1 Registros y variantes",
                link: "/parte-1/capitulo-04-arboles-y-grafos/seccion-4-1",
                items: [
                  {
                    text: "Práctica 4.1",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/practica-4-1",
                  },
                  {
                    text: "Soluciones 4.1",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/soluciones-4-1",
                  },
                ],
              },
              {
                text: "4.2 Árboles binarios",
                link: "/parte-1/capitulo-04-arboles-y-grafos/seccion-4-2",
                items: [
                  {
                    text: "Práctica 4.2",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/practica-4-2",
                  },
                  {
                    text: "Soluciones 4.2",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/soluciones-4-2",
                  },
                ],
              },
              {
                text: "4.3 Árboles binarios de búsqueda",
                link: "/parte-1/capitulo-04-arboles-y-grafos/seccion-4-3",
                items: [
                  {
                    text: "Práctica 4.3",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/practica-4-3",
                  },
                  {
                    text: "Soluciones 4.3",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/soluciones-4-3",
                  },
                ],
              },
              {
                text: "4.4 Árboles n-arios",
                link: "/parte-1/capitulo-04-arboles-y-grafos/seccion-4-4",
                items: [
                  {
                    text: "Práctica 4.4",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/practica-4-4",
                  },
                  {
                    text: "Soluciones 4.4",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/soluciones-4-4",
                  },
                ],
              },
              {
                text: "4.5 Listas anidadas como árboles",
                link: "/parte-1/capitulo-04-arboles-y-grafos/seccion-4-5",
                items: [
                  {
                    text: "Práctica 4.5",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/practica-4-5",
                  },
                  {
                    text: "Soluciones 4.5",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/soluciones-4-5",
                  },
                ],
              },
              {
                text: "4.6 Expresiones aritméticas",
                link: "/parte-1/capitulo-04-arboles-y-grafos/seccion-4-6",
                items: [
                  {
                    text: "Práctica 4.6",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/practica-4-6",
                  },
                  {
                    text: "Soluciones 4.6",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/soluciones-4-6",
                  },
                ],
              },
              {
                text: "4.7 Grafos",
                link: "/parte-1/capitulo-04-arboles-y-grafos/seccion-4-7",
                items: [
                  {
                    text: "Práctica 4.7",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/practica-4-7",
                  },
                  {
                    text: "Soluciones 4.7",
                    link: "/parte-1/capitulo-04-arboles-y-grafos/soluciones-4-7",
                  },
                ],
              },
            ],
          },
          {
            text: "Capítulo 5 — Funciones de orden superior",
            link: "/parte-1/capitulo-05-funciones-de-orden-superior/",
            // One entry per section, linking to its page (seccion-5-M), with its practice and
            // solutions pages under it.
            items: [
              {
                text: "5.1 Funciones como valores",
                link: "/parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-1",
                items: [
                  {
                    text: "Práctica 5.1",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/practica-5-1",
                  },
                  {
                    text: "Soluciones 5.1",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/soluciones-5-1",
                  },
                ],
              },
              {
                text: "5.2 Abstracción funcional",
                link: "/parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-2",
                items: [
                  {
                    text: "Práctica 5.2",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/practica-5-2",
                  },
                  {
                    text: "Soluciones 5.2",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/soluciones-5-2",
                  },
                ],
              },
              {
                text: "5.3 Secciones y currificación",
                link: "/parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-3",
                items: [
                  {
                    text: "Práctica 5.3",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/practica-5-3",
                  },
                  {
                    text: "Soluciones 5.3",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/soluciones-5-3",
                  },
                ],
              },
              {
                text: "5.4 Filtrar",
                link: "/parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-4",
                items: [
                  {
                    text: "Práctica 5.4",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/practica-5-4",
                  },
                  {
                    text: "Soluciones 5.4",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/soluciones-5-4",
                  },
                ],
              },
              {
                text: "5.5 Componer y construir",
                link: "/parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-5",
                items: [
                  {
                    text: "Práctica 5.5",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/practica-5-5",
                  },
                  {
                    text: "Soluciones 5.5",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/soluciones-5-5",
                  },
                ],
              },
              {
                text: "5.6 Reducir y acumular",
                link: "/parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-6",
                items: [
                  {
                    text: "Práctica 5.6",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/practica-5-6",
                  },
                  {
                    text: "Soluciones 5.6",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/soluciones-5-6",
                  },
                ],
              },
              {
                text: "5.7 Funciones constantes, construcción condicional y datos hechos de funciones",
                link: "/parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-7",
                items: [
                  {
                    text: "Práctica 5.7",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/practica-5-7",
                  },
                  {
                    text: "Soluciones 5.7",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/soluciones-5-7",
                  },
                ],
              },
              {
                text: "5.8 Funcionales recursivos",
                link: "/parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-8",
                items: [
                  {
                    text: "Práctica 5.8",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/practica-5-8",
                  },
                  {
                    text: "Soluciones 5.8",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/soluciones-5-8",
                  },
                ],
              },
              {
                text: "5.9 Búsqueda",
                link: "/parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-9",
                items: [
                  {
                    text: "Práctica 5.9",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/practica-5-9",
                  },
                  {
                    text: "Soluciones 5.9",
                    link: "/parte-1/capitulo-05-funciones-de-orden-superior/soluciones-5-9",
                  },
                ],
              },
            ],
          },
          {
            text: "Capítulo 6 — Evaluación diferida y cálculo lambda",
            link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/",
            // One entry per section, linking to its page (seccion-6-M), with its practice and
            // solutions pages under it.
            items: [
              {
                text: "6.1 Orden de evaluación",
                link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-1",
                items: [
                  {
                    text: "Práctica 6.1",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-1",
                  },
                  {
                    text: "Soluciones 6.1",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/soluciones-6-1",
                  },
                ],
              },
              {
                text: "6.2 Evaluación diferida",
                link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-2",
                items: [
                  {
                    text: "Práctica 6.2",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-2",
                  },
                  {
                    text: "Soluciones 6.2",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/soluciones-6-2",
                  },
                ],
              },
              {
                text: "6.3 Flujos y listas infinitas",
                link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-3",
                items: [
                  {
                    text: "Práctica 6.3",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-3",
                  },
                  {
                    text: "Soluciones 6.3",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/soluciones-6-3",
                  },
                ],
              },
              {
                text: "6.4 Cálculo lambda: sintaxis",
                link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-4",
                items: [
                  {
                    text: "Práctica 6.4",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-4",
                  },
                  {
                    text: "Soluciones 6.4",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/soluciones-6-4",
                  },
                ],
              },
              {
                text: "6.5 Reducción y formas normales",
                link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-5",
                items: [
                  {
                    text: "Práctica 6.5",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-5",
                  },
                  {
                    text: "Soluciones 6.5",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/soluciones-6-5",
                  },
                ],
              },
              {
                text: "6.6 Codificar datos",
                link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-6",
                items: [
                  {
                    text: "Práctica 6.6",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-6",
                  },
                  {
                    text: "Soluciones 6.6",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/soluciones-6-6",
                  },
                ],
              },
              {
                text: "6.7 Recursión sin nombres",
                link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-7",
                items: [
                  {
                    text: "Práctica 6.7",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-7",
                  },
                  {
                    text: "Soluciones 6.7",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/soluciones-6-7",
                  },
                ],
              },
              {
                text: "6.8 Prueba por inducción",
                link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-8",
                items: [
                  {
                    text: "Práctica 6.8",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-8",
                  },
                  {
                    text: "Soluciones 6.8",
                    link: "/parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/soluciones-6-8",
                  },
                ],
              },
            ],
          },
          {
            text: "Capítulo 7 — Rutas en un mapa",
            link: "/parte-1/capitulo-07-rutas-en-un-mapa/",
            // One entry per section, linking to its page (seccion-7-M), with its practice and
            // solutions pages under it.
            items: [
              {
                text: "7.1 El mapa como dato",
                link: "/parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-1",
                items: [
                  {
                    text: "Práctica 7.1",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/practica-7-1",
                  },
                  {
                    text: "Soluciones 7.1",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/soluciones-7-1",
                  },
                ],
              },
              {
                text: "7.2 Recorridos",
                link: "/parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-2",
                items: [
                  {
                    text: "Práctica 7.2",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/practica-7-2",
                  },
                  {
                    text: "Soluciones 7.2",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/soluciones-7-2",
                  },
                ],
              },
              {
                text: "7.3 Todos los caminos",
                link: "/parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-3",
                items: [
                  {
                    text: "Práctica 7.3",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/practica-7-3",
                  },
                  {
                    text: "Soluciones 7.3",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/soluciones-7-3",
                  },
                ],
              },
              {
                text: "7.4 Una búsqueda, dos agendas",
                link: "/parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-4",
                items: [
                  {
                    text: "Práctica 7.4",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/practica-7-4",
                  },
                  {
                    text: "Soluciones 7.4",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/soluciones-7-4",
                  },
                ],
              },
              {
                text: "7.5 La ruta más corta con tope de tierra",
                link: "/parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-5",
                items: [
                  {
                    text: "Práctica 7.5",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/practica-7-5",
                  },
                  {
                    text: "Soluciones 7.5",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/soluciones-7-5",
                  },
                ],
              },
              {
                text: "7.6 Un flujo de caminos ordenados por longitud",
                link: "/parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-6",
                items: [
                  {
                    text: "Práctica 7.6",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/practica-7-6",
                  },
                  {
                    text: "Soluciones 7.6",
                    link: "/parte-1/capitulo-07-rutas-en-un-mapa/soluciones-7-6",
                  },
                ],
              },
            ],
          },
          {
            text: "Capítulo 8 — Una base de datos",
            link: "/parte-1/capitulo-08-una-base-de-datos/",
            // One entry per section, linking to its page (seccion-8-M), with its practice and
            // solutions pages under it.
            items: [
              {
                text: "8.1 Los registros y la base",
                link: "/parte-1/capitulo-08-una-base-de-datos/seccion-8-1",
                items: [
                  {
                    text: "Práctica 8.1",
                    link: "/parte-1/capitulo-08-una-base-de-datos/practica-8-1",
                  },
                  {
                    text: "Soluciones 8.1",
                    link: "/parte-1/capitulo-08-una-base-de-datos/soluciones-8-1",
                  },
                ],
              },
              {
                text: "8.2 Consultas con orden superior",
                link: "/parte-1/capitulo-08-una-base-de-datos/seccion-8-2",
                items: [
                  {
                    text: "Práctica 8.2",
                    link: "/parte-1/capitulo-08-una-base-de-datos/practica-8-2",
                  },
                  {
                    text: "Soluciones 8.2",
                    link: "/parte-1/capitulo-08-una-base-de-datos/soluciones-8-2",
                  },
                ],
              },
              {
                text: "8.3 Consultas que devuelven consultas",
                link: "/parte-1/capitulo-08-una-base-de-datos/seccion-8-3",
                items: [
                  {
                    text: "Práctica 8.3",
                    link: "/parte-1/capitulo-08-una-base-de-datos/practica-8-3",
                  },
                  {
                    text: "Soluciones 8.3",
                    link: "/parte-1/capitulo-08-una-base-de-datos/soluciones-8-3",
                  },
                ],
              },
              {
                text: "8.4 Un álgebra relacional",
                link: "/parte-1/capitulo-08-una-base-de-datos/seccion-8-4",
                items: [
                  {
                    text: "Práctica 8.4",
                    link: "/parte-1/capitulo-08-una-base-de-datos/practica-8-4",
                  },
                  {
                    text: "Soluciones 8.4",
                    link: "/parte-1/capitulo-08-una-base-de-datos/soluciones-8-4",
                  },
                ],
              },
              {
                text: "8.5 Resúmenes y agrupamientos",
                link: "/parte-1/capitulo-08-una-base-de-datos/seccion-8-5",
                items: [
                  {
                    text: "Práctica 8.5",
                    link: "/parte-1/capitulo-08-una-base-de-datos/practica-8-5",
                  },
                  {
                    text: "Soluciones 8.5",
                    link: "/parte-1/capitulo-08-una-base-de-datos/soluciones-8-5",
                  },
                ],
              },
              {
                text: "8.6 La pregunta sobre una lista infinita",
                link: "/parte-1/capitulo-08-una-base-de-datos/seccion-8-6",
                items: [
                  {
                    text: "Práctica 8.6",
                    link: "/parte-1/capitulo-08-una-base-de-datos/practica-8-6",
                  },
                  {
                    text: "Soluciones 8.6",
                    link: "/parte-1/capitulo-08-una-base-de-datos/soluciones-8-6",
                  },
                ],
              },
              {
                text: "8.7 Preguntas en castellano",
                link: "/parte-1/capitulo-08-una-base-de-datos/seccion-8-7",
                items: [
                  {
                    text: "Práctica 8.7",
                    link: "/parte-1/capitulo-08-una-base-de-datos/practica-8-7",
                  },
                  {
                    text: "Soluciones 8.7",
                    link: "/parte-1/capitulo-08-una-base-de-datos/soluciones-8-7",
                  },
                ],
              },
              {
                text: "8.8 Índices por clave",
                link: "/parte-1/capitulo-08-una-base-de-datos/seccion-8-8",
                items: [
                  {
                    text: "Práctica 8.8",
                    link: "/parte-1/capitulo-08-una-base-de-datos/practica-8-8",
                  },
                  {
                    text: "Soluciones 8.8",
                    link: "/parte-1/capitulo-08-una-base-de-datos/soluciones-8-8",
                  },
                ],
              },
            ],
          },
          {
            text: "Capítulo 9 — Un reductor del cálculo lambda",
            link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/",
            // One entry per section, linking to its page (seccion-9-M), with its practice and
            // solutions pages under it.
            items: [
              {
                text: "9.1 Leer la notación de la cátedra",
                link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-1",
                items: [
                  {
                    text: "Práctica 9.1",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/practica-9-1",
                  },
                  {
                    text: "Soluciones 9.1",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/soluciones-9-1",
                  },
                ],
              },
              {
                text: "9.2 Libres y ligadas",
                link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-2",
                items: [
                  {
                    text: "Práctica 9.2",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/practica-9-2",
                  },
                  {
                    text: "Soluciones 9.2",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/soluciones-9-2",
                  },
                ],
              },
              {
                text: "9.3 Sustitución sin captura",
                link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-3",
                items: [
                  {
                    text: "Práctica 9.3",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/practica-9-3",
                  },
                  {
                    text: "Soluciones 9.3",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/soluciones-9-3",
                  },
                ],
              },
              {
                text: "9.4 Redex y un paso en cada orden",
                link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-4",
                items: [
                  {
                    text: "Práctica 9.4",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/practica-9-4",
                  },
                  {
                    text: "Soluciones 9.4",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/soluciones-9-4",
                  },
                ],
              },
              {
                text: "9.5 La forma normal con un tope",
                link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-5",
                items: [
                  {
                    text: "Práctica 9.5",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/practica-9-5",
                  },
                  {
                    text: "Soluciones 9.5",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/soluciones-9-5",
                  },
                ],
              },
              {
                text: "9.6 El grafo de reducción",
                link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-6",
                items: [
                  {
                    text: "Práctica 9.6",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/practica-9-6",
                  },
                  {
                    text: "Soluciones 9.6",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/soluciones-9-6",
                  },
                ],
              },
              {
                text: "9.7 Términos sin nombres",
                link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-7",
                items: [
                  {
                    text: "Práctica 9.7",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/practica-9-7",
                  },
                  {
                    text: "Soluciones 9.7",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/soluciones-9-7",
                  },
                ],
              },
              {
                text: "9.8 Un evaluador por sustitución con primitivas",
                link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-8",
                items: [
                  {
                    text: "Práctica 9.8",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/practica-9-8",
                  },
                  {
                    text: "Soluciones 9.8",
                    link: "/parte-1/capitulo-09-un-reductor-del-calculo-lambda/soluciones-9-8",
                  },
                ],
              },
            ],
          },
        ],
      },
      { text: "Notación del curso", link: "/notacion" },
      { text: "Preguntar al curso", link: "/asistente" },
    ],
    search: {
      provider: "local",
      options: {
        translations: {
          button: { buttonText: "Buscar", buttonAriaLabel: "Buscar" },
          modal: {
            displayDetails: "Mostrar detalles",
            resetButtonTitle: "Borrar la búsqueda",
            backButtonTitle: "Cerrar la búsqueda",
            noResultsText: "No hay resultados para",
            footer: {
              selectText: "elegir",
              selectKeyAriaLabel: "Intro",
              navigateText: "moverse",
              navigateUpKeyAriaLabel: "flecha arriba",
              navigateDownKeyAriaLabel: "flecha abajo",
              closeText: "cerrar",
              closeKeyAriaLabel: "Escape",
            },
          },
        },
        // Spanish without accents, no solutions pages, results in the order of the course.
        ...courseSearchOptions(),
      },
    },
    outline: { label: "En esta página", level: [2, 3] },
    docFooter: { prev: "Anterior", next: "Siguiente" },
    darkModeSwitchLabel: "Apariencia",
    lightModeSwitchTitle: "Cambiar a modo claro",
    darkModeSwitchTitle: "Cambiar a modo oscuro",
    sidebarMenuLabel: "Menú",
    returnToTopLabel: "Volver arriba",
    langMenuLabel: "Idioma",
    notFound: {
      title: "PÁGINA NO ENCONTRADA",
      quote: "La página que se buscó no existe.",
      linkLabel: "Ir a la presentación",
      linkText: "Ir a la presentación",
    },
    socialLinks: [{ icon: "github", link: "https://github.com/CesarBallardini/curso-de-scheme" }],
  },
});
