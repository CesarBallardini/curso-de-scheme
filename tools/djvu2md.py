"""Convert a DjVu book's OCR text layer into one Markdown file per chapter.

Step 1 runs in Docker (DjVuLibre is not on the host) and dumps every page with
`djvutxt --detail=word` into a raw directory, one pNNNN.txt per page:

    MSYS_NO_PATHCONV=1 docker run --rm -v "$(pwd -W):/work" curso-de-scheme/djvu-extract \\
        sh tools/djvu-extract/extract.sh "libros/BOOK.djvu" libros/OUT/.crudo

Step 2 is this script, run from the repository root through the project's uv venv:

    uv run --group libros tools/djvu2md.py libros/OUT/.crudo libros/OUT --source "BOOK.djvu"

The book has no DjVu outline, so its structure comes from its own table of contents
(the "Contents" pages): each chapter, appendix and back-matter entry starts a file,
each numbered section becomes a `##` heading, found on its page by fuzzy text match.
Book page numbers are mapped to DjVu pages through the running heads.

Page furniture (running heads, bare page numbers) is dropped; words hyphenated across
lines are healed against the book's own vocabulary; displayed program text and
equations (indented lines that are not prose) are fenced as ```text or ```lisp, with
word gaps kept so that columns and equation numbers stay aligned.

`--dump 16-18,30` prints the parsed lines of those pages with their coordinates, which
is what the layout thresholds below were read from.
"""

from __future__ import annotations

import argparse
import collections
import difflib
import re
import statistics
import sys
import unicodedata
from dataclasses import dataclass, field
from pathlib import Path

# ---------------------------------------------------------------------------
# Reading the raw pages
# ---------------------------------------------------------------------------


@dataclass
class Word:
    left: int
    right: int
    text: str


@dataclass
class Line:
    """One text line; `top`/`bottom` are measured downward from the top of the page."""

    left: int
    top: int
    right: int
    bottom: int
    words: list[Word] = field(default_factory=list)
    table: bool = False  # cells of a table row, side by side

    @property
    def text(self) -> str:
        return ' '.join(w.text for w in self.words)

    @property
    def height(self) -> int:
        return self.bottom - self.top

    @property
    def char_width(self) -> float:
        return (self.right - self.left) / max(1, len(self.text))


@dataclass
class Page:
    number: int  # 1-based DjVu page index
    width: int
    height: int
    lines: list[Line]
    label: str | None = None  # printed page number, read from the running head or foot


TOKEN = re.compile(r'\s*(?:(\()|(\))|"((?:[^"\\]|\\.)*)"|([^\s()"]+))')


def unescape(s: str) -> str:
    """Undo djvutxt's C-style string escapes (\\" \\\\ \\ooo)."""
    if '\\' not in s:
        return s
    raw = re.sub(r'\\([0-7]{3})', lambda m: chr(int(m.group(1), 8)), s)
    raw = re.sub(r'\\(.)', r'\1', raw)
    try:  # octal escapes stand for UTF-8 bytes
        return raw.encode('latin-1').decode('utf-8')
    except UnicodeError:
        return raw


def parse_sexpr(text: str) -> list:
    """The nested lists of a djvutxt S-expression; strings become str, numbers int."""
    stack: list[list] = [[]]
    for m in TOKEN.finditer(text):
        if m.group(1):
            stack.append([])
        elif m.group(2):
            done = stack.pop()
            stack[-1].append(done)
        elif m.group(3) is not None:
            stack[-1].append(unescape(m.group(3)))
        elif m.group(4):
            atom = m.group(4)
            stack[-1].append(int(atom) if atom.lstrip('-').isdigit() else atom)
    return stack[0]


def read_djvutxt(path: Path, number: int) -> Page | None:
    tree = parse_sexpr(path.read_text(encoding='utf-8'))
    if not tree or not tree[0]:
        return None
    node = tree[0]
    width, height = node[3], node[4]
    lines: list[Line] = []

    def walk(n: list) -> None:
        if n[0] == 'line':
            x0, y0, x1, y1 = n[1:5]
            words = []
            for w in n[5:]:
                if isinstance(w, list) and w[0] == 'word' and str(w[5]).strip():
                    words.append(Word(w[1], w[3], str(w[5]).strip()))
                elif isinstance(w, str) and w.strip():  # a line dumped without word detail
                    words.append(Word(x0, x1, w.strip()))
            if words:
                lines.append(Line(x0, height - y1, x1, height - y0, words))
            return
        for child in n[5:]:
            if isinstance(child, list):
                walk(child)

    walk(node)
    return Page(number, width, height, lines)


def read_hocr(path: Path, number: int) -> Page:
    """A Tesseract hOCR page (extract.sh writes one only for pages with no text layer)."""
    html = path.read_text(encoding='utf-8')
    size = re.search(r"ocr_page'[^>]*bbox 0 0 (\d+) (\d+)", html)
    width, height = (int(size.group(1)), int(size.group(2))) if size else (1, 1)
    lines = []
    for m in re.finditer(r"class='ocr_line'[^>]*title=\"bbox (\d+) (\d+) (\d+) (\d+)[^\"]*\"[^>]*>(.*?)</span>\s*</span>", html, re.S):
        x0, y0, x1, y1 = map(int, m.group(1, 2, 3, 4))
        words = [
            Word(int(a), int(c), re.sub(r'<[^>]+>', '', t).strip())
            for a, c, t in re.findall(r"class='ocrx_word'[^>]*title='bbox (\d+) \d+ (\d+) \d+[^']*'[^>]*>(.*?)</span>", m.group(5), re.S)
        ]
        words = [w for w in words if w.text]
        if words:
            lines.append(Line(x0, y0, x1, y1, words))
    return Page(number, width, height, lines)


