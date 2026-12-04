"""REPL-style evaluation for Calysto Scheme: one result per top-level form.

Calysto's own kernel shows only the value of the last form in a cell. This
helper replays its `execute_rm` loop form by form, so a block such as
`(define x 1) (+ x 1)` yields one line per form, the way the course wants
(`⇒ 2`). It runs unchanged in CPython (checklist) and in Pyodide (browser).
"""

import contextlib
import io

from calysto_scheme import scheme


def _write(item):
    """Scheme `write` form of a Calysto value."""
    if isinstance(item, list):  # Calysto vectors are Python lists
        return "#(" + " ".join(_write(x) for x in item) + ")"
    if isinstance(item, bool):
        return "#t" if item else "#f"
    if isinstance(item, str):
        return '"' + item.replace("\\", "\\\\").replace('"', '\\"') + '"'
    if scheme.procedure_q(item):
        return "#<procedure>"
    if isinstance(item, scheme.cons):
        parts = []
        cur = item
        while isinstance(cur, scheme.cons):
            parts.append(_write(cur.car))
            cur = cur.cdr
        if cur is not scheme.symbol_emptylist:
            parts.append(".")
            parts.append(_write(cur))
        return "(" + " ".join(parts) + ")"
    return repr(item)


def _at_end():
    return scheme.token_type_q(
        scheme.first(scheme._startokens_left_star), scheme.symbol_end_marker
    )


def run(code, src="bloque"):
    """Evaluate `code`; return a list of (kind, text), kind in out/value/error."""
    results = []
    out = io.StringIO()

    def flush():
        if out.getvalue():
            results.append(("out", out.getvalue()))
            out.seek(0)
            out.truncate()

    with contextlib.redirect_stdout(out):
        scheme.load_stack = scheme.symbol_emptylist
        scheme.initialize_execute_b()
        scheme.k_reg = scheme.REP_k
        scheme.fail_reg = scheme._starlast_fail_star
        scheme.handler_reg = scheme.REP_handler
        scheme.src_reg = src
        scheme.input_reg = code
        scheme.pc = scheme.scan_input
        tokens = scheme.trampoline()
        if scheme.exception_q(tokens):
            results.append(("error", scheme.get_traceback_string(tokens)))
            return results
        scheme._startokens_left_star = tokens
        while not _at_end():
            scheme.execute_next_expression_rm(src)
            try:
                value = scheme.trampoline()
            except RecursionError:
                flush()
                results.append(("error", "RecursionError: recursión demasiado profunda"))
                break
            flush()
            if scheme.exception_q(value):
                results.append(("error", scheme.get_traceback_string(value).strip()))
                break
            if value is not scheme.void_value and not scheme.end_of_session_q(value):
                results.append(("value", _write(value)))
    return results


def reset():
    """Fresh top-level environment (the 'Reiniciar' button)."""
    scheme.initialize_globals()


def format_results(results):
    lines = []
    for kind, text in results:
        if kind == "value":
            lines.append("⇒ " + text)
        elif kind == "out":
            lines.append(text.rstrip("\n"))
        else:
            lines.append("✗ " + text)
    return "\n".join(lines)
