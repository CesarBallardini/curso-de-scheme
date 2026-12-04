"""Convert the online edition of *How to Design Programs*, 2nd ed. (Felleisen,
Findler, Flatt and Krishnamurthi, MIT Press) to Markdown.

The book is in copyright; its site provides it under the Creative Commons
BY-NC-ND licence, which allows no derivatives to be shared. The output
therefore stays local (libros/ is git-ignored) and is never published.

Usage (from the repository root):

    uv run --group libros tools/html2md_htdp.py

The current release is read from the cover page of https://htdp.org/, whose
"Current version of the book" link names a dated directory
(https://htdp.org/2026-5-28/Book/). Raw HTML is cached in
libros/felleisen-et-al-htdp/.crudo/ (the cover page, then one directory per
release) and images in libros/felleisen-et-al-htdp/imagenes/, so re-runs do
not hit the network; delete those directories to fetch again. Requests are
sequential, with a delay between them and a generic User-Agent.

Output, in libros/felleisen-et-al-htdp/:

- NN-<slug>.md   one file per page of the book's table of contents (preface,
                 prologue, parts I-VI, intermezzos, epilogue), in reading order;
- README.md      title, authors, source, licence statement, chapter list.

The site is Racket Scribble output. A listing is a <blockquote class=SCodeFlow>
holding a <table class=RktBlk>, one row per line, with &nbsp; for spaces;
inline code is a run of <span class=Rkt...> siblings. Exercises are numbered
1..N across the book ("<b>Exercise</b>&nbsp;21."), and so are figures.
Formulas and many diagrams are PNG images rendered by Racket's pict library.
"""

from __future__ import annotations

import re
import time
from collections import Counter
from dataclasses import dataclass, field
from pathlib import Path
from urllib.parse import unquote, urljoin, urlsplit

import httpx
from bs4 import BeautifulSoup, Comment, NavigableString, Tag
from markdownify import ATX, MarkdownConverter

SITE_URL = "https://htdp.org/"
TOC_REL = "index.html"
USER_AGENT = "Mozilla/5.0 (compatible; personal-reference-converter/1.0)"
REQUEST_DELAY_SECONDS = 1.5
REQUEST_ATTEMPTS = 4

REPO_ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = REPO_ROOT / "libros" / "felleisen-et-al-htdp"
RAW_DIR = OUT_DIR / ".crudo"
IMG_DIR = OUT_DIR / "imagenes"
IMG_DIR_LINK = "imagenes"

RE_RELEASE_HREF = re.compile(r"^/?(\d{4}-\d{1,2}-\d{1,2})/+Book/")
RE_EXERCISE_NUMBER = re.compile(r"^[\s\xa0]*(\d+)\.")
RE_FIGURE_NUMBER = re.compile(r"Figure[\s\xa0]+(\d+):")
RE_SCRIBBLE_ESCAPE = re.compile(r"~([0-9a-f]{2})")
RE_ROMAN = re.compile(r"^([IVX]+)\s+(.*)$")
# A fence may follow block-quote markers and a list marker ("- ```racket").
RE_FENCE_LINE = re.compile(r"^[\s>]*(?:(?:[-*+]|\d+\.)\s+)?(```|~~~)")
RE_MD_ANCHOR = re.compile(r'<a id="([^"]+)"></a>')
RE_MD_LINK = re.compile(r"\]\(([^)\s]+)\)")
RE_MD_EXERCISE = re.compile(r"\*\*Exercise (\d+)\.\*\*")
RE_MD_FIGURE = re.compile(r"\*\*Figure (\d+):\*\*")

# Inline elements whose text is code when they are not inside a listing.
CODE_SPAN_CLASSES = {
    "RktSym", "RktPn", "RktVal", "RktCmt", "RktVar", "RktRes", "RktOut", "RktErr",
    "RktMeta", "RktIn", "RktInBG", "RktModLink", "RktKw", "stt",
}  # fmt: skip
# Scribble's own wrappers that only group or decorate their content.
FIGURE_CLASSES = {"Figure", "Herefigure", "Leftfigure", "Centerfigure", "FigureInside"}
UNWRAPPED_BLOCKS = {"SCentered", "SVInsetFlow", "SubFlow", "Rfilecontent"}
UNWRAPPED_SPANS = {"Smaller", "sroman", "nobreak", "techinside", "Legend", "emph"}
# Images that carry nothing but layout (none of the book's own images are).
DROPPED_IMAGES: set[str] = set()

SUBSCRIPTS = dict(zip("0123456789+-=()aehijklmnoprstuvx", "₀₁₂₃₄₅₆₇₈₉₊₋₌₍₎ₐₑₕᵢⱼₖₗₘₙₒₚᵣₛₜᵤᵥₓ"))
SUPERSCRIPTS = dict(zip("0123456789+-=()in", "⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻⁼⁽⁾ⁱⁿ"))
ALT_MAX_CHARS = 120