def load_pages(raw: Path) -> list[Page]:
    pages = []
    for txt in sorted(raw.glob('p[0-9][0-9][0-9][0-9].txt')):
        number = int(txt.stem[1:])
        page = read_djvutxt(txt, number)
        hocr = txt.with_suffix('.hocr')
        if (page is None or not page.lines) and hocr.exists():
            page = read_hocr(hocr, number)
        pages.append(page or Page(number, 1, 1, []))
    return pages


# ---------------------------------------------------------------------------
# Page furniture and page numbers
# ---------------------------------------------------------------------------

ROMAN = re.compile(r'^[ivxlcIVXLC]+$')


def roman_value(s: str) -> int | None:
    values = {'i': 1, 'v': 5, 'x': 10, 'l': 50, 'c': 100}
    s = s.lower()
    if not s or any(c not in values for c in s):
        return None
    total = 0
    for a, b in zip(s, s[1:] + ' '):
        v = values[a]
        total += -v if b != ' ' and values[b] > v else v
    return total


def strip_furniture(page: Page) -> None:
    """Drop the running head (a short top line with a page number at one end, well above
    the text block) and a bare page number at the foot; keep the number as `page.label`."""
    lines = page.lines
    if not lines:
        return
    top = min(lines, key=lambda ln: ln.top)
    below = [ln.top for ln in lines if ln is not top]
    typical = statistics.median(ln.height for ln in lines)
    small = top.height <= 1.2 * typical  # not the big title of an opening page
    if small and top.top < 0.07 * page.height and (not below or min(below) - top.bottom > 0.025 * page.height):
        words = top.text.split()
        label = None
        if words and (words[0].isdigit() or ROMAN.match(words[0])):
            label = words[0]
        elif words and (words[-1].isdigit() or ROMAN.match(words[-1])):
            label = words[-1]
        if label or (len(top.text) < 70 and top.height < 0.85 * typical):
            page.label = label
            lines.remove(top)
    if lines:
        last = max(lines, key=lambda ln: ln.bottom)
        if last.top > 0.85 * page.height and re.fullmatch(r'[0-9ivxlcIVXLC]{1,4}', last.text):
            page.label = page.label or last.text
            lines.remove(last)


def merge_rows(page: Page) -> None:
    """Put side-by-side lines back into rows. djvutxt reads a table column by column
    (Appendix C sets the Phi, Scheme and LISP forms side by side); lines that share a
    band of the page become one line, marked as a table row when a wide gap separates
    them, and the page is read top to bottom."""
    rows: list[Line] = []
    for ln in sorted(page.lines, key=lambda x: x.top):
        for r in reversed(rows[-8:]):
            overlap = min(r.bottom, ln.bottom) - max(r.top, ln.top)
            if overlap > 0.5 * min(r.height, ln.height) and (ln.left > r.right or ln.right < r.left):
                gap = ln.left - r.right if ln.left > r.right else r.left - ln.right
                r.words = sorted(r.words + ln.words, key=lambda w: w.left)
                r.left, r.right = min(r.left, ln.left), max(r.right, ln.right)
                r.top, r.bottom = min(r.top, ln.top), max(r.bottom, ln.bottom)
                r.table = r.table or ln.table or gap > 150
                break
        else:
            rows.append(Line(ln.left, ln.top, ln.right, ln.bottom, list(ln.words), ln.table))
    page.lines = rows


def page_offsets(pages: list[Page]) -> tuple[int, int]:
    """DjVu index minus printed page number, for arabic and for roman page numbers."""
    arabic, roman = collections.Counter(), collections.Counter()
    for p in pages:
        if not p.label:
            continue
        if p.label.isdigit():
            arabic[p.number - int(p.label)] += 1
        elif (v := roman_value(p.label)) is not None:
            roman[p.number - v] += 1
    return arabic.most_common(1)[0][0], (roman.most_common(1)[0][0] if roman else 0)


# ---------------------------------------------------------------------------
# Small text helpers
# ---------------------------------------------------------------------------


def slug(text: str) -> str:
    text = unicodedata.normalize('NFKD', text).encode('ascii', 'ignore').decode()
    return re.sub(r'[^a-z0-9]+', '-', text.lower()).strip('-')[:60]


def norm(text: str) -> str:
    return re.sub(r'[^a-z0-9]', '', text.lower())


OCR_DIGIT = str.maketrans({'l': '1', 'I': '1', 'O': '0', 'o': '0'})
# An equation number such as (1.2): OCR reads the digit 1 as l or I and 0 as O.
EQ_NUMBER = re.compile(r'^\(([0-9lIO]{1,2})\.([0-9lIO]{1,3})\)([.,;:]?)$')
# A section, exercise or figure number after its keyword: "Exercise l.l:" -> "Exercise 1.1:".
LABELLED_NUMBER = re.compile(r'\b(Section|Sections|Exercise|Exercises|Fig\.|Figure|Chapter|Eq\.|Eqs\.)( )([0-9lI]{1,2})\.([0-9lIO]{1,3})\b')


def fix_number(match_text: str) -> str:
    return match_text.translate(OCR_DIGIT)


def fix_ocr(text: str) -> str:
    """The systematic OCR errors that can be fixed without guessing: digits read as
    letters inside equation, section, exercise and figure numbers, and ligatures."""
    text = text.replace('­', '').replace('ﬁ', 'fi').replace('ﬂ', 'fl').replace('ﬀ', 'ff')
    text = re.sub(
        r'\(([0-9lIO]{1,2})\.([0-9lIO]{1,3})\)',
        lambda m: f'({fix_number(m.group(1))}.{fix_number(m.group(2))})'
        if re.search(r'\d', m.group(0)) or re.fullmatch(r'\([lI]\.[lI]\)', m.group(0))
        else m.group(0),
        text,
    )
    return LABELLED_NUMBER.sub(lambda m: f'{m.group(1)} {fix_number(m.group(3))}.{fix_number(m.group(4))}', text)


