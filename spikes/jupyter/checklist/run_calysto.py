"""Run the checklist through Calysto Scheme in CPython (the venv).

Usage: .venv/Scripts/python.exe checklist/run_calysto.py > results/calysto-cpython.txt
The same calysto_repl.run() is what the browser (Pyodide) variant calls.
"""

import json
import os
import pathlib
import sys
import threading
import time

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.setrecursionlimit(1_000_000)
threading.stack_size(256 * 1024 * 1024 - 4096)

import calysto_repl  # noqa: E402


def main():
    snippets = json.loads((HERE / os.environ.get("SNIPPETS", "snippets.json")).read_text(encoding="utf-8"))
    only = [x for x in os.environ.get("ONLY", "").split(",") if x]
    if only:
        snippets = [s for s in snippets if s["id"] in only]
    skip = [x for x in os.environ.get("SKIP", "").split(",") if x]
    snippets = [s for s in snippets if s["id"] not in skip]
    preload = (HERE / "simply.scm").read_text(encoding="utf-8")
    t0 = time.perf_counter()
    pre = calysto_repl.run(preload, "simply.scm")
    errors = [r for r in pre if r[0] == "error"]
    print(f"## preload simply.scm: {time.perf_counter() - t0:.3f}s errors={errors}")
    for s in snippets:
        t0 = time.perf_counter()
        res = calysto_repl.run(s["code"])
        dt = time.perf_counter() - t0
        print(f"## {s['id']} {s['label']} ({dt:.2f}s)")
        print(calysto_repl.format_results(res))
        sys.stdout.flush()


if __name__ == "__main__":
    t = threading.Thread(target=main)
    t.start()
    t.join()
