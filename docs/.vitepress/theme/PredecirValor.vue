<script setup lang="ts">
// The tables of a «predecir el valor», classification or «escribir» exercise.
// A row to predict is checked when its button is pressed (or Enter in its
// box): the browser runs the row in Scheme, through the evaluator port the
// theme provides, and judges the answer at once. An «escribir» row runs the
// student's expression and the one that answers, and compares their values.
// A classification is checked when an option is chosen. The values never
// travel in the page; the right options and the answers to write do, encoded
// (src/core/predict/choices.ts). A table marked `; comparar: alfa` or `beta`
// compares lambda terms up to renaming or β-reduction, and its boxes write λ,
// with a button or typing \ (only there: in Scheme code, #\a is a character).

import { computed, inject, reactive } from "vue";
import { judgeAnswer, PREDICT_TIMEOUT_MS, runAt, runRow, type RowResult } from "../../../src/application/predict.ts";
import { countForms } from "../../../src/core/exercise/tests.ts";
import { compareValues, outcomeText, readAnswer } from "../../../src/core/predict/answer.ts";
import { decodeChoices, decodeText } from "../../../src/core/predict/choices.ts";
import type { Comparison } from "../../../src/core/predict/predict-file.ts";
import {
  isPredictView,
  type PredictRowView,
  type PredictView,
  type TableView,
  type WriteRowView,
} from "../../../src/core/predict/view.ts";
import { evaluatorKey } from "./evaluator-key.ts";

const props = defineProps<{
  /** The PredictView, as URI-encoded JSON (see src/adapters/markdown-it/predict-tags.ts). */
  datos: string;
}>();

type Estado = "pendiente" | "evaluando" | "bien" | "mal" | "aviso";

interface Fila {
  respuesta: string;
  estado: Estado;
  mensaje: string;
  /** «Ver el valor» (or «Ver una respuesta») was pressed: the row no longer counts. */
  visto: boolean;
  valor: string;
}

const view = ((): PredictView => {
  const decoded: unknown = JSON.parse(decodeURIComponent(props.datos));
  if (!isPredictView(decoded)) throw new Error("PredecirValor: datos is not a PredictView");
  return decoded;
})();
const evaluator = inject(evaluatorKey, null);
const options = { timeoutMs: PREDICT_TIMEOUT_MS };

const filas = reactive<Record<number, Fila>>({});
for (const tabla of view.tablas) {
  for (const fila of tabla.filas) {
    if (fila.n !== null) filas[fila.n] = { respuesta: "", estado: "pendiente", mensaje: "", visto: false, valor: "" };
  }
}

const correctas = computed(() => Object.values(filas).filter((f) => f.estado === "bien" && !f.visto).length);

function parrafos(texto: string): string[] {
  return texto
    .split(/\n\s*\n/)
    .map((p) => p.replace(/\s*\n\s*/g, " ").trim())
    .filter((p) => p !== "");
}

function fila(n: number | null): Fila {
  const found = n === null ? undefined : filas[n];
  if (found === undefined) throw new Error(`no row ${String(n)}`);
  return found;
}

// One run at a time: a run past its time limit stops every pending run, and
// a row still waiting must not be judged as one that never ends.
let cola: Promise<unknown> = Promise.resolve();
function enCola<T>(tarea: () => Promise<T>): Promise<T> {
  const resultado = cola.then(tarea);
  cola = resultado.catch(() => undefined);
  return resultado;
}

// A row's result never changes (Part I has no side effects), except a run
// that was stopped or could not start.
const resultados = new Map<number, RowResult>();
async function resultado(paso: number): Promise<RowResult | null> {
  if (evaluator === null) return null;
  const guardado = resultados.get(paso);
  if (guardado !== undefined) return guardado;
  const nuevo = await enCola(() => runRow(evaluator, view.sesion, paso, options));
  if (nuevo.kind !== "interrupted") resultados.set(paso, nuevo);
  return nuevo;
}

function aviso(estado: Fila, r: RowResult): boolean {
  if (r.kind === "outcome") return false;
  estado.estado = "aviso";
  estado.mensaje =
    r.kind === "interrupted" ? r.message : `El contexto del ejercicio da un error (${r.message}): avisar al autor.`;
  return true;
}