def is_prose(text: str) -> bool:
    """Three plain words in a row in a longish line, or a sentence end, mark running
    text rather than a formula or program line ("or (not true, false)" is a formula)."""
    if len(text) > 30 and re.search(r'\b[a-z]{2,},? [a-z]{2,},? [a-z]{3,}\b', text):
        return True
    return bool(re.search(r'[a-z]{3,}[.?!]$', text)) and len(text.split()) >= 6


LISP_SHAPE = re.compile(r"\((define|defun|lambda|cond|let\*?|letrec|setq|car|cdr|cons|null\??|quote|funcall|mapcar|eq\??|if)[\s)]|#'\(")


# ---------------------------------------------------------------------------
# The table of contents
# ---------------------------------------------------------------------------


@dataclass
class Entry:
    kind: str  # part, chapter, appendix, matter (front/back matter), section
    number: str  # "1", "1.8", "A", "A.1", "" for unnumbered matter
    title: str
    book_page: str | None  # as printed: "17", "iii"; None when the OCR lost it
    djvu_page: int | None = None
    line: tuple[int, int] | None = None  # (djvu page, index of the heading's first line)
    lines_used: int = 1
    candidates: list[int] = field(default_factory=list)
    placed: bool = False  # heading line missing from the OCR; placed by layout

    @property
    def heading(self) -> str:
        match self.kind:
            case 'part':
                return f'Part {self.number}. {self.title}'
            case 'chapter':
                return f'Chapter {self.number}. {self.title}'
            case 'appendix':
                return f'Appendix {self.number}: {self.title}'
            case 'section':
                return f'{self.number} {self.title}'
        return self.title


TOC_PAGE_NUMBER = re.compile(r'\s+([0-9]{1,3}|[ivxlc]{1,5})$')
TOC_PATTERNS = [
    ('part', re.compile(r'^Part\s*([0-9il])\s+(\D.*)$')),
    ('chapter', re.compile(r'^Chapter\s+([0-9]{1,2})\.\s*(.*)$')),
    ('appendix', re.compile(r'^Appendix\s+([A-Z]):\s*(.*)$')),
    ('section', re.compile(r'^([0-9]{1,2}|[A-Z])\.([0-9lIO]{1,2})\s+(.*)$')),
    ('section', re.compile(r'^([A-Z])([0-9lIO]{1,2})\s+([A-Z].*)$')),  # "CIO Direct..." for "C.10"
]


def find_contents(pages: list[Page]) -> list[Page]:
    """The Contents pages: from the page titled "Contents" while most lines end in a page number."""
    start = next((i for i, p in enumerate(pages[:40]) if p.lines and p.lines[0].text.strip() == 'Contents'), None)
    if start is None:
        sys.exit('no page titled "Contents" among the first 40')
    found = [pages[start]]
    for p in pages[start + 1 :]:
        texts = [ln.text.strip() for ln in p.lines]
        numbered = sum(bool(TOC_PAGE_NUMBER.search(t)) for t in texts)
        if not texts or numbered < 0.6 * len(texts):
            break
        found.append(p)
    return found


def parse_contents(contents: list[Page]) -> list[Entry]:
    texts = [ln.text.strip() for p in contents for ln in p.lines if ln.text.strip() != 'Contents']
    entries: list[Entry] = []
    pending: Entry | None = None  # an entry whose title runs on to the next line
    for text in texts:
        text = text.replace('Parti ', 'Part 1 ')
        number_match = TOC_PAGE_NUMBER.search(text)
        body = text[: number_match.start()] if number_match else text
        page = number_match.group(1) if number_match else None
        kind_match = None
        for kind, rx in TOC_PATTERNS:
            if m := rx.match(body):
                kind_match = (kind, m)
                break
        if pending and not kind_match:
            pending.title += ' ' + body.strip()
            pending.book_page = page
            pending = None if page else pending
            continue
        pending = None
        if kind_match:
            kind, m = kind_match
            if kind == 'section':
                number = f'{m.group(1)}.{fix_number(m.group(2))}'
                title = m.group(3)
            else:
                number = fix_number(m.group(1))
                title = m.group(2)
        else:
            kind, number, title = 'matter', '', body
        title = re.sub(r'\s+\S*\d\S*[<>]$', '', title.strip())  # a page number the OCR garbled ("44<")
        entry = Entry(kind, number, title.strip(), page)
        entries.append(entry)
        if not page:
            pending = entry
    # A title that never got its page number did not run on: the OCR lost the number.
    return entries


# Headings whose OCR is wrong in a way the book itself settles: the language is
# called Phi (see "Phi language" in the Index of Notation), which the OCR reads as O.
HEADING_FIXES = {'The Functional Language O': 'The Functional Language Φ', 'ASCII Representation of O': 'ASCII Representation of Φ'}


def to_djvu(book_page: str | None, offsets: tuple[int, int]) -> int | None:
    if not book_page:
        return None
    if book_page.isdigit():
        return int(book_page) + offsets[0]
    v = roman_value(book_page)
    return v + offsets[1] if v else None


# A figure caption as the OCR spells it, letters sometimes spaced out: "Fi g U re B. 1 Archetype ..."
FIGURE_OCR = re.compile(r'^F\s*i\s*g\s*u\s*r\s*e\s+([A-Z0-9]+)\.\s*(\S+)\s+(.*)$', re.I)


