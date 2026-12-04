// The Scheme evaluator the theme provides to every EjecutorScheme.

import type { InjectionKey } from "vue";
import type { SchemeEvaluator, Stoppable } from "../../../src/ports/scheme-evaluator.ts";

export type PageEvaluator = SchemeEvaluator & Stoppable;

export const evaluatorKey: InjectionKey<PageEvaluator> = Symbol("evaluador-scheme");
