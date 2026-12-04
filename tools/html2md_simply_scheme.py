"""Convert the online edition of *Simply Scheme* (Harvey & Wright, 2nd ed.) to Markdown.

The book is still in copyright; its site says it is posted "for your personal
use, not for resale or redistribution". The output therefore stays local
(libros/ is git-ignored) and is never published.

Usage (from the repository root):

    uv run --group libros tools/html2md_simply_scheme.py

Raw HTML is cached in libros/harvey-wright-simply-scheme/.crudo/ and images in
libros/harvey-wright-simply-scheme/imagenes/, so re-runs do not hit the
network; delete those directories to fetch again. Requests are sequential,
with a delay between them and a generic User-Agent.

Output, in libros/harvey-wright-simply-scheme/:

- NN-<slug>.md   one file per page of the table of contents, in reading order;
- README.md      title, authors, source, copyright note and the chapter list;
- simply.scm     the book's support library, verbatim from Appendix C.
"""

from __future__ import annotations

import re
import time
from collections import Counter
from dataclasses import dataclass, field
from pathlib import Path
from urllib.parse import urljoin

import httpx
from bs4 import BeautifulSoup, Tag
from markdownify import ATX, MarkdownConverter

BASE_URL = "https://people.eecs.berkeley.edu/~bh/"
TOC_REL = "ss-toc2.html"
USER_AGENT = "Mozilla/5.0 (compatible; personal-reference-converter/1.0)"
REQUEST_DELAY_SECONDS = 1.5

REPO_ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = REPO_ROOT / "libros" / "harvey-wright-simply-scheme"
RAW_DIR = OUT_DIR / ".crudo"
IMG_DIR = OUT_DIR / "imagenes"
IMG_DIR_LINK = "imagenes"

SIMPLY_SCM_PAGE = "ssch27/appendix-simply.html"
GPL_PAGE = "ssch27/appendix-gpl.html"
RUNNING_PAGE = "ssch27/appendix-running.html"

# (relative path, slug) in reading order, as listed on ss-toc2.html.
PAGES: list[tuple[str, str]] = [
    ("ssch0/foreword.html", "foreword"),
    ("ssch0/preface.html", "preface"),
    ("ssch0/instructor.html", "to-the-instructor"),
    ("ssch0/ack.html", "acknowledgments"),
    ("ssch1/part1.html", "part-1-introduction-functions"),
    ("ssch1/showing.html", "ch01-showing-off-scheme"),
    ("ssch2/functions.html", "ch02-functions"),
    ("ssch3/part2.html", "part-2-composition-of-functions"),
    ("ssch3/people.html", "ch03-expressions"),
    ("ssch4/defining.html", "ch04-defining-your-own-procedures"),
    ("ssch5/words.html", "ch05-words-and-sentences"),
    ("ssch6/true.html", "ch06-true-and-false"),
    ("ssch7/variables.html", "ch07-variables"),
    ("ssch8/part3.html", "part-3-functions-as-data"),
    ("ssch8/higher.html", "ch08-higher-order-functions"),
    ("ssch9/lambda.html", "ch09-lambda"),
    ("ssch9/bridge.html", "project-scoring-bridge-hands"),
    ("ssch10/ttt.html", "ch10-example-tic-tac-toe"),
    ("ssch11/part4.html", "part-4-recursion"),
    ("ssch11/recursion.html", "ch11-introduction-to-recursion"),
    ("ssch12/leap.html", "ch12-the-leap-of-faith"),
    ("ssch13/convince-recur.html", "ch13-how-recursion-works"),
    ("ssch14/recur-patterns.html", "ch14-common-patterns-in-recursive-procedures"),
    ("ssch14/number-name.html", "project-spelling-names-of-huge-numbers"),
    ("ssch15/adv-recur.html", "ch15-advanced-recursion"),
    ("ssch15/poker.html", "project-scoring-poker-hands"),
    ("ssch16/match.html", "ch16-example-pattern-matcher"),
    ("ssch17/part5.html", "part-5-abstraction"),
    ("ssch17/lists.html", "ch17-lists"),
    ("ssch18/trees.html", "ch18-trees"),
    ("ssch19/implement-hof.html", "ch19-implementing-higher-order-functions"),
    ("ssch20/part6.html", "part-6-sequential-programming"),
    ("ssch20/io.html", "ch20-input-and-output"),
    ("ssch21/functions-implement.html", "ch21-example-the-functions-program"),
    ("ssch22/files.html", "ch22-files"),
    ("ssch23/vectors.html", "ch23-vectors"),
    ("ssch24/spread.html", "ch24-example-a-spreadsheet-program"),
    ("ssch25/spread-implement.html", "ch25-implementing-the-spreadsheet-program"),
    ("ssch25/database.html", "project-a-database-program"),
    ("ssch26/part7.html", "part-7-conclusion-computer-science"),
    ("ssch26/preview.html", "ch26-whats-next"),
    ("ssch27/appendix-running.html", "appendix-a-running-scheme"),
    ("ssch27/appendix-cl.html", "appendix-b-common-lisp"),
    ("ssch27/appendix-simply.html", "appendix-c-scheme-initialization-file"),
    ("ssch27/appendix-gpl.html", "appendix-d-gnu-general-public-license"),
    ("ssch27/credits.html", "credits"),
    ("ssch27/appendix-funlist.html", "alphabetical-table-of-scheme-primitives"),
    ("ssch27/glossary.html", "glossary"),
    ("ssch27/appuindex.html", "index-of-defined-procedures"),
    ("ssch27/appindex.html", "general-index"),
    ("ssch27/category.html", "table-of-scheme-primitives-by-category"),
]