def heading_score(entry: Entry, text: str) -> float:
    if entry.kind != 'section':
        return difflib.SequenceMatcher(None, norm(text), norm(entry.heading)).ratio()
    # The section number must match exactly, so 1.1 does not take 1.10's place; OCR
    # reads its digits as letters ("B.l", "CIO"), so those are mapped back first.
    # Appendix B's "sections" are its figures: "Figure B.1 Archetype for Boolean type."
    figure = FIGURE_OCR.match(text.strip())
    if figure:
        text = f'{figure.group(1)}.{figure.group(2)} {figure.group(3)}'
    number, _, title = text.strip().partition(' ')
    # The dot comes out as '*', '-' or ',', or not at all ("43" for 4.3); only the
    # expected page and its neighbours are searched, so "111" cannot be both 1.11 and 11.1.
    number = re.sub(r'[*,:;-]', '.', number.translate(OCR_DIGIT)).rstrip('.')
    if number != entry.number and number != entry.number.replace('.', ''):
        return 0.0
    if figure and norm(entry.title) in norm(title):
        return 0.9
    return difflib.SequenceMatcher(None, norm(title), norm(entry.title)).ratio()


def locate_headings(entries: list[Entry], pages: list[Page], offsets: tuple[int, int], margin_of) -> None:
    """Find each section heading's line: on its printed page or the next, near the left
    margin, by fuzzy match of its number and title; a heading may take two lines."""
    by_number = {p.number: p for p in pages}
    for e in entries:
        e.djvu_page = to_djvu(e.book_page, offsets)
    # Entries the OCR left without a page number fall between their neighbours.
    for i, e in enumerate(entries):
        if e.djvu_page is None:
            before = next((x.djvu_page for x in reversed(entries[:i]) if x.djvu_page), 1)
            after = next((x.djvu_page for x in entries[i + 1 :] if x.djvu_page), len(pages))
            e.candidates = list(range(before, after + 1))
        else:
            e.candidates = [e.djvu_page, e.djvu_page + 1, e.djvu_page - 1]
    for e in entries:
        if e.kind != 'section':
            continue
        best = (0.0, None, 1)
        for pno in e.candidates:
            page = by_number.get(pno)
            if not page:
                continue
            margin = margin_of(page)
            for i, ln in enumerate(page.lines):
                caption = bool(FIGURE_OCR.match(ln.text))  # Appendix B: a figure is a section
                if abs(ln.left - margin) > (500 if caption else 150) or len(ln.text) > len(e.heading) + (60 if caption else 25):
                    continue
                score = heading_score(e, ln.text)
                used = 1
                if i + 1 < len(page.lines):
                    two = heading_score(e, ln.text + ' ' + page.lines[i + 1].text)
                    if two > score + 0.05:
                        score, used = two, 2
                if score > best[0]:
                    best = (score, (pno, i), used)
        if best[0] >= 0.7:
            e.line, e.lines_used = best[1], best[2]
            e.djvu_page = best[1][0]
        elif e.djvu_page in by_number and by_number[e.djvu_page].lines:
            # The OCR lost the heading line: put the heading where a gap of its page is
            # tall enough to have held it, or else at the top of the page.
            page = by_number[e.djvu_page]
            pitch = metrics(page).pitch
            gaps = [(b.top - a.bottom, i + 1) for i, (a, b) in enumerate(zip(page.lines, page.lines[1:]))]
            widest = max(gaps, default=(0, 0))
            e.line = (e.djvu_page, widest[1] if widest[0] > 3 * pitch else 0)
            e.lines_used = 0  # nothing to consume: the heading goes before that line
            e.placed = True


# ---------------------------------------------------------------------------
# Page layout
# ---------------------------------------------------------------------------


@dataclass
class Metrics:
    margin: int  # left edge of the body text
    right: int  # right edge of full lines
    body: int  # height of a body line
    pitch: int  # baseline-to-baseline distance in running text
    cw: float  # width of a character in running text


def metrics(page: Page) -> Metrics:
    full = [ln for ln in page.lines if ln.right - ln.left > 0.6 * page.width and not ln.table]
    if len(full) < 3:  # a page of displays, or an opening page whose title is a full line
        full = page.lines or [Line(0, 0, page.width, 90)]
    # The leftmost edge shared by two full lines: indented quotations can outnumber
    # body lines on a page, and one stray line can stick out on its own.
    lefts = sorted(ln.left for ln in full)
    margin = next((x for x in lefts if sum(abs(y - x) <= 25 for y in lefts) >= 2), lefts[0])
    pitches = [b.top - a.top for a, b in zip(page.lines, page.lines[1:]) if 0 < b.top - a.top < 200]
    return Metrics(
        margin,
        int(statistics.median(ln.right for ln in full)),
        int(statistics.median(ln.height for ln in full)),
        int(statistics.median(pitches)) if pitches else 100,
        statistics.median(ln.char_width for ln in full),
    )


# ---------------------------------------------------------------------------
# Building the Markdown of one file
# ---------------------------------------------------------------------------


def build_vocabulary(pages: list[Page]) -> set[str]:
    """Every word the book prints whole, to tell a hyphenated word from a hyphenated compound."""
    vocab = set()
    for p in pages:
        for ln in p.lines:
            for w in ln.words[:-1] if ln.words and ln.words[-1].text.endswith('-') else ln.words:
                for part in re.findall(r'[A-Za-z]+(?:-[A-Za-z]+)*', w.text):
                    vocab.add(part.lower())
    return vocab