def slugify(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def clean_text(text: str) -> str:
    return " ".join(text.replace("\xa0", " ").split())


def classes(el: Tag) -> list[str]:
    value = el.get("class")
    return list(value) if isinstance(value, list) else []


def style(el: Tag) -> str:
    value = el.get("style")
    return value if isinstance(value, str) else ""


def to_script(text: str, table: dict[str, str]) -> str | None:
    """Return text in Unicode sub/superscript characters, or None if one is missing."""
    if text and all(char in table for char in text):
        return "".join(table[char] for char in text)
    return None


def shorten(text: str) -> str:
    text = clean_text(text)
    return text if len(text) <= ALT_MAX_CHARS else text[: ALT_MAX_CHARS - 1].rstrip() + "…"


class PoliteFetcher:
    """Sequential HTTP client with a cache on disk and a delay between requests."""

    def __init__(self) -> None:
        self._client = httpx.Client(
            headers={"User-Agent": USER_AGENT},
            follow_redirects=True,
            timeout=60.0,
        )
        self._last_request_monotonic_seconds = 0.0
        self.requests = 0
        self.failures: list[str] = []

    def _wait(self, delay_seconds: float) -> None:
        wait_seconds = delay_seconds - (time.monotonic() - self._last_request_monotonic_seconds)
        if wait_seconds > 0:
            time.sleep(wait_seconds)

    def get(self, url: str, cache_path: Path) -> bytes | None:
        if cache_path.exists():
            return cache_path.read_bytes()
        for attempt in range(1, REQUEST_ATTEMPTS + 1):
            self._wait(REQUEST_DELAY_SECONDS * attempt)
            print(f"fetch {url}" + (f" (attempt {attempt})" if attempt > 1 else ""))
            self.requests += 1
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


def find_release(cover_html: str) -> str:
    """Return the dated directory of the current release ("2026-5-28")."""
    soup = BeautifulSoup(cover_html, "html5lib")
    candidates = soup.find_all(["area", "a"], href=True)
    candidates.sort(key=lambda el: "current version" not in str(el.get("title", "")).lower())
    for el in candidates:
        match = RE_RELEASE_HREF.match(str(el["href"]))
        if match:
            return match.group(1)
    raise ValueError(f"{SITE_URL}: no link to the current release found")


# -- table of contents and licence ----------------------------------------------


@dataclass
class TocPage:
    rel_path: str  # "part_one.html"
    title: str  # "I Fixed-Size Data"
    md_name: str  # "03-part-i-fixed-size-data.md"
    sections: list[tuple[int, str, str]] = field(default_factory=list)  # (level, href, title)


def page_slug(title: str) -> str:
    roman = RE_ROMAN.match(title)
    return f"part-{roman.group(1).lower()}-{slugify(roman.group(2))}" if roman else slugify(title)


def read_toc(soup: BeautifulSoup) -> list[TocPage]:
    """Return the pages listed on the book's front page, in reading order."""
    main = soup.find("div", class_="main")
    if not isinstance(main, Tag):
        raise ValueError(f"{TOC_REL}: main column not found")
    pages: list[TocPage] = []
    for link in main.find_all("a", class_=["toptoclink", "toclink"]):
        indent = link.find_previous_sibling("span", class_="hspace")
        level = len(indent.get_text()) if isinstance(indent, Tag) else 0
        href = str(link["href"])
        title = clean_text(link.get_text())
        if "toptoclink" in classes(link):
            md_name = f"{len(pages) + 1:02d}-{page_slug(title)}.md"
            pages.append(TocPage(href.partition("#")[0], title, md_name))
        elif pages:
            pages[-1].sections.append((level, href, title))
    if not pages:
        raise ValueError(f"{TOC_REL}: table of contents not found")
    return pages


@dataclass
class FrontMatter:
    authors: str
    licence_html: str  # the copyright paragraph, with its links
    released: str


def read_front_matter(soup: BeautifulSoup) -> FrontMatter:
    paragraphs = [p for p in soup.find_all("p") if p.find("p") is None]
    texts = [clean_text(p.get_text()) for p in paragraphs]
    authors = next((t for t in texts if "Felleisen" in t), "")
    licence = next((p for p in paragraphs if "©" in p.get_text()), None)
    released = next((t for t in texts if t.startswith("Released on")), "")
    if not authors or licence is None or not released:
        raise ValueError(f"{TOC_REL}: authors, licence or release date not found")
    return FrontMatter(authors, str(licence), released)


def licence_markdown(licence_html: str) -> str:
    """The copyright paragraph as Markdown, with its words and links as displayed."""
    soup = BeautifulSoup(licence_html, "html5lib")
    paragraph = soup.find("p")
    parts: list[str] = []
    for node in paragraph.children if isinstance(paragraph, Tag) else []:
        if isinstance(node, Tag) and node.name == "a":
            parts.append(f"[{clean_text(node.get_text())}]({node['href']})")
        elif isinstance(node, NavigableString) and not isinstance(node, Comment):
            parts.append(str(node))
        elif isinstance(node, Tag):
            parts.append(node.get_text())
    text = " ".join("".join(parts).split())
    return re.sub(r"\[ \[", "[[", text)


# -- anchors and links -------------------------------------------------------------


def decode_name(name: str) -> str:
    """Scribble writes ":" as "~3a" and an upper-case letter as ".X" in tags."""
    return RE_SCRIBBLE_ESCAPE.sub(lambda m: chr(int(m.group(1), 16)), name)


def generic_anchor_id(name: str) -> str:
    """(part._sec~3aarith-num) -> sec-arith-num; (tech._worldstate) -> tech-worldstate."""
    decoded = decode_name(name).strip("()")
    kind, _, rest = decoded.partition("._")
    slug = slugify(rest or kind)
    return slug if kind == "part" else f"{slugify(kind)}-{slug}"


class LinkMap:
    """Where each page and anchor of the book lives locally."""

    def __init__(self, base_url: str, pages: list[TocPage]) -> None:
        self.base_url = base_url
        self.md_name_by_rel = {page.rel_path: page.md_name for page in pages}
        self.ids: dict[tuple[str, str], str] = {}  # (page, Scribble name) -> local id
        self.taken: dict[str, set[str]] = {}
        self.always_kept: set[tuple[str, str]] = set()
        self.used: set[tuple[str, str]] = set()
        self.missing: list[str] = []

    def register(self, rel_path: str, name: str, wanted_id: str, keep: bool = False) -> str:
        if (rel_path, name) in self.ids:
            return self.ids[(rel_path, name)]
        taken = self.taken.setdefault(rel_path, set())
        local_id, suffix = wanted_id or "anchor", 2
        while local_id in taken:
            local_id, suffix = f"{wanted_id}-{suffix}", suffix + 1
        taken.add(local_id)
        self.ids[(rel_path, name)] = local_id
        if keep:
            self.always_kept.add((rel_path, local_id))
        return local_id

    def split(self, href: str, from_rel: str) -> tuple[str, str] | None:
        """Return (page, Scribble name) for a link inside the book, else None."""
        absolute = urljoin(urljoin(self.base_url, from_rel), href)
        if not absolute.startswith(self.base_url):
            return None
        path, _, fragment = absolute[len(self.base_url) :].partition("#")
        return path or from_rel, unquote(fragment)

    def record_links(self, rel_path: str, root: Tag) -> None:
        for link in root.find_all("a", href=True):
            if not link.get_text().strip():
                continue
            target = self.split(str(link["href"]), rel_path)
            if target and target[1] and target in self.ids:
                self.used.add((target[0], self.ids[target]))

    def is_kept(self, rel_path: str, local_id: str) -> bool:
        key = (rel_path, local_id)
        return key in self.always_kept or key in self.used

    def resolve(self, href: str, from_rel: str) -> str:
        target = self.split(href, from_rel)
        if target is None:  # outside the book: the site's notes, the Racket documentation
            return urljoin(urljoin(self.base_url, from_rel), href)
        path, name = target
        if path == TOC_REL or path not in self.md_name_by_rel:
            local = "README.md" if path == TOC_REL else ""
            if not local:
                return urljoin(self.base_url, path) + (f"#{name}" if name else "")
            return local
        md_name = self.md_name_by_rel[path]
        if not name:
            return md_name
        local_id = self.ids.get((path, name))
        if local_id is None:
            self.missing.append(f"{from_rel}: link to {path}#{name} (no such anchor)")
            return md_name
        return f"#{local_id}" if path == from_rel else f"{md_name}#{local_id}"


# -- listings ------------------------------------------------------------------------


IMAGE_TOKEN = "\x00{}\x00"
RE_IMAGE_TOKEN = re.compile(r"\x00(\d+)\x00")
CODE_BLOCK_TAGS = {"p", "div", "blockquote", "table"}


def code_lines(node: Tag, images: list[Tag]) -> list[str]:
    """Lines of code as a browser shows them: a row of a table is a line, and
    the cells of a row sit side by side."""
    if node.name == "table":
        return table_lines(node, images)
    lines: list[str] = []
    current = ""
    for child in node.children:
        if isinstance(child, Comment):
            continue
        if isinstance(child, NavigableString):
            current += str(child).replace("\xa0", " ").replace("\n", " ")
        elif child.name == "br":
            lines.append(current)
            current = ""
        elif child.name == "img":
            current += IMAGE_TOKEN.format(len(images))
            images.append(child)
        elif child.name in CODE_BLOCK_TAGS:
            if current.strip() or lines:
                lines.append(current)
            current = ""
            lines.extend(code_lines(child, images))
        else:
            inner = code_lines(child, images) or [""]
            current += inner[0]
            if len(inner) > 1:
                lines.append(current)
                lines.extend(inner[1:-1])
                current = inner[-1]
    if current or not lines:
        lines.append(current)
    return lines


def own_rows(table: Tag) -> list[Tag]:
    return [row for row in table.find_all("tr") if row.find_parent("table") is table]


def table_lines(table: Tag, images: list[Tag]) -> list[str]:
    lines: list[str] = []
    for row in own_rows(table):
        cells = [code_lines(cell, images) for cell in row.find_all("td", recursive=False)]
        if not cells:
            continue
        height = max(len(cell) for cell in cells)
        for index in range(height):
            parts = []
            for column, cell in enumerate(cells):
                text = cell[index] if index < len(cell) else ""
                if column < len(cells) - 1:
                    width = max(len(RE_IMAGE_TOKEN.sub("[image]", line)) for line in cell)
                    text += " " * (width - len(RE_IMAGE_TOKEN.sub("[image]", text)))
                parts.append(text)
            lines.append("".join(parts).rstrip())
    return lines


def image_name(img: Tag) -> str:
    return Path(urlsplit(str(img.get("src") or "")).path).name


def image_alt_in_code(lines: list[str], line_index: int, token: str) -> str:
    """Say what an image inside a listing is: the value of an expression, or
    a literal image inside a form."""
    line = lines[line_index]
    rest = RE_IMAGE_TOKEN.sub(" … ", line.replace(token, "")).strip()
    if rest:
        return shorten("image in the code: " + RE_IMAGE_TOKEN.sub("…", line).replace(token, "…"))
    index = line_index - 1
    is_result = False
    if index >= 0 and lines[index].strip() in ("==", "=", "⇒"):
        is_result = True
        index -= 1
    expression: list[str] = []
    while index >= 0:
        text = lines[index].strip()
        if not text or text == "==" or RE_IMAGE_TOKEN.search(text):
            break
        expression.insert(0, text)
        if text.startswith(">"):
            is_result = True
            break
        index -= 1
    if not expression:
        return "image"
    joined = " ".join(expression).removeprefix(">").strip()
    if is_result:
        return shorten(f"result of {joined}")
    return shorten(f"image in the code, after: {joined}")


def make_listing(soup: BeautifulSoup, source: Tag, language: str) -> tuple[Tag, Tag | None]:
    """Return a <pre> with the listing's text, and a <p> with its images, if any."""
    images: list[Tag] = []
    lines = [line.rstrip() for line in code_lines(source, images)]
    while lines and not lines[0].strip():
        lines.pop(0)
    while lines and not lines[-1].strip():
        lines.pop()
    figure = None
    if images:
        figure = soup.new_tag("p", attrs={"class": "code-images"})
        for number, img in enumerate(images):
            token = IMAGE_TOKEN.format(number)
            line_index = next(i for i, line in enumerate(lines) if token in line)
            img["data-alt"] = image_alt_in_code(lines, line_index, token)
            figure.append(img.extract())
            figure.append(" ")
    text = "\n".join(lines)
    text = RE_IMAGE_TOKEN.sub(lambda m: f"[image: {image_name(images[int(m.group(1))])}]", text)
    pre = soup.new_tag("pre", attrs={"data-lang": language})
    pre.string = text
    return pre, figure


def replace_with_listing(soup: BeautifulSoup, element: Tag, language: str) -> None:
    anchors = [soup.new_tag("a", attrs={"name": a["name"]}) for a in element.find_all("a", attrs={"name": True})]
    pre, figure = make_listing(soup, element, language)
    for anchor in anchors:
        element.insert_before(anchor)
    element.replace_with(pre)
    if figure is not None:
        pre.insert_after(figure)


# -- HTML clean-up before conversion -------------------------------------------------


def drop_navigation(main: Tag) -> None:
    for el in main.find_all(["div", "span"], class_=["versionbox", "navsettop", "navsetbottom", "button-group"]):
        el.decompose()
    for link in main.find_all("a", class_="toclink"):
        table = link.find_parent("table")
        if table is not None and table.parent is not None:
            table.decompose()
    for el in main.find_all("wbr"):
        el.decompose()
    for link in main.find_all("a", class_="ex-end"):
        link.decompose()


def label_exercises(soup: BeautifulSoup, main: Tag, rel_path: str, links: LinkMap) -> list[int]:
    """Make "<b>Exercise</b>&nbsp;21. text" start with an anchor and **Exercise 21.**"""
    numbers: list[int] = []
    for label in list(main.find_all("span", string="Exercise")):
        if "bold" not in style(label):
            continue
        after = label.next_sibling
        match = RE_EXERCISE_NUMBER.match(str(after)) if isinstance(after, NavigableString) else None
        if match is None or not isinstance(after, NavigableString):
            continue
        number = int(match.group(1))
        local_id = f"exercise-{number}"
        names = []
        previous = label.previous_sibling
        while isinstance(previous, Tag) and previous.name == "a" and previous.get("name"):
            names.append(str(previous["name"]))
            previous = previous.previous_sibling
        for name in names:
            links.register(rel_path, name, local_id, keep=True)
        if not names:
            links.register(rel_path, f"#{local_id}", local_id, keep=True)
            label.insert_before(soup.new_tag("a", attrs={"name": f"#{local_id}"}))
        strong = soup.new_tag("strong")
        strong.string = f"Exercise {number}."
        label.replace_with(strong)
        after.replace_with(" " + str(after)[match.end() :].lstrip())
        numbers.append(number)
    return numbers


def label_sample_problems(soup: BeautifulSoup, main: Tag, rel_path: str, links: LinkMap, first: int) -> int:
    count = 0
    for label in list(main.find_all("span", string="Sample Problem")):
        if "bold" not in style(label):
            continue
        local_id = f"sample-problem-{first + count}"
        links.register(rel_path, f"#{local_id}", local_id, keep=True)
        label.insert_before(soup.new_tag("a", attrs={"name": f"#{local_id}"}))
        strong = soup.new_tag("strong")
        strong.string = "Sample Problem"
        label.replace_with(strong)
        count += 1
    return count


def convert_figures(soup: BeautifulSoup, main: Tag, rel_path: str, links: LinkMap) -> list[int]:
    """Lay out a figure as its anchor, its content and a **Figure N:** legend."""
    numbers: list[int] = []
    for outer in list(main.find_all("blockquote", class_=["Figure", "Herefigure", "Leftfigure"])):
        if outer.find_parent("blockquote", class_=list(FIGURE_CLASSES)) is not None:
            continue
        target = outer.find("span", class_="FigureTarget")
        if not isinstance(target, Tag):
            continue
        match = RE_FIGURE_NUMBER.search(target.get_text())
        if match is None:
            continue
        number = int(match.group(1))
        local_id = f"figure-{number}"
        for anchor in target.find_all("a", attrs={"name": True}):
            links.register(rel_path, str(anchor["name"]), local_id, keep=True)
            outer.insert(0, anchor.extract())
        legend = target.find_parent("span", class_="Legend")
        caption = clean_text(legend.get_text()) if isinstance(legend, Tag) else ""
        caption = RE_FIGURE_NUMBER.sub("", caption).strip()
        for img in outer.find_all("img"):
            if not img.get("data-alt"):
                img["data-alt"] = shorten(f"Figure {number}: {caption}")
        label = soup.new_tag("strong")
        label.string = f"Figure {number}:"
        target.replace_with(label, " ")
        for inner in [outer, *outer.find_all("blockquote", class_=list(FIGURE_CLASSES))]:
            inner.name = "div"
        numbers.append(number)
    return numbers


def convert_listings(soup: BeautifulSoup, main: Tag) -> int:
    count = 0
    for flow in list(main.find_all("blockquote", class_="SCodeFlow")):
        if flow.parent is None or flow.find_parent("pre") is not None:
            continue
        replace_with_listing(soup, flow, "racket")
        count += 1
    for box in list(main.find_all("blockquote", class_="Rfilebox")):
        title = box.find("p", class_="Rfiletitle")
        if isinstance(title, Tag):
            name = soup.new_tag("em")
            name.string = clean_text(title.get_text())
            title.clear()
            title.append(name)
        box.name = "div"
    for verbatim in list(main.find_all("table", class_="SVerbatim")):
        replace_with_listing(soup, verbatim, "")
        count += 1
    return count


def is_inline_cell(cell: Tag) -> bool:
    if cell.find(["pre", "ul", "ol", "blockquote", "h2", "h3"]) is not None:
        return False
    if any(len(own_rows(table)) > 1 for table in cell.find_all("table")):
        return False
    paragraphs = [p for p in cell.find_all(["p", "div"]) if p.get_text().strip() or p.find("img")]
    return len(paragraphs) <= 1


def convert_layout_tables(soup: BeautifulSoup, main: Tag) -> int:
    """A table of inline cells stays a table; any other is laid out cell after cell,
    since a Markdown table cannot hold listings."""
    linearized = 0
    for table in list(main.find_all("table")):
        if table.parent is None or "RktBlk" in classes(table) or table.find_parent("pre") is not None:
            continue
        if any(outer.get("data-md-table") for outer in table.find_parents("table")):
            continue
        cells = [cell for row in own_rows(table) for cell in row.find_all("td", recursive=False)]
        if all(is_inline_cell(cell) for cell in cells):
            table["data-md-table"] = "1"
            for inner in table.find_all("table"):
                inner_text = " ".join(clean_text(td.get_text()) for td in inner.find_all("td"))
                code = soup.new_tag("code") if "RktBlk" in classes(inner) else soup.new_tag("span")
                code.string = inner_text
                inner.replace_with(code)
            continue
        box = soup.new_tag("div")
        for row in own_rows(table):
            for cell in row.find_all("td", recursive=False):
                if not cell.get_text().strip() and cell.find("img") is None:
                    continue
                cell.name = "div"
                box.append(cell.extract())
        table.replace_with(box)
        linearized += 1
    return linearized


def convert_loose_code_tables(soup: BeautifulSoup, main: Tag) -> int:
    """A code table outside a listing (in a figure, a layout cell) is a listing too."""
    count = 0
    for table in list(main.find_all("table", class_="RktBlk")):
        if table.parent is None or table.find_parent("pre") is not None:
            continue
        if table.find_parent("table") is not None:
            continue
        replace_with_listing(soup, table, "racket")
        count += 1
    return count


def is_code_span(node: object) -> bool:
    if not isinstance(node, Tag) or node.name != "span":
        return False
    if node.find("img") is not None:
        return False
    return bool(set(classes(node)) & CODE_SPAN_CLASSES) or (
        "hspace" in classes(node)
    )


def convert_inline_code(soup: BeautifulSoup, main: Tag) -> None:
    """Merge each run of sibling Rkt spans into one <code>."""
    parents = {id(span.parent): span.parent for span in main.find_all("span") if is_code_span(span)}
    for parent in parents.values():
        if parent is None or parent.name == "pre" or is_code_span(parent):
            continue
        if parent.find_parent("pre") is not None:
            continue
        runs: list[list[Tag]] = []
        current: list[Tag] = []
        for child in list(parent.children):
            if is_code_span(child):
                current.append(child)  # type: ignore[arg-type]
            else:
                if current:
                    runs.append(current)
                current = []
        if current:
            runs.append(current)
        for run in runs:
            # A run of spacing spans alone (indentation, the gap after a part number) is space.
            if all("hspace" in classes(span) for span in run) or not "".join(
                span.get_text() for span in run
            ).strip():
                run[0].replace_with(" ")
                for span in run[1:]:
                    span.decompose()
                continue
            text = "".join(span.get_text() for span in run).replace("\xa0", " ").replace("\n", " ")
            code = soup.new_tag("code")
            code.string = text.strip()
            # A space at the edge of the run separates it from what follows, such as
            # an italic meta-variable: "(tock cw₀)" keeps its space as plain text.
            before = " " if text[:1] == " " else ""
            after = " " if text[-1:] == " " else ""
            run[0].replace_with(*[node for node in (before, code, after) if node])
            for span in run[1:]:
                span.decompose()


def convert_styles(soup: BeautifulSoup, main: Tag) -> None:
    for span in list(main.find_all("span")):
        css = style(span)
        text = span.get_text()
        if "font-style: italic" in css or "emph" in classes(span):
            if re.search(r"\w", text):
                span.name = "em"
                del span["style"]
            elif text:
                span.unwrap()  # "<i>,</i>" in typeset mathematics: no emphasis
            else:
                span.decompose()
        elif "font-weight: bold" in css:
            if text.strip():
                span.name = "strong"
                del span["style"]
            else:
                span.unwrap()
        elif "vertical-align: sub" in css:
            span.name = "sub"
        elif "vertical-align: super" in css:
            span.name = "sup"
        elif "hspace" in classes(span):
            span.replace_with(" ")
        elif set(classes(span)) & UNWRAPPED_SPANS or not classes(span):
            span.unwrap()
    # "<em>a</em><em>b</em>" would be written "*a**b*".
    for tag in ("em", "strong"):
        for el in list(main.find_all(tag)):
            following = el.next_sibling
            while isinstance(following, Tag) and following.name == tag:
                for child in list(following.children):
                    el.append(child.extract())
                following.decompose()
                following = el.next_sibling


def convert_margin_notes(soup: BeautifulSoup, main: Tag) -> int:
    """Margin notes become block quotes: those inside a paragraph go after it."""
    count = 0
    for note in list(main.find_all("span", class_="refelem")):
        content = note.find("span", class_="refcontent")
        quote = soup.new_tag("blockquote")
        paragraph = soup.new_tag("p")
        quote.append(paragraph)
        for child in list((content or note).children):
            paragraph.append(child.extract())
        block = note.find_parent(["p", "div", "li", "td"])
        note.decompose()
        if block is None:
            continue
        block.insert_after(quote)
        count += 1
    for note in list(main.find_all("blockquote", class_="refpara")):
        content = note.find("blockquote", class_="refcontent")
        quote = soup.new_tag("blockquote")
        for child in list((content or note).children):
            quote.append(child.extract())
        note.replace_with(quote)
        count += 1
    return count


def unwrap_layout_blocks(main: Tag) -> None:
    for el in list(main.find_all(["blockquote", "div"])):
        names = set(classes(el))
        if names & UNWRAPPED_BLOCKS or "SIntrapara" in names:
            el.name = "div"
            el.attrs = {}
        elif el.name == "blockquote" and not names:
            # A plain nested flow that only holds a display is indentation, not a quotation.
            if el.find("p", recursive=False) is None:
                el.name = "div"


def alt_for_prose_image(img: Tag) -> str:
    name = image_name(img)
    original = str(img.get("alt") or "")
    if original and original != "image":
        return original
    if not name.startswith("pict"):
        return re.sub(r"[-_]+", " ", Path(name).stem)
    displayed = img.find_parent("blockquote", class_="SCentered") is not None
    return "displayed formula or diagram" if displayed else "inline formula or picture"


def prepare_images(main: Tag) -> None:
    for img in list(main.find_all("img")):
        if image_name(img) in DROPPED_IMAGES:
            img.decompose()
        elif not img.get("data-alt"):
            img["data-alt"] = alt_for_prose_image(img)


def register_anchors(main: Tag, rel_path: str, links: LinkMap) -> None:
    for anchor in main.find_all("a", attrs={"name": True}):
        name = str(anchor["name"])
        is_heading = anchor.find_parent(["h2", "h3"]) is not None
        links.register(rel_path, name, generic_anchor_id(name), keep=is_heading)


@dataclass
class Prepared:
    main: Tag
    listings: int
    exercises: list[int]
    figures: list[int]
    sample_problems: int
    linearized_tables: int
    margin_notes: int


def prepare_page(
    soup: BeautifulSoup, rel_path: str, links: LinkMap, first_sample_problem: int
) -> Prepared:
    main = soup.find("div", class_="main")
    if not isinstance(main, Tag):
        raise ValueError(f"{rel_path}: main column not found")
    drop_navigation(main)
    for heading in main.find_all(["h2", "h3"]):
        for anchor in heading.find_all("a", attrs={"name": True})[::-1]:
            heading.insert(0, anchor.extract())
    exercises = label_exercises(soup, main, rel_path, links)
    samples = label_sample_problems(soup, main, rel_path, links, first_sample_problem)
    listings = convert_listings(soup, main)
    figures = convert_figures(soup, main, rel_path, links)
    linearized = convert_layout_tables(soup, main)
    listings += convert_loose_code_tables(soup, main)
    convert_inline_code(soup, main)
    notes = convert_margin_notes(soup, main)
    convert_styles(soup, main)
    unwrap_layout_blocks(main)
    prepare_images(main)
    register_anchors(main, rel_path, links)
    return Prepared(main, listings, exercises, figures, samples, linearized, notes)


# -- Markdown ------------------------------------------------------------------------


class BookConverter(MarkdownConverter):
    """markdownify converter with the book's own conventions."""

    def __init__(
        self,
        rel_path: str,
        links: LinkMap,
        fetcher: PoliteFetcher,
        **options: object,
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
        self.headings = 0
        self.has_chapters = True

    def escape(self, text: str, parent_tags: set[str]) -> str:
        text = super().escape(text, parent_tags)
        # "<machine>" in the text would be read as an HTML tag.
        return re.sub(r"<(?=[A-Za-z/!?])", r"\\<", text)

    def convert_a(self, el: Tag, text: str, parent_tags: set[str]) -> str:
        anchor = ""
        name = el.get("name")
        if isinstance(name, str):
            local_id = self.links.ids.get((self.rel_path, name))
            if local_id and self.links.is_kept(self.rel_path, local_id):
                anchor = f'<a id="{local_id}"></a>'
        href = el.get("href")
        if isinstance(href, str) and text.strip():
            return f"{anchor}[{text}]({self.links.resolve(href, self.rel_path)})"
        return anchor + text

    def convert_img(self, el: Tag, text: str, parent_tags: set[str]) -> str:
        name = image_name(el)
        src = urljoin(self.links.base_url + self.rel_path, str(el.get("src") or ""))
        self.fetcher.get(src, IMG_DIR / name)
        self.images.append(name)
        alt = str(el.get("data-alt") or "image").replace("[", "\\[").replace("]", "\\]")
        return f"![{alt}]({IMG_DIR_LINK}/{name})"

    def convert_pre(self, el: Tag, text: str, parent_tags: set[str]) -> str:
        code = el.get_text()
        fence = "~~~" if "```" in code else "```"
        language = str(el.get("data-lang") or "")
        return f"\n\n{fence}{language}\n{code}\n{fence}\n\n"

    def convert_code(self, el: Tag, text: str, parent_tags: set[str]) -> str:
        code = el.get_text()
        if not code:
            return ""
        longest = max((len(run) for run in re.findall(r"`+", code)), default=0)
        delimiter = "`" * (longest + 1)
        pad = " " if code.startswith("`") or code.endswith("`") else ""
        return f"{delimiter}{pad}{code}{pad}{delimiter}"

    def convert_hN(self, n: int, el: Tag, text: str, parent_tags: set[str]) -> str:
        # The page title and the chapters of a part are <h2>, sections <h3>; on a
        # page without chapters (preface, prologue, epilogue) the sections are ##.
        self.headings += 1
        level = 1 if self.headings == 1 else n - (0 if self.has_chapters else 1)
        return super().convert_hN(level, el, " ".join(text.split()), parent_tags)

    def convert_sub(self, el: Tag, text: str, parent_tags: set[str]) -> str:
        unicode = to_script(clean_text(el.get_text()).replace(" ", ""), SUBSCRIPTS)
        return unicode or f"<sub>{text}</sub>"

    def convert_sup(self, el: Tag, text: str, parent_tags: set[str]) -> str:
        unicode = to_script(clean_text(el.get_text()).replace(" ", ""), SUPERSCRIPTS)
        return unicode or f"<sup>{text}</sup>"

    def convert_span(self, el: Tag, text: str, parent_tags: set[str]) -> str:
        return text

    # -- tables ------------------------------------------------------------

    def cell_inline(self, cell: Tag) -> str:
        text = self.process_tag(cell, parent_tags={"_inline", "td"})
        return " ".join(text.replace("\xa0", " ").split()).replace("|", "\\|")

    def convert_table(self, el: Tag, text: str, parent_tags: set[str]) -> str:
        rows = [row.find_all(["td", "th"], recursive=False) for row in own_rows(el)]
        matrix = [[self.cell_inline(cell) for cell in cells] for cells in rows]
        matrix = [cells for cells in matrix if any(cells)]
        if not matrix:
            return text
        width = max(len(cells) for cells in matrix)
        matrix = [cells + [""] * (width - len(cells)) for cells in matrix]
        keep = [col for col in range(width) if any(cells[col] for cells in matrix)]
        matrix = [[cells[col] for col in keep] for cells in matrix]
        if len(keep) == 1:
            return "\n\n" + "\n\n".join(cells[0] for cells in matrix) + "\n\n"
        lines = ["| " + " | ".join(matrix[0]) + " |", "|" + "---|" * len(keep)]
        lines += ["| " + " | ".join(cells) + " |" for cells in matrix[1:]]
        return "\n\n" + "\n".join(lines) + "\n\n"

    def convert_td(self, el: Tag, text: str, parent_tags: set[str]) -> str:
        return text

    convert_th = convert_td
    convert_tr = convert_td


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
            out_lines.append(line.rstrip())
            continue
        if not in_code:
            line = line.replace("\xa0", " ")
            hard_break = line.endswith("  ") and line.strip()
            line = line.rstrip() + ("  " if hard_break else "")
            if not line.strip(" >"):
                line = line.strip()
            if not line and out_lines and not out_lines[-1]:
                continue  # one blank line between blocks is enough
            if line == ">" and out_lines and out_lines[-1] in (">", ""):
                continue
        out_lines.append(line)
    for index, line in enumerate(out_lines):
        if line.endswith("  ") and (index + 1 == len(out_lines) or not out_lines[index + 1].strip()):
            out_lines[index] = line.rstrip()
    return "\n".join(out_lines).strip() + "\n"


@dataclass
class PageResult:
    page: TocPage
    markdown: str
    prepared: Prepared
    images: list[str]


def convert_page(
    page: TocPage, prepared: Prepared, links: LinkMap, fetcher: PoliteFetcher
) -> PageResult:
    converter = BookConverter(page.rel_path, links, fetcher)
    converter.has_chapters = len(prepared.main.find_all("h2")) > 1
    markdown = tidy_markdown(converter.convert_soup(prepared.main))  # type: ignore[arg-type]
    title, _, rest = markdown.partition("\n")
    source = urljoin(links.base_url, page.rel_path)
    markdown = f"{title}\n\nSource: <{source}>\n{rest}"
    return PageResult(page, markdown, prepared, converter.images)


# -- checks --------------------------------------------------------------------------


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
    count, in_code, fence = 0, False, ""
    for line in markdown.split("\n"):
        match = RE_FENCE_LINE.match(line)
        if match and (not in_code or match.group(1) == fence):
            if not in_code:
                count += 1
            in_code, fence = not in_code, match.group(1)
    return count


def number_gaps(numbers: list[int]) -> list[str]:
    seen = sorted(set(numbers))
    gaps = []
    for before, after in zip(seen, seen[1:]):
        if after != before + 1:
            gaps.append(f"{before + 1}" if after == before + 2 else f"{before + 1}–{after - 1}")
    return gaps


def number_ranges(numbers: list[int], dash: str = "–") -> str:
    return f"{min(numbers)}{dash}{max(numbers)}" if numbers else "none"


# -- README --------------------------------------------------------------------------


def write_readme(
    base_url: str,
    release: str,
    pages: list[TocPage],
    front: FrontMatter,
    links: LinkMap,
    results: list[PageResult],
    failures: list[str],
    problems: list[str],
) -> None:
    contents = []
    by_rel = {r.page.rel_path: r for r in results}
    for number, page in enumerate(pages, start=1):
        result = by_rel.get(page.rel_path)
        exercises = result.prepared.exercises if result else []
        extra = f" — exercises {number_ranges(exercises)}" if exercises else ""
        contents.append(f"{number}. [{page.title}]({page.md_name}){extra}")
        # Nesting follows the indentation of each entry on the site.
        open_levels: list[int] = []
        for level, href, title in page.sections:
            while open_levels and open_levels[-1] >= level:
                open_levels.pop()
            indent = "    " * (len(open_levels) + 1)
            open_levels.append(level)
            contents.append(f"{indent}- [{title}]({links.resolve(href, TOC_REL)})")
    exercises_all = [n for r in results for n in r.prepared.exercises]
    figures_all = [n for r in results for n in r.prepared.figures]
    listings = sum(r.prepared.listings for r in results)
    samples = sum(r.prepared.sample_problems for r in results)
    notes = sum(r.prepared.margin_notes for r in results)
    linearized = sum(r.prepared.linearized_tables for r in results)
    image_names = {name for r in results for name in r.images}
    picts = len([name for name in image_names if name.startswith("pict")])
    gaps = number_gaps(exercises_all)
    gaps_text = f"gaps: {', '.join(gaps)}" if gaps else "no gaps"
    issues = [f"- Download failed: {url}" for url in failures] + [f"- {p}" for p in problems]
    issues_text = "\n\nProblems found on the last run:\n\n" + "\n".join(issues) if issues else ""
    readme = f"""\
# How to Design Programs, Second Edition

- **Authors:** {front.authors}
- **Publisher:** The MIT Press
- **Release:** {release} ({front.released})
- **Source:** <{base_url}> (the current release, linked from the cover page
  at <{SITE_URL}>)

The copyright and licence statement on the book's front page reads:

> {licence_markdown(front.licence_html)}

The licence allows no derivative works to be shared. This Markdown conversion
is therefore for personal reference only: it lives under the git-ignored
`libros/` directory and must not be published or redistributed.

## Contents

{chr(10).join(contents)}

## Conventions

- One file per page of the site: the preface, the prologue, each part (a
  part is a single long page on the site, with its chapters as `##` and their
  sections as `###` headings), each intermezzo and the epilogue. Each file
  starts with the page title and its source URL; the navigation, the
  table of contents of the page and the "link to here" buttons are dropped.
- Exercises ({len(exercises_all)} in all, numbered {number_ranges(exercises_all)}, {gaps_text})
  are paragraphs that start with **Exercise N.** and carry the anchor
  `exercise-N`, so `grep -n "Exercise 211\\." *.md` or a link to
  `NN-file.md#exercise-211` finds one. The course's inventory ids
  `HtDP2e-ej-N` are these numbers.
- Figures ({len(figures_all)}, numbered {number_ranges(figures_all)}) carry the anchor `figure-N`
  at their start and end with a **Figure N:** legend. The {samples} sample problems
  start with **Sample Problem** and carry the anchors `sample-problem-1` to
  `sample-problem-{samples}`, numbered in reading order (the book does not number them).
- Every other anchor that a link points to is kept as `<a id="..."></a>`:
  section headings get the Scribble tag without its decoration
  (`(part._sec~3aarith-num)` becomes `sec-arith-num`), defined terms
  `tech-...`. Links between pages point to the local `.md` files.
- Listings ({listings} in all) are fenced `racket` blocks with the site's layout
  (rows of the code tables are lines, `&nbsp;` is a space); interactions keep
  their `> ` prompt. Plain-text displays (an XML file, a number) are
  unlabelled fences. Inline code is in backticks.
- Images ({len(image_names)}, of which {picts} are `pict_N.png` renderings) are in
  `imagenes/`. An image that appears inside a listing (an image literal or
  the value of an interaction) is written `[image: pict_N.png]` in the code
  and shown right after the block, with an alt text that names the
  expression it is the value of. Images in a figure take the figure's legend
  as alt text.
- Margin notes ({notes}) are block quotes, placed after the paragraph they
  sit beside on the site.

## How to regenerate

From the repository root (`curso-de-scheme/`):

```sh
uv run --group libros tools/html2md_htdp.py
```

Raw HTML is cached in `.crudo/` (the cover page `htdp.org.html`, then one
directory per release) and images in `imagenes/`; delete them to download
again (sequential requests, at least {REQUEST_DELAY_SECONDS} s apart, generic
User-Agent, retried when the server drops the connection). A new release of
the book is picked up only after `.crudo/htdp.org.html` is deleted.

## Known defects

- Mathematics is not text: the book renders formulas (and many diagrams:
  intervals, box diagrams, scope arrows, graphs) as PNG images, which stay
  images. Their alt text says only "inline formula or picture" or
  "displayed formula or diagram"; read the image or the site.
- Italics inside code are lost: a Markdown code span or block cannot show the
  book's italic meta-variables.
- Tables whose cells hold listings or several paragraphs ({linearized}, mostly
  side-by-side code in figures) cannot be Markdown tables: their cells are
  written one after another, row by row, so a two-column comparison reads
  as the left part, then the right part. Code tables nested in a listing are
  laid out side by side with spaces, as on the site.
- Tables of inline cells become Markdown tables whose first row is the
  header, even where the book has no header row.
- Links into the Racket documentation (every primitive in the code is one on
  the site) are dropped inside code, which cannot hold links; in the text
  they are kept. The site's notes pages (`../notes/`) are not part of the
  book and stay links to the site.{issues_text}
"""
    (OUT_DIR / "README.md").write_text(readme, encoding="utf-8", newline="\n")


def main() -> None:
    start_monotonic_seconds = time.monotonic()
    fetcher = PoliteFetcher()
    cover = fetcher.get(SITE_URL, RAW_DIR / "htdp.org.html")
    if cover is None:
        raise SystemExit("could not download the cover page")
    release = find_release(cover.decode("utf-8", errors="replace"))
    base_url = urljoin(SITE_URL, f"{release}/Book/")
    release_dir = RAW_DIR / release
    print(f"release {release}: {base_url}")

    toc_raw = fetcher.get(urljoin(base_url, TOC_REL), release_dir / TOC_REL)
    if toc_raw is None:
        raise SystemExit("could not download the table of contents")
    toc_soup = BeautifulSoup(toc_raw.decode("utf-8"), "html5lib")
    pages = read_toc(toc_soup)
    front = read_front_matter(toc_soup)
    links = LinkMap(base_url, pages)
    toc_main = toc_soup.find("div", class_="main")
    if isinstance(toc_main, Tag):
        for anchor in toc_main.find_all("a", attrs={"name": True}):
            links.register(TOC_REL, str(anchor["name"]), generic_anchor_id(str(anchor["name"])))

    prepared: dict[str, Prepared] = {}
    samples = 0
    for page in pages:
        raw = fetcher.get(urljoin(base_url, page.rel_path), release_dir / page.rel_path)
        if raw is None:
            continue
        soup = BeautifulSoup(raw.decode("utf-8"), "html5lib")
        prepared[page.rel_path] = prepare_page(soup, page.rel_path, links, samples + 1)
        samples += prepared[page.rel_path].sample_problems
    for rel_path, page_prepared in prepared.items():
        links.record_links(rel_path, page_prepared.main)

    results: list[PageResult] = []
    for page in pages:
        if page.rel_path not in prepared:
            continue
        result = convert_page(page, prepared[page.rel_path], links, fetcher)
        (OUT_DIR / page.md_name).write_text(result.markdown, encoding="utf-8", newline="\n")
        results.append(result)

    problems: list[str] = list(dict.fromkeys(links.missing))
    names = [r.page.md_name for r in results]
    for result in results:
        fences = count_fences(result.markdown)
        exercises = [int(n) for n in RE_MD_EXERCISE.findall(result.markdown)]
        figures = [int(n) for n in RE_MD_FIGURE.findall(result.markdown)]
        if fences != result.prepared.listings:
            problems.append(
                f"{result.page.md_name}: {fences} code blocks for {result.prepared.listings} listings"
            )
        if sorted(exercises) != sorted(result.prepared.exercises):
            problems.append(
                f"{result.page.md_name}: {len(exercises)} exercises written"
                f" of {len(result.prepared.exercises)}"
            )
        if sorted(figures) != sorted(result.prepared.figures):
            problems.append(
                f"{result.page.md_name}: {len(figures)} figures written"
                f" of {len(result.prepared.figures)}"
            )
        print(
            f"wrote {result.page.md_name}: {fences} code blocks, {len(exercises)} exercises,"
            f" {len(figures)} figures, {len(set(result.images))} images"
        )

    write_readme(base_url, release, pages, front, links, results, fetcher.failures, problems)
    print("wrote README.md")
    problems += check_links(OUT_DIR, ["README.md", *names])
    exercises_all = [n for r in results for n in r.prepared.exercises]
    duplicates = [n for n, c in Counter(exercises_all).items() if c > 1]
    print(
        f"total: {len(results)} pages, {sum(r.prepared.listings for r in results)} listings,"
        f" {len(exercises_all)} exercises ({number_ranges(exercises_all, '-')};"
        f" gaps: {', '.join(number_gaps(exercises_all)) or 'none'};"
        f" repeated: {', '.join(map(str, duplicates)) or 'none'}),"
        f" {sum(len(r.prepared.figures) for r in results)} figures,"
        f" {samples} sample problems, {len({n for r in results for n in r.images})} images,"
        f" {fetcher.requests} requests, {time.monotonic() - start_monotonic_seconds:.1f} s"
    )
    for problem in problems:
        print(f"PROBLEM: {problem}")
    if fetcher.failures:
        print("FAILED downloads:\n  " + "\n  ".join(fetcher.failures))


if __name__ == "__main__":
    main()