MD_NAME_BY_REL: dict[str, str] = {
    rel: f"{number:02d}-{slug}.md" for number, (rel, slug) in enumerate(PAGES, start=1)
}

# Every page wraps its content between a navigation table and a footer.
RE_HTML_START = re.compile(r"<html>", re.IGNORECASE)
RE_NAV_END = re.compile(r"</table>\s*</table>\s*(<hr>)?", re.IGNORECASE)
RE_FOOTER = re.compile(
    r'<a href="\.\./ss-toc2\.html">\(back to table of contents\)</a>', re.IGNORECASE
)
RE_HR = re.compile(r"<hr>", re.IGNORECASE)
RE_FOOTNOTE_DEF = re.compile(
    r'<a name="ft(\d+)" href="#text\d+">\[\d+\]</a>', re.IGNORECASE
)
RE_FOOTNOTE_REF_HREF = re.compile(r"^#ft(\d+)$")
# Index anchors ("g1", "g2", ...) exist only to be targets of the book's index.
RE_INDEX_ANCHOR = re.compile(r"^g\d+$")
RE_FOOTNOTE_ANCHOR = re.compile(r"^(text|ft)\d+$")
RE_FENCE_LINE = re.compile(r"^\s*(```|~~~)")


def github_slug(text: str) -> str:
    """Return the anchor GitHub-flavoured renderers give to a heading."""
    text = " ".join(text.split()).lower()
    text = re.sub(r"[^\w\- ]", "", text)
    return text.replace(" ", "-")


def page_url(rel_path: str) -> str:
    return urljoin(BASE_URL, rel_path)


class PoliteFetcher:
    """Sequential HTTP client with a cache on disk and a delay between requests."""

    def __init__(self) -> None:
        self._client = httpx.Client(
            headers={"User-Agent": USER_AGENT},
            follow_redirects=True,
            timeout=30.0,
        )
        self._last_request_monotonic_seconds = 0.0
        self.failures: list[str] = []

    def get(self, url: str, cache_path: Path) -> bytes | None:
        if cache_path.exists():
            return cache_path.read_bytes()
        wait_seconds = REQUEST_DELAY_SECONDS - (
            time.monotonic() - self._last_request_monotonic_seconds
        )
        if wait_seconds > 0:
            time.sleep(wait_seconds)
        print(f"fetch {url}")
        try:
            response = self._client.get(url)
            response.raise_for_status()
        except httpx.HTTPError as error:
            print(f"  FAILED: {error}")
            self.failures.append(url)
            return None
        finally:
            self._last_request_monotonic_seconds = time.monotonic()
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        cache_path.write_bytes(response.content)
        return response.content


