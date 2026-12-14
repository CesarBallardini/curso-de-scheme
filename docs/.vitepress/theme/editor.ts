// The code editor of a runnable block: CodeMirror 6 with the Scheme mode,
// bracket matching and closing, Ctrl+Enter to run, and Ctrl+\ (Cmd+\ on a
// Mac) to write λ, as in DrRacket: the course writes lambda terms as data,
// '(λ x M). The key \ alone stays a backslash: #\a is a character. A block
// may add extensions of its own: EjecutorTerminos.vue adds lambdaOnBackslash.
// Loaded on the client only, when the block mounts.

import { closeBrackets, closeBracketsKeymap } from "@codemirror/autocomplete";
import { defaultKeymap, history, historyKeymap } from "@codemirror/commands";
import {
  bracketMatching,
  defaultHighlightStyle,
  indentOnInput,
  StreamLanguage,
  syntaxHighlighting,
} from "@codemirror/language";
import { scheme } from "@codemirror/legacy-modes/mode/scheme";
import { EditorState, type Extension } from "@codemirror/state";
import { EditorView, keymap, lineNumbers } from "@codemirror/view";
import { backslashWritesLambda } from "../../../src/core/sexp/backslash.ts";

export interface EditorHandle {
  code(): string;
  setCode(code: string): void;
  /** Writes `text` over the selection and gives the editor the focus. */
  insert(text: string): void;
  destroy(): void;
}

/**
 * A typed \ writes λ wherever Scheme cannot use a backslash (see
 * src/core/sexp/backslash.ts), so that λ is typed the same way on every
 * keyboard layout, AltGr ones included. Pasted text keeps its backslashes.
 */
export const lambdaOnBackslash: Extension = EditorView.inputHandler.of((view, from, to, text) => {
  if (text !== "\\" || !backslashWritesLambda(view.state.sliceDoc(0, from))) return false;
  view.dispatch({
    changes: { from, to, insert: "λ" },
    selection: { anchor: from + 1 },
    scrollIntoView: true,
    userEvent: "input.type",
  });
  return true;
});

export function createEditor(
  parent: HTMLElement,
  code: string,
  run: () => void,
  extensions: readonly Extension[] = [],
): EditorHandle {
  const view = new EditorView({
    parent,
    state: EditorState.create({
      doc: code,
      extensions: [
        lineNumbers(),
        history(),
        indentOnInput(),
        bracketMatching(),
        closeBrackets(),
        StreamLanguage.define(scheme),
        syntaxHighlighting(defaultHighlightStyle, { fallback: true }),
        keymap.of([
          {
            key: "Mod-Enter",
            run: () => {
              run();
              return true;
            },
          },
          {
            key: "Mod-\\",
            run: (target) => {
              target.dispatch(target.state.replaceSelection("λ"), { scrollIntoView: true, userEvent: "input.type" });
              return true;
            },
          },
          ...closeBracketsKeymap,
          ...defaultKeymap,
          ...historyKeymap,
        ]),
        EditorView.contentAttributes.of({ "aria-label": "Código Scheme", spellcheck: "false" }),
        ...extensions,
      ],
    }),
  });
  return {
    code: () => view.state.doc.toString(),
    setCode(text) {
      view.dispatch({ changes: { from: 0, to: view.state.doc.length, insert: text } });
    },
    insert(text) {
      view.dispatch(view.state.replaceSelection(text), { scrollIntoView: true, userEvent: "input.type" });
      view.focus();
    },
    destroy: () => {
      view.destroy();
    },
  };
}