async function comprobar(f: PredictRowView, comparar: Comparison | null): Promise<void> {
  const estado = fila(f.n);
  const answer = readAnswer(estado.respuesta);
  if (answer.kind === "empty" || estado.estado === "evaluando" || evaluator === null) return;
  if (answer.kind === "unreadable") {
    estado.estado = "aviso";
    estado.mensaje = answer.hint;
    return;
  }
  estado.estado = "evaluando";
  estado.mensaje = "Evaluando…";
  const r = await resultado(f.paso);
  if (r === null || aviso(estado, r) || r.kind !== "outcome") return;
  const verdict = await enCola(() => judgeAnswer(evaluator, r.outcome, answer, options, comparar));
  if (verdict.correct) {
    estado.estado = "bien";
    if (verdict.exact || r.outcome.kind !== "value") estado.mensaje = "✓ Correcto.";
    else if (verdict.upTo === "alfa") {
      estado.mensaje = `✓ Correcto, salvo el nombre de las variables ligadas: el intérprete escribe ${r.outcome.written}.`;
    } else if (verdict.upTo === "beta") {
      estado.mensaje = `✓ Correcto: tiene la misma forma normal que ${r.outcome.written}, que escribe el intérprete.`;
    } else estado.mensaje = `✓ Correcto, redondeado: el intérprete escribe ${r.outcome.written}.`;
  } else {
    estado.estado = "mal";
    estado.mensaje = verdict.hint === null ? "✗ No es eso." : `✗ No es eso. ${verdict.hint}`;
  }
}

async function verValor(f: PredictRowView): Promise<void> {
  const estado = fila(f.n);
  estado.mensaje = "Evaluando…";
  const r = await resultado(f.paso);
  if (r === null || aviso(estado, r) || r.kind !== "outcome") return;
  estado.visto = true;
  estado.valor = outcomeText(r.outcome);
  estado.mensaje = estado.estado === "bien" ? "✓ Correcto." : "";
}

// The value an «escribir» row asks for, computed once per row.
const esperados = new Map<number, RowResult>();
async function esperado(f: WriteRowView): Promise<RowResult | null> {
  if (evaluator === null) return null;
  const guardado = esperados.get(f.n);
  if (guardado !== undefined) return guardado;
  const nuevo = await enCola(() => runAt(evaluator, view.sesion, f.paso, decodeText(f.clave), options));
  if (nuevo.kind !== "interrupted") esperados.set(f.n, nuevo);
  return nuevo;
}

async function comprobarEscrita(f: WriteRowView, comparar: Comparison | null): Promise<void> {
  const estado = fila(f.n);
  const codigo = estado.respuesta.trim();
  if (codigo === "" || estado.estado === "evaluando" || evaluator === null) return;
  if (countForms(codigo) !== 1) {
    estado.estado = "aviso";
    estado.mensaje = "Escribir una sola expresión, con sus paréntesis completos.";
    return;
  }
  estado.estado = "evaluando";
  estado.mensaje = "Evaluando…";
  const pedido = await esperado(f);
  if (pedido === null || aviso(estado, pedido) || pedido.kind !== "outcome") return;
  const propio = await enCola(() => runAt(evaluator, view.sesion, f.paso, codigo, options));
  if (aviso(estado, propio) || propio.kind !== "outcome") return;
  const match = compareValues(propio.outcome, pedido.outcome, comparar);
  if (match.kind !== "different") {
    estado.estado = "bien";
    estado.mensaje = "✓ Correcto.";
  } else {
    estado.estado = "mal";
    estado.mensaje =
      propio.outcome.kind === "value"
        ? `✗ Da ${propio.outcome.written}: no es el valor pedido.`
        : `✗ No da el valor pedido: ${outcomeText(propio.outcome)}.`;
    if (match.hint !== null) estado.mensaje += ` ${match.hint}`;
  }
}

// A box of a table of terms: \ writes λ. Both are one UTF-16 unit, so the
// cursor stays where it was.
function escrita(f: { n: number | null }, comparar: Comparison | null, event: Event): void {
  const input = event.target;
  if (comparar !== null && input instanceof HTMLInputElement && input.value.includes("\\")) {
    const { selectionStart, selectionEnd } = input;
    input.value = input.value.replaceAll("\\", "λ");
    input.setSelectionRange(selectionStart, selectionEnd);
    fila(f.n).respuesta = input.value;
  }
  editada(f);
}

