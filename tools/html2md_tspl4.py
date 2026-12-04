"""Convert the online edition of *The Scheme Programming Language*, 4th ed.
(R. Kent Dybvig, MIT Press, 2009) to Markdown.

The book is in copyright; its site says it is "Electronically reproduced by
permission" of the publisher. The output therefore stays local (libros/ is
git-ignored) and is never published.

Usage (from the repository root):

    uv run --group libros tools/html2md_tspl4.py

Raw HTML is cached in libros/dybvig-tspl4/.crudo/ and images in
libros/dybvig-tspl4/imagenes/, so re-runs do not hit the network; delete those
directories to fetch again. Requests are sequential, with a delay between them
and a generic User-Agent.

Output, in libros/dybvig-tspl4/:

- NN-<slug>.md   one file per page of the table of contents, in reading order;
- README.md      title, author, source, permission statement, chapter list.

The site has no <pre>: a listing is a paragraph holding a single <tt>, with
&nbsp; for spaces and <br> for line breaks. Formulas and a few symbols are GIF
images; the small ones become Unicode text, the rest stay images.
"""

from __future__ import annotations

import re
import time
from dataclasses import dataclass, field
from pathlib import Path
from urllib.parse import urljoin

import httpx
from bs4 import BeautifulSoup, Comment, NavigableString, Tag
from markdownify import ATX, MarkdownConverter

BASE_URL = "https://www.scheme.com/tspl4/"
TOC_REL = "index.html"
USER_AGENT = "Mozilla/5.0 (compatible; personal-reference-converter/1.0)"
REQUEST_DELAY_SECONDS = 1.5
REQUEST_ATTEMPTS = 4  # the server now and then drops a connection

REPO_ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = REPO_ROOT / "libros" / "dybvig-tspl4"
RAW_DIR = OUT_DIR / ".crudo"
IMG_DIR = OUT_DIR / "imagenes"
IMG_DIR_LINK = "imagenes"

# Images that stand for a symbol or a short formula, as (text inside code,
# HTML in running text). None as the second item means "same as the first".
GHOST_ARROW = "gifs/ghostRightarrow.gif"  # an invisible arrow, used to align results
INLINE_MATH: dict[str, tuple[str, str | None]] = {
    GHOST_ARROW: ("\xa0", None),
    "math/tspl/0.gif": ("⇒", None),
    "math/tspl/3.gif": ("⋮", None),
    "math/tspl/5.gif": ("√(b² − 4ac)", "√(<i>b</i>² − 4<i>ac</i>)"),
    "math/tspl/8.gif": ("⟶", None),
    "math/tspl/9.gif": ("→", None),
    "math/tspl/10.gif": ("√n", "√<i>n</i>"),
    "math/tspl/11.gif": ("−∞", None),
    "math/tspl/12.gif": ("+∞", None),
    "math/tspl/13.gif": ("∞", None),
    "math/tspl/14.gif": ("−π", None),
    "math/tspl/15.gif": ("+π", None),
    "math/tspl/16.gif": ("+√(x² + y²)", "+√(<i>x</i>² + <i>y</i>²)"),
    "math/tspl/20.gif": ("ς", None),
    "math/tspl/21.gif": ("Σ", None),
    "math/tspl/22.gif": ("σ", None),
    "math/tspl/23.gif": ("0 ≤ n ≤ #xD7FF", "0 ≤ <i>n</i> ≤ <code>#xD7FF</code>"),
    "math/tspl/24.gif": (
        "#xE000 ≤ n ≤ #x10FFFF",
        "<code>#xE000</code> ≤ <i>n</i> ≤ <code>#x10FFFF</code>",
    ),
    "math/tspl/25.gif": ("λ", None),
    "math/tspl/36.gif": ("W_N^mn", "<i>W</i><sub><i>N</i></sub><sup><i>mn</i></sup>"),
    "math/tspl/38.gif": (
        "W_N^m(N/2)",
        "<i>W</i><sub><i>N</i></sub><sup><i>m</i>(<i>N</i>/2)</sup>",
    ),
    "math/tspl/43.gif": (
        "W_N^0 = e^0 = 1",
        "<i>W</i><sub><i>N</i></sub><sup>0</sup> = <i>e</i><sup>0</sup> = 1",
    ),
    "math/tspl/46.gif": ("W_N", "<i>W</i><sub><i>N</i></sub>"),
    "math/tspl/47.gif": (
        "{W_N^n} n=0..N/2−1",
        "{<i>W</i><sub><i>N</i></sub><sup><i>n</i></sup>}"
        "<sub><i>n</i>=0</sub><sup><i>N</i>/2−1</sup>",
    ),
    "math/tspl/49.gif": ("σ(e₁) = σ(e₂)", "σ(<i>e</i>₁) = σ(<i>e</i>₂)"),
}