@dataclass
class PageParts:
    """The pieces of one page, as HTML fragments."""

    rel_path: str
    title_prefix_html: str  # "Chapter 5", "Part I", "Appendix C" or ""
    title_html: str
    opening_html: str  # chapter-opening figure placed before <HTML> by the site
    main_html: str
    footnotes: list[tuple[str, str]] = field(default_factory=list)  # (number, html)


def split_page(rel_path: str, html: str) -> PageParts:
    """Cut a page into title, opening figure, body and footnotes; drop navigation."""
    html_start = RE_HTML_START.search(html)
    opening_html = html[: html_start.start()] if html_start else ""
    rest = html[html_start.start() :] if html_start else html

    nav_end = RE_NAV_END.search(rest)
    if nav_end is None:
        raise ValueError(f"{rel_path}: navigation table not found")
    header_html = rest[: nav_end.start()]
    body_html = rest[nav_end.end() :]

    footer = RE_FOOTER.search(body_html)
    if footer is None:
        raise ValueError(f"{rel_path}: footer not found")
    body_html = body_html[: footer.start()]

    h1 = re.search(r"<h1>(.*?)</h1>", header_html, re.IGNORECASE | re.DOTALL)
    h2 = re.search(r"<h2>(.*?)</h2>", header_html, re.IGNORECASE | re.DOTALL)
    if h1 is None:
        raise ValueError(f"{rel_path}: title not found")

    footnotes: list[tuple[str, str]] = []
    definitions = list(RE_FOOTNOTE_DEF.finditer(body_html))
    if definitions:
        rules_before = [m for m in RE_HR.finditer(body_html, 0, definitions[0].start())]
        cut = rules_before[-1].start() if rules_before else definitions[0].start()
        for index, definition in enumerate(definitions):
            end = (
                definitions[index + 1].start()
                if index + 1 < len(definitions)
                else len(body_html)
            )
            footnotes.append((definition.group(1), body_html[definition.end() : end]))
        main_html = body_html[:cut]
    else:
        main_html = body_html
        # Drop the rule that separates the text from the footer.
        rules = list(RE_HR.finditer(main_html))
        if rules and not main_html[rules[-1].end() :].replace("<P>", "").strip():
            main_html = main_html[: rules[-1].start()]

    return PageParts(
        rel_path=rel_path,
        title_prefix_html=h2.group(1) if h2 else "",
        title_html=h1.group(1),
        opening_html=opening_html,
        main_html=main_html,
        footnotes=footnotes,
    )


def drop_bold_in_table_heads(html: str) -> str:
    """Remove <strong>/<b> written between <thead> and its cells.

    Chapter 8 has <THEAD><STRONG><TR><TH>...</STRONG>; a parser moves that
    <strong> out of the table and re-opens it on every later paragraph,
    turning the rest of the chapter bold. Header cells are bold anyway.
    """
    return re.sub(
        r"<thead>.*?(?=<tbody>|</table>)",
        lambda m: re.sub(r"</?(strong|b)>", "", m.group(0), flags=re.IGNORECASE),
        html,
        flags=re.IGNORECASE | re.DOTALL,
    )


def add_missing_entity_semicolons(html: str) -> str:
    """Write "&hellip)" as "&hellip;)": without the semicolon a parser keeps
    the entity as literal text (chapters 4, 6, 7 and 12 have a few)."""
    return re.sub(r"&(hellip|lsquo|rsquo)(?![\w;])", r"&\1;", html)