def heal(left: str, right: str, vocab: set[str]) -> str:
    """Join a word broken at a line end: "func-" + "tions" -> "functions", but
    "value-" + "oriented" stays "value-oriented" when the book never prints the
    closed form and both halves are words."""
    a = re.search(r'([A-Za-z]+)-$', left)
    b = re.match(r'([A-Za-z]+)', right)
    if not a or not b:
        return left + right
    closed = (a.group(1) + b.group(1)).lower()
    hyphenated = f'{a.group(1)}-{b.group(1)}'.lower()
    keep = hyphenated in vocab or (closed not in vocab and a.group(1).lower() in vocab and b.group(1).lower() in vocab)
    return left + right if keep else left[:-1] + right


class Writer:
    """The Markdown of one output file, accumulated line by line.

    A paragraph, a block quote or a code block is built up as its lines arrive and is
    flushed when a different kind of content starts. Paragraphs flow across pages; a
    page marker is slipped into the paragraph where the page turns.
    """

    def __init__(self, vocab: set[str], heading_base: int):
        self.vocab = vocab
        self.heading_base = heading_base  # level of unnumbered in-text headings
        self.out: list[str] = []
        self.para: list[str] = []
        self.quote: list[str] = []
        self.code: list[tuple[Line, bool]] = []  # (line, blank line before it)
        self.notes: list[str] = []  # footnotes waiting for the paragraph they interrupt
        self.note: list[str] = []
        self.quote_left: int | None = None  # left edge of the quotation being read
        self.hang = False  # the open paragraph is a numbered item with a hanging indent

    # -- flushing -----------------------------------------------------------

    def join(self, pieces: list[str]) -> str:
        text = ''
        marker = None
        for piece in pieces:
            if piece.startswith('<!--'):
                marker = piece
                continue
            # A page marker goes after the first word of the new page, so that a word
            # hyphenated across the page turn still heals.
            head, _, rest = piece.partition(' ') if marker else (piece, '', '')
            for part in (head, marker, rest):
                if not part:
                    continue
                if text.endswith('-') and part[:1].islower() and not text.endswith(' -'):
                    text = heal(text, part, self.vocab)
                else:
                    text = f'{text} {part}' if text else part
            marker = None
        if marker:
            text = f'{text} {marker}'
        return fix_ocr(re.sub(r'[ \t]+', ' ', text)).strip()

    def flush_para(self) -> None:
        if self.para:
            self.out += [self.join(self.para), '']
            self.para = []
        self.flush_notes()

    def flush_quote(self) -> None:
        if self.quote:
            self.out += ['> ' + self.join(self.quote), '']
            self.quote = []

    def flush_notes(self) -> None:
        self.end_note()
        for n in self.notes:
            self.out += [f'> {n}', '']
        self.notes = []

    def end_note(self) -> None:
        if self.note:
            self.notes.append(self.join(self.note))
            self.note = []

    def flush_code(self) -> None:
        if not self.code:
            return
        lines = [ln for ln, _ in self.code]
        base = min(ln.left for ln in lines)
        widths = [(w.right - w.left) / len(w.text) for ln in lines for w in ln.words if len(w.text) >= 3]
        cw = statistics.median(widths) if widths else 35
        rendered = []
        for ln, blank in self.code:
            if blank and rendered:
                rendered.append('')
            rendered.append(render_code_line(ln, base, cw))
        lang = 'lisp' if LISP_SHAPE.search('\n'.join(rendered)) else 'text'
        self.out += [f'```{lang}', *rendered, '```', '']
        self.code = []

    def flush_all(self) -> None:
        self.flush_code()
        self.flush_quote()
        self.flush_para()

    def heading(self, level: int, text: str) -> None:
        self.flush_all()
        self.quote_left = None
        self.out += ['#' * level + ' ' + text, '']

    def text(self) -> str:
        self.flush_all()
        return re.sub(r'\n{3,}', '\n\n', '\n'.join(self.out)).strip() + '\n'


def render_code_line(ln: Line, base: int, cw: float) -> str:
    """A program or formula line: indentation from its x position, wide gaps between
    words kept as columns (aligned definitions, equation numbers at the right)."""
    out = ''
    prev: Word | None = None
    for w in ln.words:
        col = round((w.left - base) / cw)
        text = w.text
        if EQ_NUMBER.match(text) and w is ln.words[-1]:
            text = fix_ocr(text)
        if not out:
            out = ' ' * col + text
        elif w.left - prev.right > 2.5 * cw and col - len(out) > 1:  # a gap wider than spacing
            out += ' ' * (col - len(out)) + text
        else:
            out += ' ' + text
        prev = w
    return out.rstrip()


# Where the text block starts and ends, as fractions of the page height (read from --dump).
TEXT_TOP, TEXT_BOTTOM = 0.068, 0.93
FIGURE = re.compile(r'^(Figure|Fig\.)\s+[0-9lI]{1,2}\.[0-9lIO]{1,3}\b')
EXERCISE = re.compile(r'^Exercise\s+([0-9lI]{1,2}\.[0-9lIO]{1,3}):\s*(.*)$')
FOOTNOTE = re.compile(r'^(\d{1,2})\.\s+\S')


def figure_note(page: Page, caption: str = '') -> list[str]:
    where = f'> [Figura en la página {page.number} del DjVu, p. {page.label or "?"} del libro]'
    return [f'{where} {caption}'.rstrip(), '']