# Images kept as images (diagrams and displayed formulas), with an alt text
# that says what they show. The formulas are transcribed in plain text.
DISPLAY_ALT: dict[str, str] = {
    "math/tspl/1.gif": "box-and-pointer diagram of (a b c d)",
    "math/tspl/2.gif": "box-and-pointer diagram",
    "math/tspl/4.gif": "(−b ± √(b² − 4ac)) / 2a",
    "math/tspl/6.gif": "box-and-pointer diagram",
    "math/tspl/7.gif": "vector diagram",
    "math/tspl/17.gif": "sin⁻¹(z) = −i log(iz + √(1 − z²))",
    "math/tspl/18.gif": "cos⁻¹(z) = π/2 − sin⁻¹(z)",
    "math/tspl/19.gif": "tan⁻¹(z) = (log(1 + iz) − log(1 − iz)) / (2i)",
    "math/tspl/26.gif": "C_ij = Σ_{k=0}^{n−1} A_ik B_kj",
    "math/tspl/27.gif": "1/2 × (1 2 3) = (1/2 1 3/2)",
    "math/tspl/28.gif": (
        "−2 × ((3 −2 −1) (−3 0 −5) (7 −1 −1)) = ((−6 4 2) (6 0 10) (−14 2 2))"
    ),
    "math/tspl/29.gif": "(1 2 3) × ((2 3) (3 4) (4 5)) = (20 26)",
    "math/tspl/30.gif": "((2 3 4) (3 4 5)) × ((1) (2) (3)) = ((20) (26))",
    "math/tspl/31.gif": (
        "((1 2 3) (4 5 6)) × ((1 2 3 4) (2 3 4 5) (3 4 5 6)) = ((14 20 26 32) (32 47 62 77))"
    ),
    "math/tspl/32.gif": "X(m) = Σ_{n=0}^{N−1} x(n) e^{−i2πmn/N}",
    "math/tspl/33.gif": "W_N = e^{−i2π/N}",
    "math/tspl/34.gif": "X(m) = Σ_{n=0}^{N−1} x(n) W_N^{mn}",
    "math/tspl/35.gif": (
        "X(m) = Σ_{n=0}^{N/2−1} x(n) W_N^{mn} + Σ_{n=N/2}^{N−1} x(n) W_N^{mn}"
        " = Σ_{n=0}^{N/2−1} [x(n) W_N^{mn} + x(n+N/2) W_N^{m(n+N/2)}]"
    ),
    "math/tspl/37.gif": "X(m) = Σ_{n=0}^{N/2−1} [x(n) + x(n+N/2) W_N^{m(N/2)}] W_N^{mn}",
    "math/tspl/39.gif": "W_N^{m(N/2)} = W_2^m = e^{−iπm} = 1 if m even, −1 if m odd",
    "math/tspl/40.gif": (
        "X(2k) = Σ_{n=0}^{N/2−1} [x(n) + x(n+N/2)] W_N^{2kn}"
        " = Σ_{n=0}^{N/2−1} [x(n) + x(n+N/2)] W_{N/2}^{kn};"
        " X(2k+1) = Σ_{n=0}^{N/2−1} [x(n) − x(n+N/2)] W_N^{(2k+1)n}"
        " = Σ_{n=0}^{N/2−1} [x(n) − x(n+N/2)] W_N^n W_{N/2}^{kn}"
    ),
    "math/tspl/41.gif": "{[x(n) − x(n+N/2)] W_N^n}_{n=0}^{N/2−1}",
    "math/tspl/42.gif": (
        "RFFT{x(n)}_{n=0}^{1} = {X(m)}_{m=0}^{1} = {x(0)+x(1), [x(0)−x(1)] W_2^0}"
        " = {x(0)+x(1), x(0)−x(1)}"
    ),
    "math/tspl/44.gif": (
        "RFFT{x(n)}_{n=0}^{N−1} = {X(m)}_{n=0}^{N−1} ="
        " RFFT{x(n) + x(n+N/2)}_{n=0}^{N/2−1} for m even;"
        " RFFT{(x(n) − x(n+N/2)) W_N^n}_{n=0}^{N/2−1} for m odd"
    ),
    "math/tspl/45.gif": "x(n) = (1/N) Σ_{m=0}^{N−1} X(m) e^{i2πmn/N}",
    "math/tspl/48.gif": "diagram of the recursive FFT (butterfly, recursive and interlace stages)",
    "math/tspl/50.gif": "box-and-pointer diagram",
    "math/tspl/51.gif": "range of Unicode scalar values, lower part",
    "math/tspl/52.gif": "range of Unicode scalar values, upper part",
}
# The artist's signature, printed next to every chapter illustration.
DROPPED_IMAGES = {"canned/jph.png"}

SUBSCRIPTS = dict(
    zip("0123456789+-=()aehijklmnoprstuvx", "₀₁₂₃₄₅₆₇₈₉₊₋₌₍₎ₐₑₕᵢⱼₖₗₘₙₒₚᵣₛₜᵤᵥₓ")
)
SUPERSCRIPTS = dict(zip("0123456789+-=()in", "⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻⁼⁽⁾ⁱⁿ"))

RE_ASCII_SPACE = re.compile(r"[ \t\r\n]+")
RE_FENCE_LINE = re.compile(r"^\s*(```|~~~)")
RE_EXERCISE_HEADING = re.compile(r"^\s*Exercise\s+([\d.]+)\s*$")
RE_CHAPTER_TITLE = re.compile(r"^Chapter\s+(\d+)\.\s+(.*)$")
RE_MD_ANCHOR = re.compile(r'<a id="([^"]+)"></a>')
RE_MD_LINK = re.compile(r"\]\(([^)\s]+)\)")
RE_ITEM_LABEL = re.compile(r"^[\s\xa0]*[a-z]\.[\s\xa0]*$")