def parse_fragment(html: str) -> Tag:
    """Parse an HTML fragment the way a browser would (implicit </td>, </p>, ...)."""
    html = add_missing_entity_semicolons(drop_bold_in_table_heads(html))
    soup = BeautifulSoup(html, "html5lib")
    return soup.body or soup


def index_anchor_sections(parts: PageParts) -> dict[str, str]:
    """Map each index anchor ("g12") of a page to the slug of its section heading.

    The Markdown keeps no index anchors; links from the index point to the
    section that contains the anchor instead ("" means the top of the file).
    """
    section_by_anchor: dict[str, str] = {}
    slug_counts: Counter[str] = Counter()

    def register_heading(text: str) -> str:
        base = github_slug(text)
        count = slug_counts[base]
        slug_counts[base] += 1
        return base if count == 0 else f"{base}-{count}"

    register_heading(title_text(parts))
    current_slug = ""
    for fragment in [parts.opening_html, parts.main_html] + [h for _, h in parts.footnotes]:
        for el in parse_fragment(fragment).find_all(["h1", "h2", "h3", "h4", "a"]):
            if el.name == "a":
                name = el.get("name")
                if name and RE_INDEX_ANCHOR.match(name):
                    section_by_anchor.setdefault(name, current_slug)
            else:
                current_slug = register_heading(el.get_text())
    return section_by_anchor


def title_text(parts: PageParts) -> str:
    title = BeautifulSoup(parts.title_html, "html5lib").get_text()
    prefix = BeautifulSoup(parts.title_prefix_html, "html5lib").get_text()
    title = " ".join(title.split())
    prefix = " ".join(prefix.split())
    return f"{prefix}: {title}" if prefix else title