def convert_page(w: Writer, page: Page, headings: dict[int, Entry], first: bool, last: bool, mode: str) -> None:
    """Place every line of one page into the writer.

    A picture has no text layer, so it shows only as blank space: a gap of several
    lines inside the page, or at its top or foot, gets a figure placeholder unless the
    page has a captioned figure (which gets its own)."""
    m = metrics(page)
    captioned = any(FIGURE.match(ln.text) or FIGURE_OCR.match(ln.text) for ln in page.lines)
    blank = 4 * m.pitch  # this much empty space holds a picture
    lines = page.lines
    if not first and not captioned and mode == 'text' and lines and lines[0].top - TEXT_TOP * page.height > blank:
        w.flush_all()
        w.out += figure_note(page)
    para_indent = 100  # first-line indent of a paragraph, in DjVu units (600 dpi)
    marker = f'<!-- page {page.label or "?"} (djvu {page.number}) -->'
    if w.para:
        w.para.append(marker)
    else:
        w.flush_all()
        w.out += [marker, '']
    prev: Line | None = None
    skip = 0
    in_notes = False
    for i, ln in enumerate(page.lines):
        if skip:
            skip -= 1
            prev = ln
            continue
        text = ln.text.strip()
        gap = ln.top - prev.bottom if prev else None
        footnote_next = ln.top > 0.6 * page.height and ln.char_width < 0.85 * m.cw
        if gap and gap > blank and not captioned and mode == 'text' and not first and not footnote_next:
            w.flush_all()
            w.out += figure_note(page)
        new_block = gap is not None and gap > 0.75 * m.pitch
        indent = ln.left - m.margin
        prev = ln

        if i in headings:
            e = headings[i]
            w.heading(2, fix_ocr(e.heading))
            skip = max(e.lines_used - 1, 0)
            if e.lines_used and not FIGURE_OCR.match(text):
                continue
            text = re.sub(r'^F\s*i\s*g\s*u\s*r\s*e\s+([A-Z0-9]+)\.\s*', r'Figure \1.', text, flags=re.I)
        # The big title lines of an opening page repeat the file's heading.
        if first and mode != "plain" and ln.height > 1.6 * m.body and not ln.table and ln.top < 0.35 * page.height:
            continue
        if mode == 'index':
            index_line(w, page, ln)
            continue
        if mode == 'plain':  # title pages: one paragraph per line, nothing more
            w.out += [fix_ocr(text), '']
            continue
        # Footnotes: smaller type (narrower characters) at the foot of the page, set off
        # by a gap; the OCR sometimes loses the note number.
        small = ln.char_width < 0.85 * m.cw and ln.right - ln.left > 0.5 * (m.right - m.margin) and not ln.table
        if ln.top > 0.6 * page.height and indent < 1.5 * para_indent:
            starts = new_block and (small or (FOOTNOTE.match(text) and ln.height < 0.92 * m.body))
            if (starts and not in_notes) or (in_notes and FOOTNOTE.match(text) and indent < para_indent / 2):
                w.end_note()
                num = FOOTNOTE.match(text)
                w.note = [f'<sup>{num.group(1)}</sup> {text[num.end(1) + 1 :].strip()}' if num else text]
                in_notes = True
                continue
        if in_notes and (ln.char_width < 0.9 * m.cw or len(text) <= 30 or not new_block):
            w.note.append(text)
            continue
        if in_notes:  # body text after a footnote cannot happen; close the note anyway
            w.end_note()
            in_notes = False

        if (FIGURE.match(text) or FIGURE_OCR.match(text)) and (indent > 1.5 * para_indent or new_block or gap is None):
            w.flush_all()
            w.out += figure_note(page, fix_ocr(text))
            continue
        if ex := EXERCISE.match(text):
            w.flush_all()
            w.para = [f'**Exercise {fix_number(ex.group(1))}:**', ex.group(2)] if ex.group(2) else [f'**Exercise {fix_number(ex.group(1))}:**']
            continue
        if mode == 'references':
            if indent < para_indent / 2 or new_block:
                w.flush_all()
                w.para = ['-', text]
            else:
                w.para.append(text)
            continue

        displayed = indent > 1.6 * para_indent or ln.table
        # A quotation's attribution ("C. A. R. Hoare (1973,15)") lines up with the quotation.
        quoting = w.quote_left is not None and abs(ln.left - w.quote_left) < 40 and not w.code and not ln.table
        # Inside a table a row can have a single cell, at any indentation.
        in_table = bool(w.code) and w.code[-1][0].table and gap is not None and gap < 3 * m.pitch
        in_table = in_table and not unnumbered_heading(ln, text, gap, m, page) and not re.match(r'\d{1,2}\.\s', text)
        if ln.table or in_table:
            w.flush_quote()
            w.flush_para()
            w.code.append((ln, bool(w.code) and new_block))
            w.quote_left = None
            continue
        if displayed and not quoting and (w.code or not is_prose(text)) and not (w.code and is_prose(text) and len(text) > 50):
            w.flush_quote()
            w.flush_para()
            w.code.append((ln, bool(w.code) and new_block))
            w.quote_left = None
            continue
        if displayed:  # indented running text: an epigraph or a quotation
            w.flush_code()
            w.flush_para()
            if new_block and w.quote:
                w.flush_quote()
            w.quote.append(text)
            w.quote_left = ln.left
            continue
        w.flush_code()
        w.flush_quote()
        w.quote_left = None
        if unnumbered_heading(ln, text, gap, m, page):
            w.heading(w.heading_base, fix_ocr(text))
            continue
        # A numbered item ("1. Scheme and LISP ...") wraps with a hanging indent.
        hanging = w.hang and para_indent / 2 < indent < 1.5 * para_indent and not new_block
        next_item = w.hang and indent < para_indent / 2 and re.match(r'\d{1,2}\.\s', text)
        if (indent > para_indent / 2 or new_block or next_item) and not hanging:
            w.flush_para()
            w.hang = indent < para_indent / 2 and bool(re.match(r'\d{1,2}\.\s', text))
        w.para.append(text)
    w.end_note()
    w.flush_code()
    if not last and not captioned and mode == 'text' and lines and TEXT_BOTTOM * page.height - lines[-1].bottom > blank:
        w.flush_all()
        w.out += figure_note(page)
    if not w.para:
        w.flush_notes()