// The λ button writes λ where the cursor is in its row's box (mousedown does
// not take the focus from the box, so its selection stays).
function escribirLambda(f: { n: number | null }, event: MouseEvent): void {
  const boton = event.currentTarget;
  const input = boton instanceof HTMLElement ? boton.parentElement?.querySelector("input") : null;
  if (!(input instanceof HTMLInputElement)) return;
  const start = input.selectionStart ?? input.value.length;
  input.setRangeText("λ", start, input.selectionEnd ?? start, "end");
  fila(f.n).respuesta = input.value;
  input.focus();
  editada(f);
}

function verRespuesta(f: WriteRowView): void {
  const estado = fila(f.n);
  estado.visto = true;
  estado.valor = decodeText(f.clave);
  estado.mensaje = estado.estado === "bien" ? "✓ Correcto." : "";
}

function editada(f: { n: number | null }): void {
  const estado = fila(f.n);
  if (estado.estado !== "evaluando") {
    estado.estado = "pendiente";
    estado.mensaje = "";
  }
}

function elegida(tabla: TableView & { tipo: "clasificar" }, indice: number, n: number): void {
  const estado = fila(n);
  if (estado.respuesta === "") {
    estado.estado = "pendiente";
    estado.mensaje = "";
    return;
  }
  const correcta = decodeChoices(tabla.clave)[indice];
  const bien = tabla.opciones.indexOf(estado.respuesta) === correcta;
  estado.estado = bien ? "bien" : "mal";
  estado.mensaje = bien ? "✓ Correcto." : "✗ No es esa.";
}
</script>