def slugify(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def page_url(rel_path: str) -> str:
    return urljoin(BASE_URL, rel_path)


def to_script(text: str, table: dict[str, str]) -> str | None:
    """Return text in Unicode sub/superscript characters, or None if one is missing."""
    if text and all(char in table for char in text):
        return "".join(table[char] for char in text)
    return None


def image_rel(img: Tag) -> str:
    absolute = urljoin(BASE_URL, img.get("src") or "")
    return absolute[len(BASE_URL) :] if absolute.startswith(BASE_URL) else absolute


class PoliteFetcher:
    """Sequential HTTP client with a cache on disk and a delay between requests."""

    def __init__(self) -> None:
        self._client = httpx.Client(
            headers={"User-Agent": USER_AGENT},
            follow_redirects=True,
            timeout=60.0,
        )
        self._last_request_monotonic_seconds = 0.0
        self.failures: list[str] = []

    def _wait(self, delay_seconds: float) -> None:
        wait_seconds = delay_seconds - (
            time.monotonic() - self._last_request_monotonic_seconds
        )
        if wait_seconds > 0:
            time.sleep(wait_seconds)

    def get(self, url: str, cache_path: Path) -> bytes | None:
        if cache_path.exists():
            return cache_path.read_bytes()
        for attempt in range(1, REQUEST_ATTEMPTS + 1):
            self._wait(REQUEST_DELAY_SECONDS * attempt)
            print(f"fetch {url}" + (f" (attempt {attempt})" if attempt > 1 else ""))
            try:
                response = self._client.get(url)
                response.raise_for_status()
            except httpx.HTTPError as error:
                print(f"  failed: {error}")
                continue
            finally:
                self._last_request_monotonic_seconds = time.monotonic()
            cache_path.parent.mkdir(parents=True, exist_ok=True)
            cache_path.write_bytes(response.content)
            return response.content
        self.failures.append(url)
        return None


# -- table of contents -------------------------------------------------------


@dataclass
class TocPage:
    rel_path: str  # "further.html"
    anchor: str  # "./further:h0"
    title: str  # "Chapter 3. Going Further"
    md_name: str  # "04-ch03-going-further.md"
    sections: list[tuple[str, str]] = field(default_factory=list)  # (anchor, title)


def clean_text(text: str) -> str:
    return " ".join(text.replace("\xa0", " ").split())


def read_toc(html: str) -> list[TocPage]:
    """Return the pages listed on the site's table of contents, in reading order."""
    soup = BeautifulSoup(html, "html5lib")
    chapters = soup.find("ul", class_="tocchapter")
    if chapters is None:
        raise ValueError(f"{TOC_REL}: table of contents not found")
    pages: list[TocPage] = []
    for item in chapters.find_all("li", recursive=False):
        link = item.find("a", class_="toc")
        rel_path, _, anchor = link["href"].removeprefix("./").partition("#")
        title = clean_text(link.get_text())
        chapter = RE_CHAPTER_TITLE.match(title)
        slug = (
            f"ch{int(chapter.group(1)):02d}-{slugify(chapter.group(2))}"
            if chapter
            else slugify(title)
        )
        page = TocPage(rel_path, anchor, title, f"{len(pages) + 1:02d}-{slug}.md")
        sections = item.find("ul", class_="tocsection")
        for section in sections.find_all("a", class_="toc") if sections else []:
            section_rel, _, section_anchor = section["href"].removeprefix("./").partition("#")
            if section_rel != rel_path:
                raise ValueError(f"{TOC_REL}: section {section['href']} outside {rel_path}")
            page.sections.append((section_anchor, clean_text(section.get_text())))
        pages.append(page)
    return pages


def read_permission_statement(html: str) -> list[str]:
    """Return the copyright block of the site, one line per <br>, as displayed.

    The last line ("to order this book / about this book") is only links and
    is left out.
    """
    soup = BeautifulSoup(html, "html5lib")
    rule = soup.find("hr", class_="copyright")
    block = rule.find_next("p") if rule else None
    if block is None:
        raise ValueError(f"{TOC_REL}: copyright statement not found")
    lines: list[tuple[str, str]] = []  # (whole line, text outside links)
    current = outside_links = ""
    for node in block.descendants:
        if isinstance(node, Tag) and node.name == "br":
            lines.append((current, outside_links))
            current = outside_links = ""
        elif isinstance(node, NavigableString) and not isinstance(node, Comment):
            current += str(node)
            if node.find_parent("a") is None:
                outside_links += str(node)
    lines.append((current, outside_links))
    return [
        clean_text(line)
        for line, outside in lines
        if clean_text(line) and clean_text(outside).strip("/ ")
    ]


# -- links -------------------------------------------------------------------


class LinkMap:
    """Where each page of the site lives locally, and which anchors are used."""

    def __init__(self, pages: list[TocPage]) -> None:
        self.md_name_by_rel = {page.rel_path: page.md_name for page in pages}
        self.used_anchors: dict[str, set[str]] = {}

    def split(self, href: str, from_rel: str) -> tuple[str, str] | None:
        """Return (page, fragment) for a link inside the book, else None."""
        absolute = urljoin(page_url(from_rel), href)
        if not absolute.startswith(BASE_URL):
            return None
        path, _, fragment = absolute[len(BASE_URL) :].partition("#")
        return path or from_rel, fragment

    def record_links(self, rel_path: str, soup: Tag) -> None:
        for link in soup.find_all("a", href=True):
            target = self.split(link["href"], rel_path)
            if target and target[1]:
                self.used_anchors.setdefault(target[0], set()).add(target[1])

    def is_used(self, rel_path: str, name: str | None) -> bool:
        return bool(name) and name in self.used_anchors.get(rel_path, set())

    def resolve(self, href: str, from_rel: str) -> str:
        target = self.split(href, from_rel)
        if target is None:
            return href
        path, fragment = target
        if path == TOC_REL:
            return "README.md" + (f"#{fragment}" if fragment else "")
        if path not in self.md_name_by_rel:
            return page_url(path) + (f"#{fragment}" if fragment else "")
        if path == from_rel and fragment:
            return f"#{fragment}"
        return self.md_name_by_rel[path] + (f"#{fragment}" if fragment else "")


# -- HTML clean-up before conversion ------------------------------------------


def code_text(tt: Tag) -> str:
    """Text of a <tt> as a browser shows it: &nbsp; and <br> are the layout."""
    parts: list[str] = []

    def walk(node: Tag) -> None:
        for child in node.children:
            if isinstance(child, Comment):
                continue
            if isinstance(child, NavigableString):
                parts.append(RE_ASCII_SPACE.sub(" ", str(child)))
            elif child.name == "br":
                parts.append("\n")
            elif child.name == "img":
                parts.append(INLINE_MATH.get(image_rel(child), (f"[{image_rel(child)}]",))[0])
            elif child.name in ("sub", "sup"):
                text = RE_ASCII_SPACE.sub("", child.get_text())
                table, mark = (SUBSCRIPTS, "_") if child.name == "sub" else (SUPERSCRIPTS, "^")
                parts.append(to_script(text, table) or f"{mark}{text}")
            else:
                walk(child)

    walk(tt)
    text = re.sub(" +", " ", "".join(parts))
    # Collapsible spaces at the start and end of a line are not displayed.
    lines = [line.strip(" ").replace("\xa0", " ").rstrip() for line in text.split("\n")]
    while lines and not lines[0]:
        lines.pop(0)
    while lines and not lines[-1]:
        lines.pop()
    return "\n".join(lines)


def is_listing(paragraph: Tag) -> bool:
    """A listing is a <p> whose only content is one <tt>."""
    content = [
        child
        for child in paragraph.children
        if not (isinstance(child, NavigableString) and not child.strip())
        and not isinstance(child, Comment)
    ]
    return len(content) == 1 and isinstance(content[0], Tag) and content[0].name == "tt"


def anchor_tags(soup: BeautifulSoup, names: list[str]) -> list[Tag]:
    return [soup.new_tag("a", attrs={"name": name}) for name in names]


def convert_code_elements(soup: BeautifulSoup) -> int:
    """Turn listings into <pre> and inline <tt> into <code>; return the listing count."""
    listings = 0
    for paragraph in list(soup.find_all("p")):
        if not is_listing(paragraph):
            continue
        tt = paragraph.find("tt")
        names = [a["name"] for a in tt.find_all("a", attrs={"name": True})]
        pre = soup.new_tag("pre")
        pre.string = code_text(tt)
        for anchor in anchor_tags(soup, names):
            paragraph.insert_before(anchor)
        paragraph.replace_with(pre)
        listings += 1
    for tt in list(soup.find_all("tt")):
        names = [a["name"] for a in tt.find_all("a", attrs={"name": True})]
        code = soup.new_tag("code")
        code.string = code_text(tt).replace("\n", " ")
        for anchor in anchor_tags(soup, names):
            tt.insert_before(anchor)
        tt.replace_with(code)
    return listings


def convert_prose_images(soup: BeautifulSoup, problems: list[str]) -> None:
    """Replace symbol images in running text by their Unicode form."""
    for img in list(soup.find_all("img")):
        rel = image_rel(img)
        if rel in DROPPED_IMAGES:
            img.decompose()
        elif rel in INLINE_MATH:
            code_form, html_form = INLINE_MATH[rel]
            fragment = BeautifulSoup(html_form or code_form, "html.parser")
            img.replace_with(*list(fragment.contents))
        elif rel.startswith("math/") and rel not in DISPLAY_ALT:
            problems.append(f"unknown formula image {rel}")


BLOCK_TAGS = {"p", "pre", "table", "ul", "ol", "dl", "div", "h1", "h2", "h3", "h4", "hr"}


def convert_exercises(soup: BeautifulSoup) -> int:
    """Make "<h4>Exercise 3.1.1</h4> text" a paragraph that starts in bold."""
    count = 0
    for heading in list(soup.find_all("h4")):
        match = RE_EXERCISE_HEADING.match(heading.get_text().replace("\xa0", " "))
        if not match:
            continue
        paragraph = soup.new_tag("p")
        for anchor in heading.find_all("a", attrs={"name": True}):
            paragraph.append(soup.new_tag("a", attrs={"name": anchor["name"]}))
        label = soup.new_tag("b")
        label.string = f"Exercise {match.group(1)}."
        paragraph.append(label)
        # The statement follows the heading as loose inline content.
        statement = []
        while (sibling := heading.next_sibling) is not None:
            if isinstance(sibling, Tag) and sibling.name in BLOCK_TAGS:
                break
            statement.append(sibling.extract())
        if statement and isinstance(statement[0], NavigableString):
            statement[0] = NavigableString(" " + statement[0].lstrip())
        else:
            paragraph.append(" ")
        for node in statement:
            paragraph.append(node)
        heading.replace_with(paragraph)
        count += 1
    return count


def convert_form_definitions(soup: BeautifulSoup) -> None:
    """Write "<b>syntax</b>: " as "<b>syntax:</b> ", like "returns:" and "libraries:"."""
    for span in soup.find_all("span", class_="formdef"):
        label = span.find("b")
        after = label.next_sibling if label else None
        if isinstance(after, NavigableString) and after.startswith(":"):
            label.string = label.get_text() + ":"
            after.replace_with(" " + after[1:].lstrip())


def move_list_anchors(soup: BeautifulSoup) -> None:
    """Move <a name> written between <li> items into the next item.

    The site writes "<a name=g65></a><li>..."; since </li> is implied, a parser
    leaves the anchor at the end of the previous item, or directly in the list
    before the first item.
    """
    for lst in soup.find_all(["ol", "ul"]):
        for anchor in lst.find_all("a", attrs={"name": True}, recursive=False):
            item = anchor.find_next_sibling("li")
            if item is not None:
                item.insert(0, anchor.extract())
        for item in lst.find_all("li", recursive=False):
            following = item.find_next_sibling("li")
            if following is None:
                continue
            trailing: list[Tag] = []
            for child in reversed(list(item.children)):
                if isinstance(child, NavigableString) and not child.strip():
                    continue
                if isinstance(child, Tag) and child.name == "a" and child.get("name") \
                        and not child.get_text().strip():
                    trailing.append(child)
                    continue
                break
            for anchor in trailing:  # nearest first, so inserting at 0 keeps the order
                following.insert(0, anchor.extract())


def prepare_page(soup: BeautifulSoup, rel_path: str, problems: list[str]) -> tuple[Tag, int, int]:
    """Clean a page's <body>; return it, its listing count and its exercise count."""
    body = soup.body
    rule = body.find("hr", class_="copyright")
    if rule is None:
        raise ValueError(f"{rel_path}: copyright footer not found")
    for node in list(rule.find_all_next()) + [rule]:
        if isinstance(node, Tag) and node.parent is not None:
            node.extract()
    # Whatever text was left after the footer has no parent tag now; drop it.
    for node in list(body.children)[::-1]:
        if isinstance(node, NavigableString) and not node.strip():
            node.extract()
        else:
            break

    heading = body.find("h1")
    if heading is None:
        raise ValueError(f"{rel_path}: title not found")
    # Anchors and the chapter illustration come before the title: move them after it.
    for node in list(heading.find_previous_siblings())[::-1]:
        if node.name == "a" and node.get("name"):
            heading.insert(0, node.extract())
        elif node.name == "div":
            node.extract()
            images = [img for img in node.find_all("img") if image_rel(img) not in DROPPED_IMAGES]
            figure = soup.new_tag("p")
            for img in images:
                figure.append(img)
            heading.insert_after(figure)

    listings = convert_code_elements(soup)
    convert_prose_images(soup, problems)
    exercises = convert_exercises(soup)
    convert_form_definitions(soup)
    move_list_anchors(soup)
    plain_spaces_in_text(body)
    return body, listings, exercises


def plain_spaces_in_text(body: Tag) -> None:
    """Write &nbsp; in running text as a space.

    markdownify strips it at the edge of <b> or <i> ("<b>Exercise 2.2.1.&nbsp;</b>(page")
    instead of moving it outside the markers, which glues the words together.
    Code keeps its own text.
    """
    for text in list(body.find_all(string=True)):
        if isinstance(text, Comment) or "\xa0" not in text:
            continue
        if text.find_parent(["pre", "code"]) is None:
            text.replace_with(text.replace("\xa0", " "))


# -- Markdown ------------------------------------------------------------------


class BookConverter(MarkdownConverter):
    """markdownify converter with the book's own conventions."""

    def __init__(
        self,
        rel_path: str,
        links: LinkMap,
        fetcher: PoliteFetcher,
        **options,
    ) -> None:
        options.setdefault("heading_style", ATX)
        options.setdefault("bullets", "-")
        options.setdefault("wrap", True)  # one line per paragraph
        options.setdefault("wrap_width", None)
        super().__init__(**options)
        self.rel_path = rel_path
        self.links = links
        self.fetcher = fetcher
        self.images: list[str] = []

    def escape(self, text, parent_tags):
        text = super().escape(text, parent_tags)
        # "<variable>" in the text would be read as an HTML tag.
        return re.sub(r"<(?=[A-Za-z/!?])", r"\\<", text)

    # -- links and anchors -------------------------------------------------

    def anchor_html(self, name: str | None) -> str:
        """Keep a named anchor only if some link in the book points to it."""
        if not self.links.is_used(self.rel_path, name):
            return ""
        return f'<a id="{name}"></a>'

    def convert_a(self, el, text, parent_tags):
        anchor = self.anchor_html(el.get("name"))
        href = el.get("href")
        if href and text.strip():
            return f"{anchor}[{text}]({self.links.resolve(href, self.rel_path)})"
        return anchor + text

    # -- images ------------------------------------------------------------

    def convert_img(self, el, text, parent_tags):
        rel = image_rel(el)
        local_name = rel.removeprefix("canned/").replace("math/tspl/", "math-").replace("/", "-")
        self.fetcher.get(page_url(rel), IMG_DIR / local_name)
        self.images.append(local_name)
        alt = DISPLAY_ALT.get(rel, "illustration" if rel.startswith("canned/") else "")
        return f"![{alt}]({IMG_DIR_LINK}/{local_name})"

    # -- code, headings, scripts ---------------------------------------------

    def convert_pre(self, el, text, parent_tags):
        code = el.get_text()
        fence = "~~~" if "```" in code else "```"
        return f"\n\n{fence}scheme\n{code}\n{fence}\n\n"

    def convert_hN(self, n, el, text, parent_tags):
        # The site uses <h1> for the page title and <h3> for its sections.
        return super().convert_hN({1: 1, 2: 2, 3: 2}.get(n, 3), el, text, parent_tags)

    def convert_sub(self, el, text, parent_tags):
        unicode = to_script(RE_ASCII_SPACE.sub("", el.get_text()), SUBSCRIPTS)
        return unicode or f"<sub>{text}</sub>"

    def convert_sup(self, el, text, parent_tags):
        unicode = to_script(RE_ASCII_SPACE.sub("", el.get_text()), SUPERSCRIPTS)
        return unicode or f"<sup>{text}</sup>"

    # -- tables ------------------------------------------------------------

    def cell_inline(self, cell: Tag) -> str:
        text = self.process_tag(cell, parent_tags={"_inline", "td"})
        text = " ".join(text.replace("\xa0", " ").split())
        return text.replace("|", "\\|")

    def convert_table(self, el, text, parent_tags):
        rows = [row.find_all(["td", "th"], recursive=False) for row in el.find_all("tr")]
        # Drop empty rows and the rule drawn as a row under a header.
        rows = [cells for cells in rows if cells and any(c.get_text().strip() for c in cells)]
        if not rows:
            return text
        if all(len(cells) == 2 and RE_ITEM_LABEL.match(cells[0].get_text()) for cells in rows):
            return self.label_list(rows)
        width = max(len(cells) for cells in rows)
        matrix = [
            [self.cell_inline(cell) for cell in cells] + [""] * (width - len(cells))
            for cells in rows
        ]
        if all(cell.name == "th" for cell in rows[0]):
            header, body = matrix[0], matrix[1:]
        else:
            header, body = [""] * width, matrix
        lines = ["| " + " | ".join(header) + " |", "|" + "---|" * width]
        lines += ["| " + " | ".join(cells) + " |" for cells in body]
        return "\n\n" + "\n".join(lines) + "\n\n"

    def label_list(self, rows: list[list[Tag]]) -> str:
        """The parts of an exercise ("a.", "b.", ...) are a two-column table on the
        site; a list keeps the listings some parts hold."""
        items = []
        for label_cell, content_cell in rows:
            label = " ".join(label_cell.get_text().replace("\xa0", " ").split())
            content = tidy_markdown(self.process_tag(content_cell, parent_tags=set())).strip()
            content = "\n".join(
                ("  " + line if line.strip() else "") for line in content.split("\n")
            )
            if RE_FENCE_LINE.match(content):
                items.append(f"- *{label}*\n\n{content}")  # a fence starts its own line
            else:
                items.append(f"- *{label}* {content.lstrip()}")
        joiner = "\n\n" if any("\n" in item for item in items) else "\n"
        return "\n\n" + joiner.join(items) + "\n\n"

    def convert_dl(self, el, text, parent_tags):
        """A definition list becomes "- term definition": GitHub-flavoured
        Markdown has no definition lists."""
        items = []
        for term in el.find_all("dt", recursive=False):
            definition = term.find_next_sibling(["dd", "dt"])
            term_md = " ".join(self.inner_markdown(term).split())
            body = self.inner_markdown(definition) if definition and definition.name == "dd" else ""
            body = "\n".join(("  " + line if line.strip() else "") for line in body.split("\n"))
            items.append(f"- {term_md} {body.lstrip()}".rstrip())
        return "\n\n" + "\n".join(items) + "\n\n"

    def inner_markdown(self, el: Tag) -> str:
        """Markdown of an element's children, without the element's own conversion."""
        text = "".join(self.process_element(child, parent_tags={el.name}) for child in el.children)
        return tidy_markdown(text).strip()

    # convert_table() lays out rows and cells itself.
    def convert_td(self, el, text, parent_tags):
        return text

    convert_th = convert_td
    convert_tr = convert_td

    def convert_span(self, el, text, parent_tags):
        return text


def tidy_markdown(markdown: str) -> str:
    """Normalize spacing outside code blocks; leave code untouched."""
    out_lines: list[str] = []
    in_code = False
    fence = ""
    for line in markdown.split("\n"):
        match = RE_FENCE_LINE.match(line)
        if match and (not in_code or match.group(1) == fence):
            in_code = not in_code
            fence = match.group(1)
            out_lines.append(line)
            continue
        if not in_code:
            line = line.replace("\xa0", " ")
            hard_break = line.endswith("  ") and line.strip()
            line = line.rstrip() + ("  " if hard_break else "")
            if not line.strip():
                line = ""
            if re.match(r" \S", line) and out_lines and out_lines[-1].endswith("  "):
                line = line[1:]  # the space after a <br> is not displayed
            if not line and out_lines and not out_lines[-1]:
                continue  # one blank line between blocks is enough
        out_lines.append(line)
    # A hard break at the end of a paragraph means nothing.
    for index, line in enumerate(out_lines):
        if line.endswith("  ") and (index + 1 == len(out_lines) or not out_lines[index + 1]):
            out_lines[index] = line.rstrip()
    return "\n".join(out_lines).strip() + "\n"


@dataclass
class PageResult:
    page: TocPage
    markdown: str
    listings_html: int
    exercises_html: int
    images: list[str]


def convert_page(
    page: TocPage, html: str, links: LinkMap, fetcher: PoliteFetcher, problems: list[str]
) -> PageResult:
    soup = BeautifulSoup(html, "html5lib")
    body, listings, exercises = prepare_page(soup, page.rel_path, problems)
    converter = BookConverter(page.rel_path, links, fetcher)
    markdown = tidy_markdown(converter.convert_soup(body))
    title, _, rest = markdown.partition("\n")
    markdown = f"{title}\n\nSource: <{page_url(page.rel_path)}>\n{rest}"
    return PageResult(page, markdown, listings, exercises, converter.images)


# -- checks --------------------------------------------------------------------


def check_links(out_dir: Path, names: list[str]) -> list[str]:
    """Return every local link whose file or anchor does not exist."""
    anchors = {
        name: set(RE_MD_ANCHOR.findall((out_dir / name).read_text(encoding="utf-8")))
        for name in names
    }
    broken = []
    for name in names:
        for target in RE_MD_LINK.findall((out_dir / name).read_text(encoding="utf-8")):
            if "://" in target or target.startswith(IMG_DIR_LINK + "/"):
                continue
            path, _, fragment = target.partition("#")
            path = path or name
            if path not in anchors:
                broken.append(f"{name}: {target} (no such file)")
            elif fragment and fragment not in anchors[path]:
                broken.append(f"{name}: {target} (no such anchor)")
    return broken


def count_fences(markdown: str) -> int:
    return sum(
        1 for line in markdown.split("\n") if line.lstrip().startswith(("```scheme", "~~~scheme"))
    )


def count_exercises(markdown: str) -> int:
    return len(re.findall(r"\*\*Exercise \d+(?:\.\d+)+\.\*\*", markdown))


# -- README ----------------------------------------------------------------------


def write_readme(
    pages: list[TocPage],
    permission: list[str],
    results: list[PageResult],
    failures: list[str],
    problems: list[str],
) -> None:
    contents = []
    for number, page in enumerate(pages, start=1):
        contents.append(f"{number}. [{page.title}]({page.md_name})")
        for anchor, title in page.sections:
            contents.append(f"    - [{title}]({page.md_name}#{anchor})")
    quoted = "\n".join(f"> {line}  " for line in permission).rstrip()
    listings = sum(r.listings_html for r in results)
    exercises = sum(r.exercises_html for r in results)
    image_names = {name for r in results for name in r.images}
    formulas = len([name for name in image_names if name.startswith("math-")])
    illustrations = len(image_names) - formulas
    issues = [f"- Download failed: {url}" for url in failures] + [f"- {p}" for p in problems]
    issues_text = (
        "\n\nProblems found on the last run:\n\n" + "\n".join(issues) if issues else ""
    )
    readme = f"""\
# The Scheme Programming Language, Fourth Edition

- **Author:** R. Kent Dybvig
- **Illustrations:** Jean-Pierre Hébert
- **Edition:** fourth edition, The MIT Press, 2009 (ISBN 978-0-262-51298-5)
- **Source:** <{page_url("")}> (HTML edition on the author's site)

The copyright and permission statement at the foot of every page of the site
reads:

{quoted}

This Markdown conversion is therefore for personal reference only: it lives
under the git-ignored `libros/` directory and must not be published or
redistributed.

## Contents

{chr(10).join(contents)}

## Conventions

- One file per page of the site's table of contents, in its order. Each file
  starts with the page title and its source URL; navigation and the copyright
  footer are dropped.
- Listings ({listings} in all) are fenced `scheme` blocks with the original
  layout; the site draws them with `&nbsp;` and `<br>` inside `<tt>`, not
  with `<pre>`. `⇒` marks the value of an expression.
- Form entries keep the book's labels in bold: **syntax:** or
  **procedure:** followed by the form as code, then **returns:** and
  **libraries:**.
- Exercises ({exercises} in all) are paragraphs that start with
  **Exercise N.N.N.**; their anchors are kept, so the answers page links back
  to each exercise.
- Every anchor that some link of the book points to is kept as
  `<a id="..."></a>` with its original name (`./control:s16`, `g51`,
  `defn:let*`, ...), and links between pages point to the local `.md` files,
  so section references, page-number links and the index all resolve.
- Symbols drawn as images (`⇒`, `→`, `∞`, `π`, `λ`, `σ`, square roots, ...)
  are written in Unicode; subscripts and superscripts too, where Unicode has
  the character (`expr₁`, `Revised⁶`). Diagrams and displayed formulas
  ({formulas}) stay images in `imagenes/`, with the formula transcribed in
  the alt text; so do the chapter illustrations ({illustrations}).
- The "about this book" page linked from the site's footer is not part of the
  table of contents and is not converted.

## How to regenerate

From the repository root (`curso-de-scheme/`):

```sh
uv run --group libros tools/html2md_tspl4.py
```

Raw HTML is cached in `.crudo/` and images in `imagenes/`; delete them to
download again (sequential requests, at least {REQUEST_DELAY_SECONDS} s apart,
generic User-Agent, retried when the server drops the connection).

## Known defects

- Italics inside code are lost: the book sets meta-variables in italics
  (`(apply procedure obj ... list)`), and a Markdown code span or block cannot
  show them. A subscript without a Unicode character is written `n_d` in
  code and `n<sub>d</sub>` in text.
- Displayed formulas and diagrams are images; their alt text is a plain-text
  transcription, not typeset mathematics. The two images of the Unicode
  scalar-value ranges in the formal syntax are too small to transcribe
  reliably and keep a descriptive alt text only.
- Page numbers of the printed book appear as link texts ("page 455"), as on
  the site; they link to the right place but mean nothing in this copy.
- The artist's signature image that follows each chapter illustration is
  dropped; the illustrations are kept.
- Grammar productions and the summary of forms are Markdown tables without
  the typeset alignment of the book; the parts of an exercise ("a.", "b.",
  ...) and the definition lists of Section 7.5 are bullet lists.{issues_text}
"""
    (OUT_DIR / "README.md").write_text(readme, encoding="utf-8", newline="\n")


def main() -> None:
    fetcher = PoliteFetcher()
    toc_raw = fetcher.get(page_url(TOC_REL), RAW_DIR / TOC_REL)
    if toc_raw is None:
        raise SystemExit("could not download the table of contents")
    toc_html = toc_raw.decode("utf-8")
    pages = read_toc(toc_html)
    permission = read_permission_statement(toc_html)

    links = LinkMap(pages)
    links.record_links(TOC_REL, BeautifulSoup(toc_html, "html5lib"))
    html_by_rel: dict[str, str] = {}
    for page in pages:
        raw = fetcher.get(page_url(page.rel_path), RAW_DIR / page.rel_path)
        if raw is None:
            continue
        html_by_rel[page.rel_path] = raw.decode("utf-8")
        links.record_links(page.rel_path, BeautifulSoup(html_by_rel[page.rel_path], "html5lib"))

    problems: list[str] = []
    results: list[PageResult] = []
    for page in pages:
        if page.rel_path not in html_by_rel:
            continue
        result = convert_page(page, html_by_rel[page.rel_path], links, fetcher, problems)
        (OUT_DIR / page.md_name).write_text(result.markdown, encoding="utf-8", newline="\n")
        results.append(result)

    names = [r.page.md_name for r in results]
    problems += check_links(OUT_DIR, names)
    for result in results:
        fences = count_fences(result.markdown)
        exercises = count_exercises(result.markdown)
        if fences != result.listings_html:
            problems.append(
                f"{result.page.md_name}: {fences} code blocks for {result.listings_html} listings"
            )
        if exercises != result.exercises_html:
            problems.append(
                f"{result.page.md_name}: {exercises} exercises of {result.exercises_html}"
            )
        print(
            f"wrote {result.page.md_name}: {fences} code blocks,"
            f" {exercises} exercises, {len(set(result.images))} images"
        )

    write_readme(pages, permission, results, fetcher.failures, problems)
    print("wrote README.md")
    problems += [p for p in check_links(OUT_DIR, ["README.md"] + names) if p.startswith("README")]
    print(
        f"total: {len(results)} pages, {sum(count_fences(r.markdown) for r in results)}"
        f" code blocks, {sum(count_exercises(r.markdown) for r in results)} exercises,"
        f" {len({n for r in results for n in r.images})} images"
    )
    for problem in problems:
        print(f"PROBLEM: {problem}")
    if fetcher.failures:
        print("FAILED downloads:\n  " + "\n  ".join(fetcher.failures))


if __name__ == "__main__":
    main()