def unnumbered_heading(ln: Line, text: str, gap: int | None, m: Metrics, page: Page) -> bool:
    """A short Title Case line of words at the margin, set off by a wide gap above and
    below, and followed by running text (not by a displayed formula)."""
    if gap is None or gap < 1.2 * m.pitch:
        return False
    if abs(ln.left - m.margin) > 40 or len(text) > 60 or not re.fullmatch(r"[A-Z][A-Za-z' -]*[A-Za-z?]", text):
        return False
    words = [x for x in text.split() if len(x) > 3]
    if not words or sum(x[0].isupper() for x in words) < 0.6 * len(words):
        return False
    idx = page.lines.index(ln)
    if idx + 1 >= len(page.lines):
        return False
    nxt = page.lines[idx + 1]
    return nxt.top - ln.bottom > 0.45 * m.pitch and nxt.left - m.margin < 150


def index_line(w: Writer, page: Page, ln: Line) -> None:
    """Index entries: main entries at a column's left edge, subentries one step in,
    wrapped lines two steps in. djvutxt gives the columns one after another."""
    if not hasattr(w, 'column_left') or ln.top < getattr(w, 'last_top', 0) - 500 or abs(ln.left - w.column_left) > 600:
        w.column_left = min(x.left for x in page.lines if abs(x.left - ln.left) < 120 and x.top >= ln.top - 50)
    w.last_top = ln.top
    step = round((ln.left - w.column_left) / 47)
    text = fix_ocr(ln.text.strip())
    if step >= 2 and w.out and w.out[-1].lstrip().startswith('- '):
        prev = w.out[-1]
        w.out[-1] = heal(prev, text, w.vocab) if prev.endswith('-') else f'{prev} {text}'
        return
    w.out.append(('  ' if step >= 1 else '') + '- ' + text)


# ---------------------------------------------------------------------------
# Files
# ---------------------------------------------------------------------------


@dataclass
class OutFile:
    title: str
    first: int  # DjVu pages [first, last]
    last: int
    sections: list[Entry]
    mode: str = 'text'
    name: str = ''
    note: str = ''


def plan_files(entries: list[Entry], pages: list[Page], contents: list[Page], offsets: tuple[int, int]) -> list[OutFile]:
    tops = [e for e in entries if e.kind != 'section']
    files: list[OutFile] = []
    first_top = to_djvu(tops[0].book_page, offsets)
    files.append(OutFile('Front Matter', 1, first_top - 1, [], 'plain', note='cover, title page, copyright and dedication'))
    for i, e in enumerate(tops):
        start = to_djvu(e.book_page, offsets)
        nxt = to_djvu(tops[i + 1].book_page, offsets) if i + 1 < len(tops) else pages[-1].number + 1
        sections = [s for s in entries[entries.index(e) + 1 : entries.index(tops[i + 1]) if i + 1 < len(tops) else None]]
        title = HEADING_FIXES.get(e.title, e.title)
        e.title = title
        mode = 'plain' if e.kind == 'part' else {'References': 'references', 'Index': 'index'}.get(e.title, 'text')
        files.append(OutFile(e.heading, start, nxt - 1, sections, mode))
        if e.title == 'Preface':  # the Contents pages follow the Preface but are not in it
            c0 = contents[0].number
            files[-1].last = c0 - 1
            files.append(OutFile('Contents', c0, contents[-1].number, [], 'contents'))
    return files


def anchor(heading: str) -> str:
    """The id GitHub and VS Code give a heading: lower case, punctuation dropped, spaces to hyphens."""
    return re.sub(r'[^\w\- ]', '', heading.lower()).replace(' ', '-')


def render_contents(entries: list[Entry], files: list[OutFile], offsets: tuple[int, int]) -> str:
    """The table of contents as parsed (the same data that drives the split), linked.
    A page number the OCR lost is filled in from where the heading was found."""
    owner = {}
    for f in files:
        for s in f.sections:
            owner[id(s)] = f
    out = ['# Contents', '']
    for e in entries:
        page = e.book_page or (str(e.djvu_page - offsets[0]) if e.djvu_page and e.line else '?')
        if e.kind == 'section':
            f = owner.get(id(e))
            title = fix_ocr(e.heading)
            out.append(f'  - [{title}]({f.name}#{anchor(title)}) — {page}' if f else f'  - {title} — {page}')
        else:
            f = next((f for f in files if f.title == e.heading), None)
            out.append(f'- [{e.heading}]({f.name}) — {page}' if f else f'- {e.heading} — {page}')
    return '\n'.join(out) + '\n'


