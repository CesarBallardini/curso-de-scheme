import { MiniScheme } from "../support/mini-scheme.ts";
import { evaluatorContract } from "./evaluator-contract.ts";

evaluatorContract("the in-memory MiniScheme", () => ({ evaluator: new MiniScheme() }));