class BookConverter(MarkdownConverter):
    """markdownify converter with the book's own conventions."""

    def __init__(
        self,
        rel_path: str,
        anchor_sections: dict[str, dict[str, str]],
        fetcher: PoliteFetcher,
        **options,
    ) -> None:
        options.setdefault("heading_style", ATX)
        options.setdefault("sup_symbol", "<sup>")
        options.setdefault("sub_symbol", "<sub>")
        options.setdefault("bullets", "-")
        super().__init__(**options)
        self.rel_path = rel_path
        self.url = page_url(rel_path)
        self.anchor_sections = anchor_sections
        self.fetcher = fetcher
        self.images: list[str] = []

    # -- links and anchors -------------------------------------------------

    @staticmethod
    def kept_anchor_html(name: str | None) -> str:
        """Named anchors other than index and footnote ones are link targets."""
        if not name or RE_INDEX_ANCHOR.match(name) or RE_FOOTNOTE_ANCHOR.match(name):
            return ""
        return f'<a id="{name}"></a>'

    def resolve_href(self, href: str) -> str:
        absolute = urljoin(self.url, href)
        if not absolute.startswith(BASE_URL):
            return absolute
        path, _, fragment = absolute[len(BASE_URL) :].partition("#")
        if path and "." not in path.rsplit("/", 1)[-1]:
            path += ".html"  # the index links to "../ssch6/true#g82"
        if path == TOC_REL:
            return "README.md"
        if path not in MD_NAME_BY_REL:
            return absolute
        if fragment and RE_INDEX_ANCHOR.match(fragment):
            fragment = self.anchor_sections.get(path, {}).get(fragment, "")
        target = "" if path == self.rel_path and fragment else MD_NAME_BY_REL[path]
        return f"{target}#{fragment}" if fragment else target

    def convert_a(self, el, text, parent_tags):
        href = el.get("href")
        anchor = self.kept_anchor_html(el.get("name"))
        if href:
            footnote = RE_FOOTNOTE_REF_HREF.match(href)
            if footnote:
                return f"[^{footnote.group(1)}]"
            if "_noformat" in parent_tags:
                return text
            if not text.strip():
                return anchor
            return f"{anchor}[{text}]({self.resolve_href(href)})"
        if "_noformat" in parent_tags:
            return text
        return anchor + text

    # -- images ------------------------------------------------------------

    def convert_img(self, el, text, parent_tags):
        src = el.get("src") or ""
        alt = el.get("alt") or ""
        absolute = urljoin(self.url, src)
        rel = absolute[len(BASE_URL) :] if absolute.startswith(BASE_URL) else src
        # ss-pics/x.jpg -> x.jpg; ssch4/math1.gif -> ssch4-math1.gif (names repeat).
        local_name = rel.removeprefix("ss-pics/").replace("/", "-")
        self.fetcher.get(absolute, IMG_DIR / local_name)
        self.images.append(local_name)
        return f"![{alt}]({IMG_DIR_LINK}/{local_name})"

    # -- code --------------------------------------------------------------

    def convert_pre(self, el, text, parent_tags):
        code = el.get_text()
        # A browser ignores one newline right after <pre>; html5lib already
        # dropped it, html.parser would not.
        code = code.removeprefix("\n")
        lines = code.split("\n")
        while lines and not lines[-1].strip():
            lines.pop()
        code = "\n".join(lines)
        fence = "~~~" if "```" in code else "```"

        anchors = "".join(
            self.kept_anchor_html(a.get("name")) for a in el.find_all("a")
        )
        footnote_refs = [
            f"[^{m.group(1)}]"
            for a in el.find_all("a", href=True)
            if (m := RE_FOOTNOTE_REF_HREF.match(a["href"]))
        ]
        before = f"\n\n{anchors}\n\n" if anchors else "\n\n"
        after = f"\n\n{' '.join(footnote_refs)}\n\n" if footnote_refs else "\n\n"
        return f"{before}{fence}scheme\n{code}\n{fence}{after}"

    # -- tables ------------------------------------------------------------

    def cell_inline(self, cell: Tag) -> str:
        text = self.process_tag(cell, parent_tags={"_inline", "td"})
        text = " ".join(text.replace("\xa0", " ").split())
        return text.replace("|", "\\|")

    @staticmethod
    def is_list_table(rows: list[list[Tag]]) -> bool:
        """The site draws bullet and label lists as [<th>label, <td>&nbsp;, <td>text]."""
        return all(
            len(cells) == 3
            and cells[0].name == "th"
            and cells[0].get("align") == "right"
            and not cells[1].get_text().replace("\xa0", "").strip()
            for cells in rows
        )

    def convert_table(self, el, text, parent_tags):
        rows = [row.find_all(["td", "th"], recursive=False) for row in el.find_all("tr")]
        rows = [cells for cells in rows if cells]
        if not rows:
            return text
        if self.is_list_table(rows):
            items = []
            for label_cell, _, content_cell in rows:
                label = self.cell_inline(label_cell)
                content = self.process_tag(content_cell, parent_tags=set()).strip()
                content = "\n".join(
                    ("  " + line if line.strip() else "")
                    for line in content.replace("\xa0", " ").split("\n")
                ).lstrip()
                marker = "- " if label == "•" else f"- {label} "
                items.append(marker + content)
            return "\n\n" + "\n".join(items) + "\n\n"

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

    # convert_table() lays out rows and cells itself, so cells convert to
    # their bare content instead of markdownify's "| text |" pieces.
    def convert_td(self, el, text, parent_tags):
        return text

    convert_th = convert_td
    convert_tr = convert_td

    # -- other tags --------------------------------------------------------

    def convert_center(self, el, text, parent_tags):
        if "_inline" in parent_tags:
            return text
        text = text.strip()
        return f"\n\n{text}\n\n" if text else ""

    def convert_cite(self, el, text, parent_tags):
        return self.convert_em(el, text, parent_tags)

    def convert_address(self, el, text, parent_tags):
        return ""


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
            if not line and out_lines and not out_lines[-1]:
                continue  # one blank line between blocks is enough
        out_lines.append(line)
    return "\n".join(out_lines).strip() + "\n"