def convert(raw: Path, out: Path, source: str) -> None:
    pages = load_pages(raw)
    for p in pages:
        strip_furniture(p)
    offsets = page_offsets(pages)
    # The offset is constant, so it numbers every arabic page: also those printed without
    # a number (chapter openings, the Index) and those whose number the OCR misread.
    for p in pages:
        if p.number - offsets[0] >= 1:
            p.label = str(p.number - offsets[0])
    contents = find_contents(pages)
    entries = parse_contents(contents)
    # The Index runs in columns of text, which must stay one after another.
    index_page = next((to_djvu(e.book_page, offsets) for e in entries if e.title == 'Index'), None) or len(pages) + 1
    for p in pages:
        if p.number < index_page:
            merge_rows(p)
    metric_cache = {}

    def margin_of(page: Page) -> int:
        if page.number not in metric_cache:
            metric_cache[page.number] = metrics(page).margin
        return metric_cache[page.number]

    locate_headings(entries, pages, offsets, margin_of)
    files = plan_files(entries, pages, contents, offsets)
    vocab = build_vocabulary(pages)
    by_number = {p.number: p for p in pages}
    out.mkdir(parents=True, exist_ok=True)
    for n, f in enumerate(files):
        f.name = f'{n:02d}-{slug(f.title)}.md'
    for f in files:
        if f.mode == 'contents':
            (out / f.name).write_text(render_contents(entries, files, offsets), encoding='utf-8')
            continue
        w = Writer(vocab, 3 if f.sections else 2)
        w.out += ['# ' + f.title, '']
        located = collections.defaultdict(dict)
        for s in f.sections:
            if s.line:
                located[s.line[0]][s.line[1]] = s
        for pno in range(f.first, f.last + 1):
            page = by_number[pno]
            if page.lines:
                convert_page(w, page, located[pno], pno == f.first, pno == f.last, f.mode)
        (out / f.name).write_text(w.text(), encoding='utf-8')
    missing = [f'{s.heading} (djvu page {s.line[0] if s.line else "?"})' for f in files for s in f.sections if s.placed or not s.line]
    write_readme(out, files, offsets, source, missing)
    for f in files:
        print(f'{f.name}: djvu {f.first}-{f.last}')
    for h in missing:
        print(f'heading placed by layout (not in the OCR text): {h}')


def write_readme(out: Path, files: list[OutFile], offsets: tuple[int, int], source: str, missing: list[str]) -> None:
    lines = [
        '# Functional Programming: Practice and Theory',
        '',
        '- **Author:** Bruce J. MacLennan',
        '- **Publisher:** Addison-Wesley, Reading, Massachusetts, 1990',
        f'- **Source:** `{source}` (DjVu, its own OCR text layer)',
        f'- **Page numbers:** DjVu page = printed page + {offsets[0]} (arabic), printed roman page + {offsets[1]} (front matter).',
        '',
        'Personal reference copy, converted automatically: the OCR errors of the source remain.',
        'Each file marks where a page starts with `<!-- page P (djvu N) -->`; figures are',
        'not reproduced and appear as `> [Figura en la página N del DjVu, p. P del libro]`',
        '(with the caption when the figure has one; an uncaptioned picture is found as a tall',
        'blank gap on the page). Footnotes follow the paragraph they interrupt, as',
        '`> <sup>N</sup> text`. Displayed formulas and programs are fenced as `text` or `lisp`.',
        '',
        '## Known defects',
        '',
        '- OCR errors of the source text layer remain (e.g. `x` for `×`, `£` for `E`, `O` or `<D`',
        '  for `Φ`, `I` for `|`); only digits misread inside equation, section, exercise and',
        '  figure numbers (`(l.l)` -> `(1.1)`) are corrected.',
        '- Mathematical displays (subscripts, summations, case braces, trees) are garbled by the',
        '  OCR; a display set flush with the margin is not fenced.',
        '- Words broken at a line end keep their hyphen only when the book prints that compound',
        '  elsewhere, or both halves are words and the joined form is not; an em dash the OCR',
        '  read as a hyphen can be taken for a compound (`that-the`).',
        '- Tables (Appendix C, Index of Notation) are rebuilt row by row from word positions; rows',
        '  whose cells span several lines may not line up exactly.',
        '',
        '## Files',
        '',
        '| File | Title | DjVu pages |',
        '|---|---|---|',
    ]
    for f in files:
        lines.append(f'| [{f.name}]({f.name}) | {f.title}{" (" + f.note + ")" if f.note else ""} | {f.first}–{f.last} |')
    if missing:
        lines += ['', 'Section headings missing from the OCR text layer; the converter placed them by layout', '(at the tallest gap of their page, or at its top), so check them against the page:', '']
        lines += [f'- {h}' for h in missing]
    lines += [
        '',
        '## Regenerating',
        '',
        'From the repository root, in Git Bash:',
        '',
        '```sh',
        'docker build -t curso-de-scheme/djvu-extract tools/djvu-extract',
        'MSYS_NO_PATHCONV=1 docker run --rm -v "$(pwd -W):/work" curso-de-scheme/djvu-extract \\',
        f'    sh tools/djvu-extract/extract.sh "libros/{source}" libros/{out.name}/.crudo',
        f'uv run --group libros tools/djvu2md.py libros/{out.name}/.crudo libros/{out.name} --source "{source}"',
        '```',
    ]
    (out / 'README.md').write_text('\n'.join(lines) + '\n', encoding='utf-8')


def dump(raw: Path, spec: str) -> None:
    wanted = set()
    for part in spec.split(','):
        a, _, b = part.partition('-')
        wanted.update(range(int(a), int(b or a) + 1))
    for p in load_pages(raw):
        if p.number in wanted:
            print(f'=== page {p.number} ({p.width}x{p.height})')
            for ln in p.lines:
                print(f'{ln.left:5d} {ln.top:5d} {ln.right:5d} h{ln.height:4d} | {ln.text}')


def main() -> None:
    sys.stdout.reconfigure(encoding='utf-8')
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('raw', type=Path, help='the .crudo directory written by extract.sh')
    ap.add_argument('out', type=Path, nargs='?', help='output directory')
    ap.add_argument('--source', default='book.djvu', help='source file name, for the README')
    ap.add_argument('--dump', help='print the parsed lines of these pages (e.g. 16-18,30) and exit')
    args = ap.parse_args()
    if args.dump:
        dump(args.raw, args.dump)
    elif args.out:
        convert(args.raw, args.out, args.source)
    else:
        ap.error('give an output directory, or --dump')


if __name__ == '__main__':
    main()
