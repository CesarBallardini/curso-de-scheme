"""Scheme cells for the JupyterLite Pyodide kernel, backed by Calysto Scheme.

    import scheme_magic            # registers %%scheme
    scheme_magic.todas_scheme()    # optional: every later cell is Scheme, no %%scheme needed

Each top-level form prints its own value (⇒ ...), like the course's inline blocks.
"""

import sys

import calysto_repl

try:  # inside a Jupyter kernel; plain Python (CI runner) just uses _ejecutar
    from IPython import get_ipython
except ImportError:  # pragma: no cover
    def get_ipython():
        return None

# Calysto's direct-eval fast path recurses in Python. Pyodide dies (fatal
# "Maximum call stack size exceeded") long before Calysto's own limit of 10000,
# so keep Python's limit low enough to get a clean RecursionError instead.
sys.setrecursionlimit(1500)


def _ejecutar(code):
    print(calysto_repl.format_results(calysto_repl.run(code)))


def scheme(line, cell):
    if line.strip() == "reset":
        calysto_repl.reset()
    _ejecutar(cell)


if get_ipython() is not None:
    get_ipython().register_magic_function(scheme, "cell")


def _a_scheme(lines):
    if lines and lines[0].lstrip().startswith(("%", "!", "import ", "from ")):
        return lines
    code = "".join(lines)
    return [f"__import__('scheme_magic')._ejecutar({code!r})\n"]


def todas_scheme():
    """Treat every following cell as Scheme (cells starting with % or import stay Python)."""
    ip = get_ipython()
    if _a_scheme not in ip.input_transformers_cleanup:
        ip.input_transformers_cleanup.append(_a_scheme)
