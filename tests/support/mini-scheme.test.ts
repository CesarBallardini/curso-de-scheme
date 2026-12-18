import { MiniScheme } from "./mini-scheme.ts";
import { evaluatorContract } from "../ports/scheme-evaluator.contract.ts";

evaluatorContract("the in-memory MiniScheme", () => ({ evaluator: new MiniScheme() }));