<template>
  <!-- eslint-disable vue/no-v-html -- the HTML is the build's own highlighting of the course's code -->
  <div class="predecir-valor">
    <p v-for="(p, i) in parrafos(view.enunciado)" :key="`e${i}`" class="predecir-enunciado">{{ p }}</p>
    <div v-if="view.contexto !== ''" class="predecir-contexto">
      <p class="predecir-contexto-titulo">Todas las filas ven estas definiciones:</p>
      <div v-html="view.contexto" />
    </div>
    <template v-for="(tabla, t) in view.tablas" :key="t">
      <p v-for="(p, i) in parrafos(tabla.prosa)" :key="`p${t}-${i}`" class="predecir-prosa">{{ p }}</p>
      <table class="predecir-tabla">
        <thead>
          <tr>
            <th scope="col">N.º</th>
            <th scope="col">{{ { predecir: "Expresión", clasificar: "Frase", escribir: "Pedido" }[tabla.tipo] }}</th>
            <th scope="col">Respuesta</th>
            <th scope="col">Resultado</th>
          </tr>
        </thead>
        <tbody v-if="tabla.tipo === 'predecir'">
          <template v-for="f in tabla.filas" :key="f.paso">
            <tr v-if="f.n === null" class="predecir-paso">
              <td />
              <td class="predecir-codigo" v-html="f.html" />
              <td colspan="2" class="predecir-paso-nota">Se evalúa, sin pregunta.</td>
            </tr>
            <tr v-else :class="`predecir-fila predecir-${fila(f.n).estado}`" :data-visto="fila(f.n).visto">
              <td class="predecir-numero">{{ f.n }}</td>
              <td class="predecir-codigo" v-html="f.html" />
              <td class="predecir-respuesta">
                <div class="predecir-entrada">
                  <input
                    v-model="fila(f.n).respuesta"
                    type="text"
                    autocomplete="off"
                    autocapitalize="off"
                    spellcheck="false"
                    :aria-label="`Respuesta ${f.n}`"
                    @input="escrita(f, tabla.comparar, $event)"
                    @keydown.enter.prevent="comprobar(f, tabla.comparar)"
                  />
                  <button
                    v-if="tabla.comparar !== null"
                    type="button"
                    class="predecir-lambda"
                    :aria-label="`Escribir λ en la respuesta ${f.n}`"
                    title="Escribir λ (también con la tecla \)"
                    @mousedown.prevent
                    @click="escribirLambda(f, $event)"
                  >
                    λ
                  </button>
                  <button
                    type="button"
                    class="predecir-comprobar"
                    :aria-label="`Comprobar la respuesta ${f.n}`"
                    title="Comprobar (Enter)"
                    :disabled="fila(f.n).respuesta.trim() === '' || fila(f.n).estado === 'evaluando'"
                    @click="comprobar(f, tabla.comparar)"
                  >
                    <svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true" focusable="false">
                      <path
                        d="M20 4v7a4 4 0 0 1-4 4H5M9 11l-4 4 4 4"
                        fill="none"
                        stroke="currentColor"
                        stroke-width="2"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </button>
                </div>
              </td>
              <td class="predecir-veredicto">
                <span aria-live="polite">{{ fila(f.n).mensaje }}</span>
                <span v-if="fila(f.n).visto" class="predecir-visto">
                  Valor: <code>{{ fila(f.n).valor }}</code>
                </span>
                <button
                  v-else-if="fila(f.n).estado === 'mal'"
                  type="button"
                  class="predecir-ver"
                  :aria-label="`Ver el valor de la expresión ${f.n}`"
                  @click="verValor(f)"
                >
                  Ver el valor
                </button>
              </td>
            </tr>
          </template>
        </tbody>
        <tbody v-else-if="tabla.tipo === 'escribir'">
          <tr
            v-for="f in tabla.filas"
            :key="f.n"
            :class="`predecir-fila predecir-${fila(f.n).estado}`"
            :data-visto="fila(f.n).visto"
          >
            <td class="predecir-numero">{{ f.n }}</td>
            <td class="predecir-pedido">
              <p v-for="(p, i) in parrafos(f.pedido)" :key="i">{{ p }}</p>
            </td>
            <td class="predecir-respuesta">
              <div class="predecir-entrada">
                <input
                  v-model="fila(f.n).respuesta"
                  type="text"
                  autocomplete="off"
                  autocapitalize="off"
                  spellcheck="false"
                  class="predecir-expresion"
                  :aria-label="`Respuesta ${f.n}`"
                  @input="escrita(f, tabla.comparar, $event)"
                  @keydown.enter.prevent="comprobarEscrita(f, tabla.comparar)"
                />
                <button
                  v-if="tabla.comparar !== null"
                  type="button"
                  class="predecir-lambda"
                  :aria-label="`Escribir λ en la respuesta ${f.n}`"
                  title="Escribir λ (también con la tecla \)"
                  @mousedown.prevent
                  @click="escribirLambda(f, $event)"
                >
                  λ
                </button>
                <button
                  type="button"
                  class="predecir-comprobar"
                  :aria-label="`Comprobar la respuesta ${f.n}`"
                  title="Comprobar (Enter)"
                  :disabled="fila(f.n).respuesta.trim() === '' || fila(f.n).estado === 'evaluando'"
                  @click="comprobarEscrita(f, tabla.comparar)"
                >
                  <svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true" focusable="false">
                    <path
                      d="M20 4v7a4 4 0 0 1-4 4H5M9 11l-4 4 4 4"
                      fill="none"
                      stroke="currentColor"
                      stroke-width="2"
                      stroke-linecap="round"
                      stroke-linejoin="round"
                    />
                  </svg>
                </button>
              </div>
            </td>
            <td class="predecir-veredicto">
              <span aria-live="polite">{{ fila(f.n).mensaje }}</span>
              <span v-if="fila(f.n).visto" class="predecir-visto">
                Una respuesta: <code>{{ fila(f.n).valor }}</code>
              </span>
              <button
                v-else-if="fila(f.n).estado === 'mal'"
                type="button"
                class="predecir-ver"
                :aria-label="`Ver una respuesta al pedido ${f.n}`"
                @click="verRespuesta(f)"
              >
                Ver una respuesta
              </button>
            </td>
          </tr>
        </tbody>
        <tbody v-else>
          <tr
            v-for="(f, i) in tabla.filas"
            :key="f.n"
            :class="`predecir-fila predecir-${fila(f.n).estado}`"
            data-visto="false"
          >
            <td class="predecir-numero">{{ f.n }}</td>
            <td v-if="f.texto !== null" class="predecir-frase">{{ f.texto }}</td>
            <td v-else class="predecir-codigo" v-html="f.html" />
            <td class="predecir-respuesta">
              <select v-model="fila(f.n).respuesta" :aria-label="`Respuesta ${f.n}`" @change="elegida(tabla, i, f.n)">
                <option value="">Elegir…</option>
                <option v-for="o in tabla.opciones" :key="o" :value="o">{{ o }}</option>
              </select>
            </td>
            <td class="predecir-veredicto">
              <span aria-live="polite">{{ fila(f.n).mensaje }}</span>
            </td>
          </tr>
        </tbody>
      </table>
    </template>
    <p class="predecir-contador" aria-live="polite">Correctas: {{ correctas }} de {{ view.preguntas }}</p>
  </div>
</template>