def split_code_at_line_breaks(root: Tag) -> None:
    """Turn <code>a<br>b</code> into <code>a</code><br><code>b</code>.

    The table of primitives by category runs one <code> across several <br>
    lines; a Markdown code span cannot hold a line break.
    """
    for code in root.find_all("code"):
        if code.find("br") is None or code.find_parent("pre") is not None:
            continue
        pieces: list[Tag] = []
        current = Tag(name="code")
        for child in list(code.children):
            if isinstance(child, Tag) and child.name == "br":
                pieces += [current, child.extract()]
                current = Tag(name="code")
            else:
                current.append(child.extract())
        pieces.append(current)
        for piece in pieces:
            if piece.name == "code" and not piece.get_text().strip():
                continue
            code.insert_before(piece)
        code.decompose()


def convert_fragment(converter: BookConverter, html: str) -> str:
    root = parse_fragment(html)
    split_code_at_line_breaks(root)
    return converter.convert_soup(root)


def format_footnote(number: str, markdown: str) -> str:
    """Render a footnote definition, indenting its continuation lines."""
    lines = tidy_markdown(markdown).rstrip("\n").split("\n")
    if lines and RE_FENCE_LINE.match(lines[0]):
        lines.insert(0, "")
    first, rest = lines[0], lines[1:]
    indented = [("    " + line) if line.strip() else "" for line in rest]
    return "\n".join([f"[^{number}]: {first}".rstrip()] + indented)


def convert_page(
    parts: PageParts,
    anchor_sections: dict[str, dict[str, str]],
    fetcher: PoliteFetcher,
) -> str:
    converter = BookConverter(parts.rel_path, anchor_sections, fetcher)
    chunks = [f"# {convert_fragment(converter, parts.title_prefix_html).strip()}"
              if parts.title_prefix_html else ""]
    title_md = convert_fragment(converter, parts.title_html).strip()
    chunks[0] = f"{chunks[0]}: {title_md}" if chunks[0] else f"# {title_md}"
    chunks.append(f"Source: <{page_url(parts.rel_path)}>")
    if parts.opening_html.strip():
        chunks.append(convert_fragment(converter, parts.opening_html))
    chunks.append(convert_fragment(converter, parts.main_html))
    body = tidy_markdown("\n\n".join(chunks))
    if parts.footnotes:
        notes = [
            format_footnote(number, convert_fragment(converter, html))
            for number, html in parts.footnotes
        ]
        body += "\n" + "\n\n".join(notes) + "\n"
    return body


def extract_simply_scm(html: str) -> str:
    """Return the text of the single <pre> listing of Appendix C, verbatim."""
    pres = BeautifulSoup(html, "html.parser").find_all("pre")
    if len(pres) != 1:
        raise ValueError(f"expected one <pre> in {SIMPLY_SCM_PAGE}, found {len(pres)}")
    code = pres[0].get_text().removeprefix("\n")
    return code if code.endswith("\n") else code + "\n"


def simply_scm_header() -> str:
    return f"""\
;;; simply.scm -- support library of "Simply Scheme: Introducing Computer
;;; Science", 2nd ed., by Brian Harvey and Matthew Wright (MIT Press, 1999).
;;;
;;; Source: Appendix C, "Scheme Initialization File",
;;;   {page_url(SIMPLY_SCM_PAGE)}
;;; Extracted verbatim from that page by tools/html2md_simply_scheme.py;
;;; everything below the line of dashes is the published listing.
;;;
;;; License, as stated in the book:
;;; - Appendix D ({page_url(GPL_PAGE)}):
;;;   "The following software license, written by the Free Software
;;;   Foundation, applies to the Scheme programs in this book." The license
;;;   reproduced there is the GNU General Public License, Version 2, June 1991.
;;; - Appendix A ({page_url(RUNNING_PAGE)}):
;;;   "The programs are copyrighted but are provided under a license that
;;;   allows unlimited redistribution on a nonprofit basis; see Appendix D."
;;; ---------------------------------------------------------------------------

"""


