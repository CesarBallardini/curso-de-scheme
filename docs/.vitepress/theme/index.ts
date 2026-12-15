// The site's theme: VitePress's default theme plus the runnable Scheme
// blocks, the tables to predict, the diagrams, the column buttons and the
// course assistant. This is the composition root of the browser side: it
// creates the one evaluator every block and table shares (runner.wasm in a Web
// Worker, loaded on the first run, 5 s per run) and provides it to the
// components.

import "katex/dist/katex.min.css";
import type { Theme } from "vitepress";
import DefaultTheme from "vitepress/theme";
import { h } from "vue";
import { createHootWorkerEvaluator } from "../../../src/adapters/hoot-worker/evaluator.ts";
import BotonColumna from "./BotonColumna.vue";
import DiagramaMermaid from "./DiagramaMermaid.vue";
import EjecutorScheme from "./EjecutorScheme.vue";
import EjecutorTerminos from "./EjecutorTerminos.vue";
import PredecirValor from "./PredecirValor.vue";
import { evaluatorKey } from "./evaluator-key.ts";
import PreguntarAlCurso from "./PreguntarAlCurso.vue";
import "./fuentes.css";
import "./estilos.css";
import "./asistente.css";

const theme: Theme = {
  extends: DefaultTheme,
  // The Layout outlives page changes: the buttons and the assistant's
  // conversation stay while the student moves through the course. Each column
  // button sits at the end of the nav bar nearest its column.
  Layout: () =>
    h(DefaultTheme.Layout, null, {
      "nav-bar-content-before": () => h(BotonColumna, { lado: "izquierda" }),
      "nav-bar-content-after": () => h(BotonColumna, { lado: "derecha" }),
      "layout-bottom": () => h(PreguntarAlCurso),
    }),
  enhanceApp({ app }) {
    app.component("EjecutorScheme", EjecutorScheme);
    app.component("EjecutorTerminos", EjecutorTerminos);
    app.component("DiagramaMermaid", DiagramaMermaid);
    app.component("PredecirValor", PredecirValor);
    if (!import.meta.env.SSR) {
      app.provide(evaluatorKey, createHootWorkerEvaluator(import.meta.env.BASE_URL, 5000));
    }
  },
};

export default theme;
