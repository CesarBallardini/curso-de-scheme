"""Print the CSS unicode-range of a font file: the characters its cmap maps, as ranges.

    uv run --frozen --group fuentes python -I tools/font-unicode-range.py FONT [CHARS]

The site declares JuliaMono twice under one family (src/adapters/vitepress/theme/fuentes.css): the
author's Latin subset with a unicode-range equal to its cmap, and the full font for the rest, so
a page downloads the full font only when it shows a character the subset lacks. Run this on the
Latin file after a JuliaMono upgrade and paste its output into that unicode-range. With CHARS, it
also says which of those characters the font lacks (exit 1 when any is missing).
"""

import sys
from pathlib import Path

from fontTools.ttLib import TTFont


def code_points(font_path: Path) -> list[int]:
    """The code points the font's best cmap maps, in order."""
    cmap = TTFont(font_path).getBestCmap()
    return sorted(cmap) if cmap else []


def css_ranges(points: list[int]) -> str:
    """Consecutive code points joined into CSS ranges: U+20-7E, U+A0-FF, U+2192."""
    ranges: list[tuple[int, int]] = []
    for point in points:
        if ranges and point == ranges[-1][1] + 1:
            ranges[-1] = (ranges[-1][0], point)
        else:
            ranges.append((point, point))
    return ", ".join(f"U+{a:X}" if a == b else f"U+{a:X}-{b:X}" for a, b in ranges)


def main() -> int:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")  # a Windows console cannot encode ⏚
    if len(sys.argv) not in (2, 3):
        print(__doc__, file=sys.stderr)
        return 2
    points = code_points(Path(sys.argv[1]))
    print(f"{len(points)} characters")
    print(css_ranges(points))
    if len(sys.argv) == 3:
        missing = [c for c in sys.argv[2] if ord(c) not in set(points)]
        print("missing: " + (" ".join(f"{c} U+{ord(c):X}" for c in missing) if missing else "none"))
        return 1 if missing else 0
    return 0


if __name__ == "__main__":
    sys.exit(main())