def write_readme(titles: list[tuple[str, str]], failures: list[str]) -> None:
    chapter_list = "\n".join(
        f"{number}. [{title}]({MD_NAME_BY_REL[rel]})"
        for number, (rel, title) in enumerate(titles, start=1)
    )
    failed = (
        "\n\nPages or images that failed to download on the last run:\n\n"
        + "\n".join(f"- {url}" for url in failures)
        if failures
        else ""
    )
    readme = f"""\
# Simply Scheme: Introducing Computer Science

- **Authors:** Brian Harvey (University of California, Berkeley) and
  Matthew Wright (Stanford University)
- **Edition:** second edition, MIT Press, 1999 (copyright (C) 1999 MIT)
- **Foreword:** Hal Abelson
- **Source:** <{page_url(TOC_REL)}> (HTML edition posted by the authors)

The note on the book's table of contents says:

> *Note: This book is still in copyright, and in print. It is posted here for
> your personal use, not for resale or redistribution. Thanks!*

This Markdown conversion is therefore for personal reference only: it lives
under the git-ignored `libros/` directory and must not be published or
redistributed.

`simply.scm` is the book's support library (words and sentences, `first`,
`butfirst`, `sentence`, `word`, `every`, `keep`, `accumulate`, ...),
extracted verbatim from Appendix C; its header states its source and license.

## Contents

{chapter_list}

## Conventions

- Code and interaction transcripts are fenced `scheme` blocks with the
  original whitespace. Emphasis that the HTML puts inside listings
  (underlines, bold) cannot be shown inside a code block and is lost.
- Each file starts with its source URL. Navigation bars and PDF links are
  dropped; footnotes are Markdown footnotes (`[^1]`).
- Links between pages point to the local `.md` files. Links from the indexes
  point to the section that contains the indexed term.
- Images are in `imagenes/`.

## How to regenerate

From the repository root (`curso-de-scheme/`):

```sh
uv run --group libros tools/html2md_simply_scheme.py
```

Raw HTML is cached in `.crudo/` and images in `imagenes/`; delete them to
download again (sequential requests, {REQUEST_DELAY_SECONDS} s apart, generic
User-Agent).{failed}
"""
    (OUT_DIR / "README.md").write_text(readme, encoding="utf-8", newline="\n")


def main() -> None:
    fetcher = PoliteFetcher()
    fetcher.get(page_url(TOC_REL), RAW_DIR / TOC_REL)

    parts_by_rel: dict[str, PageParts] = {}
    for rel_path, _slug in PAGES:
        raw = fetcher.get(page_url(rel_path), RAW_DIR / rel_path)
        if raw is None:
            continue
        parts_by_rel[rel_path] = split_page(rel_path, raw.decode("utf-8"))

    anchor_sections = {
        rel: index_anchor_sections(parts) for rel, parts in parts_by_rel.items()
    }

    titles: list[tuple[str, str]] = []
    for rel_path, _slug in PAGES:
        parts = parts_by_rel.get(rel_path)
        if parts is None:
            continue
        markdown = convert_page(parts, anchor_sections, fetcher)
        out_path = OUT_DIR / MD_NAME_BY_REL[rel_path]
        out_path.write_text(markdown, encoding="utf-8", newline="\n")
        titles.append((rel_path, title_text(parts)))
        print(f"wrote {out_path.name}")

    simply_raw = (RAW_DIR / SIMPLY_SCM_PAGE).read_bytes().decode("utf-8")
    (OUT_DIR / "simply.scm").write_text(
        simply_scm_header() + extract_simply_scm(simply_raw),
        encoding="utf-8",
        newline="\n",
    )
    print("wrote simply.scm")

    write_readme(titles, fetcher.failures)
    print("wrote README.md")
    if fetcher.failures:
        print("FAILED downloads:\n  " + "\n  ".join(fetcher.failures))


if __name__ == "__main__":
    main()
