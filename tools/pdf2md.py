"""Convert a PDF book with a text layer into one Markdown file per chapter.

Usage (from the repository root, through the project's uv venv):

    uv run --group libros tools/pdf2md.py tools/pdf-profiles/<book>.toml

The profile (a small TOML file) holds everything that is particular to one book: the
source PDF and output folder under libros/, the files to write with their PDF page
ranges and page layout, the roles of the fonts (code, footnotes, boxes, headings), the
layout thresholds, and a few systematic misreadings to fix. This script holds the
generic part:

- pypdf reads every text fragment with its font, size and position, after a few
  in-memory repairs of what it misreads (a font embedded twice, a word space taken
  from the wrong glyph, letter-spaced strings, Type 3 glyph names); a font's role may
  depend on its size (`Optima@9`), and symbol fonts get a character map;
- fragments are grouped into lines by baseline, and lines into columns by x;
- the running heads and feet are dropped; fragments in a code font become `inline
  code`, and runs of lines that are all code become fences, indented by x position,
  in Scheme unless a profile pattern names another language;
- six page layouts: `prose` (one column of paragraphs), `columns` (two columns of
  prose read one after the other), `index` (two columns of entries), `entries` (one
  column of entries with a hanging indent), `dialogue` (a question on the left and its
  answer on the right, as in The Little Schemer: each column is cut into blocks at
  its vertical gaps, a question block is paired with the answer block whose top is
  level with it, and each pair is written as a numbered `**Q c.n**` / `**A c.n**`
  couple), and `textbook` (a conventional textbook such as Concrete Abstractions:
  paragraphs cut at indented first lines, bold `a.` labels and short lines; headings;
  `**Exercise N.M**` lines, counted and checked for gaps; sidebars as block quotes;
  figure captions; two-column lists; the computer's responses marked inside fences);
- boxes set across both columns (commandments, laws) become block quotes, and
  footnotes go after the frames of their page as `> <sup>N</sup> text`.

The output folder gets a README.md with the source, the licence the book states, the
file index with its PDF pages and frame or exercise counts, the profile's notes on
conventions and known defects, and the command that regenerates it.

`--fonts` lists every font of the PDF with its size, pages and samples, and
`--dump 17-18` prints the parsed lines of those pages with positions and fonts:
the profile's roles and thresholds were read from those two listings.

The books are in copyright: the output stays local (libros/ is git-ignored) and is
never published.
"""

from __future__ import annotations

import argparse
import collections
import re
import sys
import time
import tomllib
from dataclasses import dataclass, field
from pathlib import Path

import pypdf

REPO_ROOT = Path(__file__).resolve().parent.parent
BOOKS_DIR = REPO_ROOT / 'libros'

# ---------------------------------------------------------------------------
# Profile
# ---------------------------------------------------------------------------

LAYOUTS = ('prose', 'columns', 'index', 'dialogue', 'textbook', 'entries')
ROLES = (
    'code', 'blank', 'footnote', 'box_title', 'box_text', 'heading_1', 'heading_2', 'ignore',
    'output', 'label', 'caption', 'dropcap',
)
BLANK = ' ___ '  # a rule drawn for the reader to fill in
# The number that opens a footnote; the text layer reads a 1 as l or I now and then.
NOTE_MARK = re.compile(r'\s*([0-9lI]{1,2})\s*')


@dataclass
class Layout:
    footer_below: float = 0.0
    header_above: float = 10_000.0
    column_split: float = 0.0
    frame_gap: float = 25.0
    pair_tolerance: float = 6.0
    line_tolerance: float = 2.5
    code_char_width: float = 5.0
    paragraph_gap: float = 16.0
    # A page taller than this has its text moved down to line up with the others' tops
    # (a few pages of a book distilled at another paper size); zero leaves pages alone.
    page_height: float = 0.0
    # The rest is for the `textbook` layout; zero (or empty) leaves a feature off.
    margins: list[float] = field(default_factory=list)  # left margin of even and odd PDF pages
    paragraph_indent: float = 0.0  # first-line indent that starts a paragraph
    aside_indent: float = 0.0  # sidebars are set this far right of the margin
    aside_title: float = 0.0  # a level-2 heading this far right of the margin opens a sidebar
    code_char_em: float = 0.0  # advance of the code font in ems (indentation at any size)
    script_size: float = 0.0  # fragments this small are sub- or superscripts of a line
    table_column: float = 0.0  # a second column of a list starts at least this far right
    text_width: float = 0.0  # justified lines are this wide: a text line ending short of
    # 60 % of it ends its paragraph (the rows of a list set without labels)
    # Keep the word space around inline code: the one a code fragment opens with, and the
    # gap after it, measured with code_char_em (TeX moves there instead of setting a space).
    code_space: bool = False
    # Code lines carry their own indentation as leading spaces, which are kept, spaces
    # inside the line too (a web page captured to PDF sets every fragment at one x).
    code_spaces: bool = False
    # The text layer holds each word space as a fragment of its own (a browser's print to
    # PDF): keep them, so words are not run together; those at a line's ends go.
    keep_spaces: bool = False


@dataclass
class FileSpec:
    title: str
    slug: str
    pages: list[int]
    layout: str
    chapter: int | None = None
    note: str = ''
    headings: bool = False  # whether the heading fonts make headings in this file
    plain: bool = False  # every font but code is text (a contents page in heading fonts)
    name: str = ''  # NN-<slug>.md, set when the files are numbered
    # A file that starts or ends inside a page (a chapter that does not open a new page)
    # keeps its text from the first output line matching `start` and up to the first
    # line after it matching `end`; empty means the whole of its pages.
    start: str = ''
    end: str = ''


@dataclass
class Profile:
    path: Path
    title: str
    authors: str
    publisher: str
    source: str
    output: str
    target: str
    page_offset: int
    frame_label: str
    answer_label: str
    layout: Layout
    roles: dict[str, str]  # font name -> role
    fixes: list[tuple[re.Pattern[str], str, bool]]  # (pattern, replacement, in code only)
    files: list[FileSpec]
    page_layouts: dict[int, str]  # pages laid out unlike the rest of their file
    licence: str = ''  # what the book itself says about copying it, for the README
    readme: str = ''  # Markdown for the README: conventions and known defects
    exercise: re.Pattern[str] | None = None  # a heading that names a numbered exercise
    output_prefix: str = ''  # starts a line of the computer's response in a code fence
    aside_label: str = ''  # what the book calls its sidebars
    drop_lines: list[re.Pattern[str]] = field(default_factory=list)
    item: re.Pattern[str] | None = None  # a text line that matches opens a list item (textbook)
    charmap: dict[str, tuple[re.Pattern[str], dict[str, str]]] = field(default_factory=dict)
    languages: list[tuple[str, re.Pattern[str]]] = field(default_factory=list)  # code not in Scheme

    @property
    def pdf(self) -> Path:
        return BOOKS_DIR / self.source

    @property
    def out(self) -> Path:
        return BOOKS_DIR / self.output


def parse_pages(spec: str) -> list[int]:
    """'1,4-9,16' -> [1, 4, 5, 6, 7, 8, 9, 16]."""
    pages: list[int] = []
    for part in spec.split(','):
        first, _, last = part.strip().partition('-')
        pages.extend(range(int(first), int(last or first) + 1))
    return pages


def font_key(font: str) -> str:
    """'Optima@9' -> 'Optima@9.0': a role for one size of a font; a bare name covers
    every size that has no role of its own."""
    name, at, size = font.partition('@')
    return f'{name}@{float(size)}' if at else name


def load_profile(path: Path) -> Profile:
    data = tomllib.loads(path.read_text(encoding='utf-8'))
    roles: dict[str, str] = {}
    for role, fonts in data.get('fonts', {}).items():
        if role not in ROLES:
            raise SystemExit(f'{path}: unknown font role {role!r}; use one of {", ".join(ROLES)}')
        for font in map(font_key, fonts):
            # A font may be both code and footnote: the footnote role wins for whole
            # lines, and the code role still marks its fragments.
            roles.setdefault(font, role)
            if role == 'code':
                roles[font] = 'code'
    files = []
    for page, layout in data.get('page_layout', {}).items():
        if layout not in LAYOUTS:
            raise SystemExit(f'{path}: unknown layout {layout!r} for page {page}')
    for entry in data['file']:
        if entry['layout'] not in LAYOUTS:
            raise SystemExit(f'{path}: unknown layout {entry["layout"]!r} in {entry["title"]!r}')
        files.append(FileSpec(
            title=entry['title'], slug=entry['slug'], pages=parse_pages(entry['pages']),
            layout=entry['layout'], chapter=entry.get('chapter'), note=entry.get('note', ''),
            headings=entry.get('headings', data.get('headings', False)), plain=entry.get('plain', False),
            start=entry.get('start', ''), end=entry.get('end', ''),
        ))
    charmap = {}
    for font, table in data.get('charmap', {}).items():
        keys = sorted(table, key=len, reverse=True)
        charmap[font] = (re.compile('|'.join(map(re.escape, keys))), table)
    return Profile(
        path=path, title=data['title'], authors=data['authors'], publisher=data['publisher'],
        source=data['source'], output=data['output'], target=data['target'],
        page_offset=data.get('page_offset', 0),
        frame_label=data.get('frame_label', 'Q {chapter}.{n}'),
        answer_label=data.get('answer_label', 'A {chapter}.{n}'),
        layout=Layout(**data.get('layout', {})), roles=roles,
        fixes=[(re.compile(f['pattern']), f['replacement'], f.get('code', False)) for f in data.get('fix', [])],
        files=files,
        page_layouts={int(k): v for k, v in data.get('page_layout', {}).items()},
        licence=data.get('licence', ''),
        readme=data.get('readme', ''),
        exercise=re.compile(data['exercise']) if 'exercise' in data else None,
        output_prefix=data.get('output_prefix', ''),
        aside_label=data.get('aside_label', ''),
        drop_lines=[re.compile(p) for p in data.get('drop_lines', [])],
        item=re.compile(data['item']) if 'item' in data else None,
        charmap=charmap,
        languages=[(lang['name'], re.compile(lang['pattern'], re.M)) for lang in data.get('language', [])],
    )


# ---------------------------------------------------------------------------
# Reading the PDF
# ---------------------------------------------------------------------------


@dataclass
class Frag:
    x: float
    y: float  # baseline, measured upward from the bottom of the page
    size: float
    font: str
    text: str


@dataclass
class Line:
    frags: list[Frag] = field(default_factory=list)

    @property
    def x(self) -> float:
        return self.frags[0].x

    @property
    def y(self) -> float:
        return max(f.y for f in self.frags)

    @property
    def plain(self) -> str:
        return squeeze(''.join(f.text for f in self.frags))


def font_name(font_dict: object) -> str:
    """'/AAAAAA+Fd253476-Identity-H' -> 'Fd253476'; a Type 3 font, which has no name of
    its own, is 'Type3'."""
    if not hasattr(font_dict, 'get'):
        return '?'
    default = 'Type3' if font_dict.get('/Subtype') == '/Type3' else '?'
    base = str(font_dict.get('/BaseFont', default))
    base = base.lstrip('/').split('+')[-1]
    return base.removesuffix('-Identity-H')


FONT_FILES = ('/FontFile', '/FontFile2', '/FontFile3')
# A Type 3 glyph whose name is not a standard one comes out as '/' and its name; in
# such fonts the name is the character itself, or #XX for its code ('/1/./5', '/#23').
GLYPH_NAME = re.compile(r'/(#[0-9A-Fa-f]{2}|[^\s/#])')


def prepare_fonts(page: pypdf.PageObject) -> None:
    """Work around two ways pypdf misreads the fonts of some PDFs, in memory only.

    - It refuses a font descriptor that embeds the font twice (/FontFile and /FontFile3,
      as Acrobat Distiller 3 wrote some): the first is kept. Text extraction reads the
      encoding, not the font program, so nothing is lost.
    - It takes the width of code 32 as the word space even when the encoding puts another
      glyph there and has no /space at all (subsets re-encoded from 1): with a wide
      capital in that slot no space is ever inserted. Zeroing that width makes pypdf
      fall back to its default space width.
    """
    resources = page.get('/Resources')
    fonts = resources.get_object().get('/Font') if resources is not None else None
    if fonts is None:
        return
    for ref in fonts.get_object().values():
        font = ref.get_object()
        descriptor = font.get('/FontDescriptor')
        if descriptor is not None:
            descriptor = descriptor.get_object()
            for key in [k for k in FONT_FILES if k in descriptor][1:]:
                del descriptor[key]
        encoding = font.get('/Encoding')
        encoding = encoding.get_object() if encoding is not None else None
        if not hasattr(encoding, 'get') or '/Differences' not in encoding or '/Widths' not in font:
            continue
        names: dict[int, str] = {}
        code = 0
        for item in encoding['/Differences']:
            if isinstance(item, int):
                code = item
            else:
                names[code] = str(item)
                code += 1
        widths = font['/Widths'].get_object()
        slot = 32 - int(font.get('/FirstChar', 0))
        if names.get(32, '/space') != '/space' and '/space' not in names.values() and 0 <= slot < len(widths):
            widths[slot] = pypdf.generic.NumberObject(0)


LETTERSPACING = 0.1  # character spacing (Tc) from this many ems up spreads letters apart


def spread_letterspacing(page: pypdf.PageObject) -> None:
    """TeX (dvips) sets a few strings with a wide character spacing (Tc) that puts a word
    space after every letter, and cancels it with positive kerns where no space belongs:
    `0.52 Tc [(\\() 521 (+36) 521 (\\))] TJ` shows `(+ 3 6)`. pypdf ignores Tc when it
    looks for word spaces, so such strings are rewritten, in memory, as one string per
    character with the spacing as explicit offsets, and Tc 0: the glyphs land in the same
    places, and the gaps become visible. Only one-byte (simple) fonts are rewritten."""
    contents = page.get_contents()
    if contents is None or b'Tc' not in contents.get_data():
        return
    content = pypdf.generic.ContentStream(contents, page.pdf, 'bytes')  # as pypdf reads it
    fonts = page['/Resources'].get_object().get('/Font', {})
    fonts = fonts.get_object() if fonts else {}
    spacing = 0.0
    simple = True
    changed = False
    operations = []
    for operands, operator in content.operations:
        if operator == b'Tf':
            font = fonts.get(operands[0])
            simple = font is None or font.get_object().get('/Subtype') != '/Type0'
        elif operator == b'Tc':
            spacing = float(operands[0])
            if spacing >= LETTERSPACING and simple:
                operations.append(([pypdf.generic.FloatObject(0)], b'Tc'))
                changed = True
                continue
        elif operator in (b'TJ', b'Tj') and spacing >= LETTERSPACING and simple:
            items = operands[0] if operator == b'TJ' else [operands[0]]
            spread: list = []
            for item in items:
                if isinstance(item, bytes):
                    for byte in item:
                        spread += [pypdf.generic.ByteStringObject(bytes([byte])), pypdf.generic.FloatObject(-spacing * 1000)]
                elif spread and isinstance(spread[-1], pypdf.generic.FloatObject):
                    spread[-1] = pypdf.generic.FloatObject(float(spread[-1]) + float(item))
                else:
                    spread.append(pypdf.generic.FloatObject(float(item)))
            operations.append(([pypdf.generic.ArrayObject(spread)], b'TJ'))
            continue
        operations.append((operands, operator))
    if changed:
        content.operations = operations
        page[pypdf.generic.NameObject('/Contents')] = content  # a direct object, never written


def read_page(page: pypdf.PageObject, keep_spaces: bool = False) -> list[Frag]:
    frags: list[Frag] = []
    prepare_fonts(page)
    spread_letterspacing(page)

    def visit(text: str, cm: list[float], tm: list[float], font: object, size: float) -> None:
        if (not text.strip() and not (keep_spaces and text)) or not font:
            return
        x = tm[4] * cm[0] + tm[5] * cm[2] + cm[4]
        y = tm[4] * cm[1] + tm[5] * cm[3] + cm[5]
        name = font_name(font)
        if name == 'Type3' and '/ToUnicode' not in font:
            text = GLYPH_NAME.sub(lambda m: chr(int(m[1][1:], 16)) if m[1].startswith('#') else m[1], text)
        frags.append(Frag(x, y, round(size * tm[0] * cm[0], 1), name, text.replace('\n', ' ')))

    page.extract_text(visitor_text=visit)
    return frags


def squeeze(text: str) -> str:
    return re.sub(r'\s+', ' ', text).strip()


def group_lines(frags: list[Frag], tolerance: float) -> list[Line]:
    """Fragments that share a baseline (within the tolerance) form a line, left to right;
    lines come top to bottom."""
    lines: list[Line] = []
    for f in sorted(frags, key=lambda f: -f.y):
        for line in reversed(lines[-3:]):
            if abs(line.frags[0].y - f.y) <= tolerance:
                line.frags.append(f)
                break
        else:
            lines.append(Line([f]))
    for line in lines:
        line.frags.sort(key=lambda f: f.x)
    lines.sort(key=lambda ln: -ln.y)
    return lines


# ---------------------------------------------------------------------------
# Rendering text
# ---------------------------------------------------------------------------


class Renderer:
    """Turns lines into Markdown text, with the profile's font roles and fixes."""

    def __init__(self, profile: Profile):
        self.profile = profile
        self.roles = profile.roles
        # The text layer reuses a heading font for any glyph of the same shape, so the
        # heading roles count only in the files whose profile entry asks for them.
        self.headings = False
        self.plain = False  # FileSpec.plain
        # In a textbook, displayed code stands apart from the sentence: a single line all
        # in code is a display, not a word (one followed by text-font punctuation is the
        # sentence's last word), and a fence keeps its final punctuation.
        self.textbook = False

    def language(self, code: list[str]) -> str:
        """The fence's language: the first of the profile's languages with a line that
        matches its pattern, else Scheme."""
        for name, pattern in self.profile.languages:
            if any(pattern.search(line) for line in code):
                return name
        return 'scheme'

    def role(self, frag: Frag) -> str:
        role = self.roles.get(f'{frag.font}@{frag.size}') or self.roles.get(frag.font, 'text')
        if role in ('heading_1', 'heading_2') and not self.headings:
            return 'text'
        if self.plain and role not in ('code', 'output'):
            return 'text'
        return role

    def fix(self, text: str, code: bool = False) -> str:
        for pattern, replacement, code_only in self.profile.fixes:
            if code or not code_only:
                text = pattern.sub(replacement, text)
        return text

    def is_code(self, frag: Frag) -> bool:
        return self.role(frag) == 'code'

    def code_flags(self, line: Line) -> list[bool]:
        """Which fragments of the line are code. Besides the code fonts, the text layer
        now and then sets a code glyph in the text font: a fragment with no word of two
        letters that holds a bracket, or is one or two characters long, is code when a
        code fragment stands next to it."""
        flags = [self.is_code(f) or self.role(f) in ('blank', 'output') for f in line.frags]
        for i, f in enumerate(line.frags):
            t = f.text.strip()
            if flags[i] or re.search(r'[A-Za-z]{2}', t):
                continue
            if re.search(r'[(){}]', t) or len(t) <= 2:
                neighbours = flags[i - 1:i] + flags[i + 1:i + 2]
                if any(neighbours):
                    flags[i] = True
        return flags

    def all_code(self, line: Line) -> bool:
        """A line is code when every fragment that has a letter or digit is code (a stray
        comma or bracket in the text font does not count)."""
        flags = self.code_flags(line)
        words = [flag for f, flag in zip(line.frags, flags) if re.search(r'\w', f.text)]
        if not words:  # brackets and blanks only
            words = [flag for f, flag in zip(line.frags, flags) if f.text.strip()]
        if self.textbook and self.role(line.frags[-1]) == 'text' and line.frags[-1].text.strip() in (':', '.', ','):
            return False  # a name that ends a sentence, with the sentence's punctuation
        return bool(words) and all(words)

    def text_of(self, frag: Frag) -> str:
        return BLANK if self.role(frag) == 'blank' else frag.text

    def inline(self, line: Line) -> str:
        """The line as running text: runs of code fragments in backticks."""
        out: list[str] = []
        run: list[str] = []

        spaced = self.profile.layout.code_space

        def flush() -> None:
            if run:
                code = tidy_code(self.fix(''.join(run), code=True))
                code, tail = split_trailing_punctuation(code)
                if spaced:
                    # The text after the code brings its own space (Book.text_lines).
                    lead = ' ' if run[0][:1].isspace() else ''
                    out.append(f'{lead}`{code}`{tail}' if code else tail)
                elif code:
                    out.append(f'`{code}`{tail} ')
                elif tail:
                    out.append(tail + ' ')
                run.clear()

        for f, flag in zip(line.frags, self.code_flags(line)):
            if flag and (run or re.search(r'\S', f.text)):
                run.append(self.text_of(f))
            else:
                flush()
                if self.role(f) == 'label' and f.text.strip():
                    out.append(f' **{self.fix(f.text.strip())}** ')
                else:
                    out.append(self.fix(f.text))
        flush()
        return squeeze(''.join(out))

    def code_lines(self, lines: list[Line]) -> list[str]:
        """Lines of a code block, indented by their x relative to the block's left edge."""
        left = min(ln.x for ln in lines)
        lay = self.profile.layout
        cw = lay.code_char_width
        sizes = [f.size for ln in lines for f in ln.frags if f.size > 0 and self.is_code(f)]
        if lay.code_char_em and sizes:
            cw = lay.code_char_em * max(sizes)
        out = []
        for n, ln in enumerate(lines):
            indent = max(0, round((ln.x - left) / cw))
            if n == 0 and indent > 8:
                indent = 0  # a list opened at the end of a line of text
            text = tidy_code(self.fix(squeeze(''.join(self.text_of(f) for f in ln.frags)), code=True))
            if lay.code_spaces:
                raw = ''.join(self.text_of(f) for f in ln.frags).rstrip().replace('\xa0', ' ')
                indent, text = len(raw) - len(raw.lstrip(' ')), self.fix(raw.lstrip(' '), code=True)
            if all(self.role(f) == 'output' for f in ln.frags):
                # The computer's response; a column of dots is one vertical ellipsis.
                if text == '.' and out and out[-1].endswith(('.', '⋮')) and out[-1].lstrip().startswith(self.profile.output_prefix):
                    out[-1] = out[-1][:-1] + '⋮'
                    continue
                text = self.profile.output_prefix + text
            out.append(' ' * indent + text)
        if out and not self.textbook:
            out[-1] = split_trailing_punctuation(out[-1])[0] or out[-1]
        return out

    def continues_code(self, line: Line) -> bool:
        """Inside an open list, a line that has some code, a bracket at either end, or
        at most two words is the list's next line, misread in the text font."""
        text = line.plain
        return (any(self.code_flags(line)) or text.startswith('(') or text.endswith(')')
                or len(text.split()) <= 2)

    def split_open_code(self, line: Line) -> tuple[Line, Line | None]:
        """Split off the code run that ends the line when it leaves a bracket open."""
        flags = self.code_flags(line)
        start = len(flags)
        while start > 0 and flags[start - 1]:
            start -= 1
        if start == len(flags) or start == 0:
            return line, None
        run = Line(line.frags[start:])
        if bracket_depth(run.plain) <= 0 or not run.plain.startswith('('):
            return line, None
        return Line(line.frags[:start]), run

    def block(self, lines: list[Line], para_gap: float | None = None, starts: frozenset[int] = frozenset()) -> list[str]:
        """Markdown for a run of lines in one column: paragraphs of text, and code
        fences for runs of whole code lines (a single code word stays inline). A text
        line whose index is in `starts` opens a paragraph (an indented first line)."""
        out: list[str] = []
        para: list[str] = []
        code: list[Line] = []

        def flush_para() -> None:
            if para:
                out.append(join_lines(para))
                out.append('')
                para.clear()

        def flush_code() -> None:
            if not code:
                return
            text = [ln.plain for ln in code]
            if len(code) == 1 and '(' not in text[0] and ')' not in text[0] and self.all_code(code[0])                     and (not self.textbook or any(self.role(f) == 'text' and f.text.strip() for f in code[0].frags)):
                para.append(self.inline(code[0]))
            else:
                flush_para()
                body = self.code_lines(code)
                out.extend(['```' + self.language(body), *body, '```', ''])
            code.clear()

        flags = [self.all_code(ln) for ln in lines]
        # A line set wholly in the text font but opening with a bracket, between two code
        # lines, is code the text layer misread (a lone `(cond`).
        for i in range(1, len(lines) - 1):
            if not flags[i] and flags[i - 1] and flags[i + 1] and lines[i].plain.startswith('('):
                flags[i] = True
        previous: Line | None = None
        depth = 0  # brackets left open by the code lines gathered so far
        for i, (ln, is_code) in enumerate(zip(lines, flags)):
            gap = previous.y - ln.y if previous else 0.0
            if not is_code and code and depth > 0 and self.continues_code(ln):
                is_code = True
            if is_code:
                if code and para_gap and gap > para_gap * 1.6 and depth <= 0:
                    flush_code()
                code.append(ln)
                depth += bracket_depth(ln.plain)
                previous = ln
                continue
            flush_code()
            depth = 0
            if previous is not None and ((para_gap and gap > para_gap) or i in starts):
                flush_para()
            head, tail = self.split_open_code(ln)
            if tail and i + 1 < len(lines) and flags[i + 1]:
                # Text that ends by opening a list continued on the next lines: the list
                # goes to the code block, the text stays in the paragraph.
                if head.frags:
                    para.append(self.inline(head))
                code.append(tail)
                depth = bracket_depth(tail.plain)
            else:
                para.append(self.inline(ln))
            previous = ln
        flush_code()
        flush_para()
        while out and out[-1] == '':
            out.pop()
        return out


def bracket_depth(text: str) -> int:
    return text.count('(') + text.count('{') - text.count(')') - text.count('}')


def tidy_code(code: str) -> str:
    """ClearScan puts a space after an opening and before a closing parenthesis now and
    then; Scheme does not care, so they go."""
    code = squeeze(code)
    code = re.sub(r'\(\s+', '(', code)
    code = re.sub(r'\s+\)', ')', code)
    return code


def split_trailing_punctuation(code: str) -> tuple[str, str]:
    """'(lat? l).' -> ('(lat? l)', '.'): the sentence's punctuation, not the code's.
    A trailing '?' or '!' belongs to a name; '...' is kept."""
    m = re.fullmatch(r'(.*?[^.,;:\s])\s*([.,;:]?)', code)
    if not m or code.endswith('...'):
        return code, ''
    return m.group(1), m.group(2)


def join_lines(parts: list[str]) -> str:
    """Join the lines of a paragraph, healing words hyphenated at a line end."""
    text = ''
    for part in parts:
        if not part:
            continue
        if text.endswith('`') and part.startswith('`') and bracket_depth(text) > 0:
            text = text[:-1] + ' ' + part[1:]  # one list set over two lines
        elif re.search(r'[a-z]-$', text) and re.match(r'[a-z]', part):
            text = text[:-1] + part
        else:
            text = f'{text} {part}' if text else part
    return text


# ---------------------------------------------------------------------------
# Pages
# ---------------------------------------------------------------------------


@dataclass
class PageParts:
    """The pieces of one page, before layout: boxes and footnotes are taken out of the
    columns, each with the y of its first line so that it can be placed."""

    number: int  # 1-based PDF page
    left: list[Line]
    right: list[Line]
    boxes: list[tuple[float, list[Line]]]
    footnotes: list[Line]
    left_headings: list[tuple[float, int, str]]  # (y, level, text)
    right_headings: list[tuple[float, int, str]]

    @property
    def headings(self) -> list[tuple[float, int, str]]:
        return self.left_headings + self.right_headings


class Book:
    def __init__(self, profile: Profile):
        self.profile = profile
        self.render = Renderer(profile)
        self.reader = pypdf.PdfReader(profile.pdf)
        self.problems: list[str] = []

    def frags(self, number: int) -> list[Frag]:
        page = self.reader.pages[number - 1]
        frags = read_page(page, self.profile.layout.keep_spaces)
        height = self.profile.layout.page_height
        if height and float(page.mediabox.height) != height:
            for f in frags:
                f.y -= float(page.mediabox.height) - height
        for f in frags:
            if f.font in self.profile.charmap:
                pattern, table = self.profile.charmap[f.font]
                f.text = pattern.sub(lambda m: table[m[0]], f.text)
        return frags

    def text_lines(self, number: int) -> list[Line]:
        """The lines of a one-column page between its running head and foot, for the
        `textbook` and `entries` layouts: a drop cap joins the line it starts, sub- and
        superscripts join the line they belong to, and the profile's drop_lines go."""
        lay = self.profile.layout
        role = self.render.role
        frags = [f for f in self.frags(number) if lay.footer_below < f.y < lay.header_above and role(f) != 'ignore']
        caps = [f for f in frags if role(f) == 'dropcap']
        scripts = [f for f in frags if 0 < f.size <= lay.script_size and role(f) != 'dropcap']
        aside = {id(f) for f in caps + scripts}
        lines = group_lines([f for f in frags if id(f) not in aside], lay.line_tolerance)
        for f in scripts:
            near = [ln for ln in lines if abs(ln.frags[0].y - f.y) <= lay.script_size]
            if near:
                ln = min(near, key=lambda ln: abs(ln.frags[0].y - f.y))
                ln.frags.append(f)
                ln.frags.sort(key=lambda g: g.x)
            else:
                lines.append(Line([f]))
        for cap in caps:
            # The first line to the right of the capital, level with its top.
            for ln in sorted(lines, key=lambda ln: -ln.y):
                if ln.x > cap.x and cap.y <= ln.y <= cap.y + cap.size:
                    first = ln.frags[0]
                    ln.frags.insert(0, Frag(first.x - 0.1, first.y, first.size, first.font, cap.text.strip()))
                    break
        lines.sort(key=lambda ln: -ln.y)
        if lay.keep_spaces:
            lines = [ln for ln in lines if any(f.text.strip() for f in ln.frags)]
            for ln in lines:
                while len(ln.frags) > 1 and not ln.frags[0].text.strip():
                    ln.frags.pop(0)
                while len(ln.frags) > 1 and not ln.frags[-1].text.strip():
                    ln.frags.pop()
        if lay.code_space and lay.code_char_em:
            for ln in lines:
                for a, b in zip(ln.frags, ln.frags[1:]):
                    if role(a) != 'code' or b.text[:1].isspace():
                        continue
                    end = a.x + len(a.text.strip()) * lay.code_char_em * a.size
                    if b.x - end > 0.25 * lay.code_char_em * a.size:
                        b.text = ' ' + b.text
        return [ln for ln in lines if not any(p.search(ln.plain) for p in self.profile.drop_lines)]

    def parts(self, number: int, split: bool = True) -> PageParts:
        lay = self.profile.layout
        role = self.render.role
        frags = [
            f for f in self.frags(number)
            if lay.footer_below < f.y < lay.header_above and role(f) != 'ignore'
        ]
        rows = group_lines(frags, lay.line_tolerance)
        boxes: list[tuple[float, list[Line]]] = []
        rest: list[Frag] = []
        box: list[Line] = []
        for row in rows:
            roles = {role(f) for f in row.frags}
            if roles & {'box_title', 'box_text'}:
                if box and ('box_title' in roles and 'box_title' not in {role(f) for f in box[-1].frags}):
                    boxes.append((box[0].y, box))
                    box = []
                box.append(row)
                continue
            if box:
                boxes.append((box[0].y, box))
                box = []
            rest.extend(row.frags)
        if box:
            boxes.append((box[0].y, box))
        cut = lay.column_split if split else float('inf')
        left = [f for f in rest if f.x < cut]
        right = [f for f in rest if f.x >= cut]
        columns = []
        headings: list[list[tuple[float, int, str]]] = []
        footnotes: list[Line] = []
        for side in (left, right):
            lines = []
            headings.append([])
            for ln in group_lines(side, lay.line_tolerance):
                kinds = {role(f) for f in ln.frags if not re.fullmatch(r'\s*\d+\s*', f.text)}
                if kinds and kinds <= {'heading_1', 'heading_2'}:
                    level = 1 if 'heading_1' in kinds else 2
                    headings[-1].append((ln.y, level, self.render.fix(ln.plain)))
                elif self.is_footnote(ln, footnotes):
                    footnotes.append(ln)
                else:
                    lines.append(ln)
            columns.append(lines)
        return PageParts(number, columns[0], columns[1], boxes, footnotes, headings[0], headings[1])

    def is_footnote(self, ln: Line, footnotes: list[Line]) -> bool:
        """A footnote line has only footnote fonts, but for its leading number."""
        body = ln.frags[1:] if NOTE_MARK.fullmatch(ln.frags[0].text) else ln.frags
        if not body:
            return False
        return all(self.render.role(f) == 'footnote' or (
            f.font in self.profile.roles and self.profile.roles[f.font] == 'code' and f.size < 7.5
        ) for f in body)

    # -- footnotes ---------------------------------------------------------

    def render_footnotes(self, lines: list[Line]) -> tuple[list[str], list[str]]:
        """Footnotes as block quotes, and their numbers (to mark the calls)."""
        notes: list[list[Line]] = []
        numbers: list[str] = []
        for ln in lines:
            mark = NOTE_MARK.fullmatch(ln.frags[0].text)
            if mark and len(ln.frags) > 1:
                notes.append([Line(ln.frags[1:])])
                numbers.append(mark.group(1).replace('l', '1').replace('I', '1'))
            elif notes:
                notes[-1].append(ln)
            else:
                notes.append([ln])
                numbers.append('')
        out: list[str] = []
        for number, note in zip(numbers, notes):
            body = self.render.block(note)
            mark = f'<sup>{number}</sup> ' if number else ''
            out.append('')
            first = True
            for text in body:
                out.append(f'> {mark if first else ""}{text}'.rstrip())
                first = False
        return out, [n for n in numbers if n]

    # -- boxes ---------------------------------------------------------------

    def render_box(self, lines: list[Line]) -> list[str]:
        role = self.render.role
        title = [ln for ln in lines if any(role(f) == 'box_title' for f in ln.frags)]
        text = [ln for ln in lines if ln not in title]
        out = ['']
        if title:
            out.append('> **' + ' '.join(self.render.inline(ln) for ln in title) + '**')
            out.append('>')
        out.append('> ' + join_lines([self.render.inline(ln) for ln in text]))
        return out


def mark_calls(block: list[str], numbers: list[str]) -> list[str]:
    """A footnote call is set as a digit glued to the word or list before it ('atom1',
    '(atom)1'); in running text it becomes <sup>N</sup> after the backticks. Code fences
    are left alone, so a call inside one stays a digit."""
    out = []
    fenced = False
    for text in block:
        if text.startswith('```'):
            fenced = not fenced
        elif not fenced:
            for n in numbers:
                text = re.sub(rf'([A-Za-z)]){n}(`?)(?=[\s,.;:]|$)',
                              lambda m: f'{m.group(1)}{m.group(2)}<sup>{m.string[m.end(1):m.start(2)]}</sup>',
                              text, count=1)
        out.append(text)
    return out


# ---------------------------------------------------------------------------
# Layouts
# ---------------------------------------------------------------------------


@dataclass
class Frame:
    top: float
    question: list[Line] = field(default_factory=list)
    answer: list[Line] = field(default_factory=list)


PAGE_MARK = re.compile(r'<!-- (pdf )?page .* -->')


def cut(text: str, spec: FileSpec) -> str:
    """The part of a file's text between its `start` and `end` lines (FileSpec), under the
    file's title and the marker of the page where that part begins."""
    lines = text.split('\n')
    begin, stop = 1, len(lines)
    if spec.start:
        found = [i for i, ln in enumerate(lines) if i > 0 and re.search(spec.start, ln)]
        if not found:
            raise SystemExit(f'{spec.title}: no line matches start {spec.start!r}')
        begin = found[0]
    if spec.end:
        found = [i for i, ln in enumerate(lines) if i > begin and re.search(spec.end, ln)]
        if not found:
            raise SystemExit(f'{spec.title}: no line matches end {spec.end!r}')
        stop = found[0]
    marks = [ln for ln in lines[1:begin] if PAGE_MARK.fullmatch(ln)]
    kept = lines[begin:stop]
    while kept and (kept[-1] == '' or PAGE_MARK.fullmatch(kept[-1])):
        kept.pop()  # the marker of a page whose text all belongs to the next file
    head = [lines[0], ''] + ([marks[-1], ''] if marks and begin > 1 else [])
    return '\n'.join(head + kept)


def blocks(lines: list[Line], gap: float) -> list[list[Line]]:
    out: list[list[Line]] = []
    for ln in lines:
        if out and out[-1][-1].y - ln.y <= gap:
            out[-1].append(ln)
        else:
            out.append([ln])
    return out


class Writer:
    def __init__(self, book: Book, spec: FileSpec):
        self.book = book
        self.spec = spec
        self.out: list[str] = [f'# {spec.title}', '']
        self.frames = 0
        self.joined: list[int] = []  # pages where a block was joined to the frame above
        self.exercises: list[str] = []  # the exercise headings, in order
        self.aside = False  # inside a sidebar (it may run on to the next page)
        self.aside_title = ''  # a sidebar title waiting for the sidebar's first lines
        self.item = False  # the main text is inside a labelled item (it may run on too)

    def page_mark(self, number: int) -> None:
        printed = number - self.book.profile.page_offset
        label = f'page {printed} (pdf {number})' if printed >= 1 else f'pdf page {number}'
        self.out += [f'<!-- {label} -->', '']

    def emit(self, lines: list[str]) -> None:
        self.out.extend(lines)
        if self.out and self.out[-1] != '':
            self.out.append('')

    def text(self) -> str:
        text = '\n'.join(self.out)
        text = re.sub(r'\n{3,}', '\n\n', text)
        if self.spec.start or self.spec.end:
            text = cut(text, self.spec)
        return text.strip() + '\n'

    # -- one page ------------------------------------------------------------

    def page(self, number: int) -> None:
        layout = self.book.profile.page_layouts.get(number, self.spec.layout)
        self.book.render.headings = self.spec.headings
        self.book.render.plain = self.spec.plain
        self.book.render.textbook = layout in ('textbook', 'entries')
        if layout in ('textbook', 'entries'):
            self.textbook(number, layout)
            return
        parts = self.book.parts(number, split=layout != 'prose')
        if not (parts.left or parts.right or parts.boxes or parts.headings):
            return
        self.page_mark(number)
        footnotes, calls = self.book.render_footnotes(parts.footnotes)
        if layout == 'dialogue':
            self.dialogue(parts, calls)
        else:
            gap = self.book.profile.layout.paragraph_gap
            boxes = [(y, self.book.render_box(box)) for y, box in parts.boxes]
            if layout == 'prose':
                lines = sorted(parts.left + parts.right, key=lambda ln: -ln.y)
                columns = [self.prose_items(lines, gap) + heading_items(parts.headings) + boxes]
            else:
                # Two columns, each in its own order, the left one first; a heading
                # goes with the column it stands in.
                columns = [
                    self.column_items(parts.left, gap, layout) + heading_items(parts.left_headings),
                    self.column_items(parts.right, gap, layout) + heading_items(parts.right_headings) + boxes,
                ]
            for items in columns:
                for _, md in sorted(items, key=lambda it: -it[0]):
                    self.emit(md)
        if footnotes:
            self.emit(footnotes)

    def prose_items(self, lines: list[Line], gap: float) -> list[tuple[float, list[str]]]:
        """Paragraph groups with the y of their first line, so headings can be placed."""
        items = []
        for group in blocks(lines, gap * 2.2):
            items.append((group[0].y, self.book.render.block(group, gap)))
        return items

    def column_items(self, lines: list[Line], gap: float, layout: str) -> list[tuple[float, list[str]]]:
        if layout == 'index':
            return [(lines[0].y, self.index_entries(lines))] if lines else []
        return self.prose_items(lines, gap)

    def index_entries(self, lines: list[Line]) -> list[str]:
        """One bullet per entry; a line indented past the column's left edge continues
        the entry above it."""
        if not lines:
            return []
        left = min(ln.x for ln in lines)
        entries: list[str] = []
        for ln in lines:
            text = self.book.render.inline(ln)
            if entries and ln.x > left + 6 and self.book.render.textbook:
                entries[-1] = join_lines([entries[-1], text])  # heals a word broken at the line end
            elif entries and ln.x > left + 6:
                entries[-1] += ' ' + text
            else:
                entries.append(text)
        return [f'- {e}' for e in entries]

    # -- textbook ------------------------------------------------------------

    def textbook(self, number: int, layout: str) -> None:
        """One column of a conventional textbook, read top to bottom: headings, figure
        captions, and runs of body text cut into paragraphs by first-line indent. A
        sidebar (a title set right of the margin, its text indented) becomes a block quote;
        a heading that names an exercise becomes a bold `**Exercise N.M**` line."""
        lines = self.book.text_lines(number)
        if not lines:
            return
        self.page_mark(number)
        if layout == 'entries':
            self.emit(self.index_entries(lines))
            return
        lay = self.book.profile.layout
        margin = lay.margins[number % 2] if lay.margins else min(ln.x for ln in lines)
        run: list[Line] = []

        def flush() -> None:
            if run:
                self.body(run, margin)
                run.clear()

        i = 0
        while i < len(lines):
            ln = lines[i]
            heading = self.heading(ln)
            if heading:
                flush()
                self.place_heading(ln, *heading, margin)
                i += 1
                continue
            if self.book.render.role(ln.frags[0]) == 'caption':
                flush()
                caption = [ln]
                while i + 1 < len(lines) and caption[-1].y - lines[i + 1].y <= lay.paragraph_gap \
                        and all(0 < f.size <= ln.frags[0].size + 0.1 for f in lines[i + 1].frags):
                    i += 1
                    caption.append(lines[i])
                self.emit(self.caption(caption))
                i += 1
                continue
            if self.aside and not self.in_aside(ln, margin):
                flush()
                self.aside = False
            run.append(ln)
            i += 1
        flush()

    def heading(self, ln: Line) -> tuple[int, str] | None:
        role = self.book.render.role
        kinds = {role(f) for f in ln.frags if not re.fullmatch(r'\s*\d+\s*', f.text)}
        if kinds and kinds <= {'heading_1', 'heading_2'}:
            return (1 if 'heading_1' in kinds else 2), self.book.render.fix(ln.plain)
        return None

    def place_heading(self, ln: Line, level: int, text: str, margin: float) -> None:
        profile = self.book.profile
        lay = profile.layout
        if self.aside_title:  # a sidebar title with no text under it on its page
            self.emit([f'> **{self.aside_title}**'])
            self.aside_title = ''
        if profile.exercise and profile.exercise.fullmatch(text):
            self.aside = self.item = False
            self.exercises.append(text)
            self.emit([f'**{text}**'])
        elif lay.aside_indent and level == 2 and ln.x >= margin + lay.aside_title:
            self.aside = True
            label = profile.aside_label
            self.aside_title = f'{label}: {text}' if label else text
        else:
            self.aside = self.item = False
            self.emit(['#' * (level + 1) + ' ' + text])

    def in_aside(self, ln: Line, margin: float) -> bool:
        """A sidebar's text lines start at its own margin or paragraph indent, and its
        code anywhere right of its margin; the main text's lines start elsewhere."""
        lay = self.book.profile.layout
        base = margin + lay.aside_indent
        if self.book.render.all_code(ln):
            return ln.x >= base - 2
        return any(abs(ln.x - x) <= 2 for x in (base, base + lay.paragraph_indent))

    def body(self, lines: list[Line], margin: float) -> None:
        render = self.book.render
        lay = self.book.profile.layout
        base = margin + (lay.aside_indent if self.aside else 0)
        md: list[str] = []
        for kind, part in self.tables(lines):
            if kind == 'table':
                md += self.table(part)
            else:
                md += render.block(part, lay.paragraph_gap, self.paragraph_starts(part, base))
            md.append('')
        while md and md[-1] == '':
            md.pop()
        if self.aside:
            if self.aside_title:
                md = [f'**{self.aside_title}**', '', *md]
                self.aside_title = ''
            md = [f'> {text}' if text else '>' for text in md]
        self.emit(md)

    def paragraph_starts(self, lines: list[Line], base: float) -> frozenset[int]:
        """Lines that open a paragraph: an indented first line, or a bold label (`a.`,
        `1.`) at the margin. The lines of a labelled item are indented like a first line,
        so they continue the item until a vertical gap or a line back at the margin."""
        render = self.book.render
        lay = self.book.profile.layout
        marks = {i for i, ln in enumerate(lines)
                 if render.profile.item and not render.all_code(ln) and render.profile.item.match(ln.plain)}
        if not lay.paragraph_indent:
            return frozenset(marks)
        starts: set[int] = set(marks)
        item = False if self.aside else self.item
        previous: Line | None = None
        for i, ln in enumerate(lines):
            if previous is not None and previous.y - ln.y > lay.paragraph_gap:
                item = False
            if previous is not None and lay.text_width and not render.all_code(previous)                     and estimated_end(previous.frags[-1]) < base + 0.6 * lay.text_width:
                starts.add(i)  # the line above ended its paragraph
            if render.role(ln.frags[0]) == 'label' and abs(ln.x - base) <= 2:
                starts.add(i)
                item = True
            elif not render.all_code(ln):
                indented = abs(ln.x - base - lay.paragraph_indent) <= 2
                # A line under another at the same indent continues a block set indented
                # as a whole (a principle in bold); a one-line paragraph ends short instead.
                block = previous is not None and abs(previous.x - ln.x) <= 2 and not render.all_code(previous)
                if indented and not item and not block:
                    starts.add(i)
                elif abs(ln.x - base) <= 2 and item:
                    starts.add(i)
                    item = False
            previous = ln
        if not self.aside:
            self.item = item
        return frozenset(starts)

    def tables(self, lines: list[Line]) -> list[tuple[str, list[Line]]]:
        """Cut out runs of lines set as a list in two columns (a chapter's vocabulary):
        at least three consecutive lines with a fragment starting at the same x, far
        right of the line's start; a line too short to reach that x may join the run."""
        lay = self.book.profile.layout
        out: list[tuple[str, list[Line]]] = []
        if not lay.table_column:
            return [('text', lines)]
        text: list[Line] = []
        i = 0
        while i < len(lines):
            end = self.table_end(lines, i)
            if end:
                if text:
                    out.append(('text', text))
                    text = []
                out.append(('table', lines[i:end]))
                i = end
            else:
                text.append(lines[i])
                i += 1
        if text:
            out.append(('text', text))
        return out

    def table_end(self, lines: list[Line], start: int) -> int:
        lay = self.book.profile.layout
        render = self.book.render
        first = lines[start]
        for f in first.frags[1:]:
            column = f.x
            if column < first.x + lay.table_column:
                continue
            hits = 0
            j = start
            while j < len(lines):
                ln = lines[j]
                if j > start and lines[j - 1].y - ln.y > lay.paragraph_gap:
                    break
                left = [g for g in ln.frags if g.x < column - 1.5]
                cell = [g for g in ln.frags if abs(g.x - column) <= 1.5]
                if cell and left and render.all_code(ln) and '(' in ''.join(g.text for g in left):
                    break  # code with an aligned second part, not a list
                if cell and left and estimated_end(left[-1]) + lay.paragraph_indent > column:
                    break  # no gap before it: a subscript or a word that happens to align
                if cell and not cell[0].text.lstrip().startswith(';'):
                    hits += 1
                elif not cell and estimated_end(ln.frags[-1]) < column:
                    pass  # only the left column reaches this line
                else:
                    break
                j += 1
            if hits >= 3:
                return j
        return 0

    def table(self, lines: list[Line]) -> list[str]:
        """A two-column list, read down the left column and then down the right one."""
        render = self.book.render
        first = lines[0]
        column = next(f.x for f in first.frags[1:] if f.x >= first.x + self.book.profile.layout.table_column)
        left: list[str] = []
        right: list[str] = []
        for ln in lines:
            cells = ([g for g in ln.frags if g.x < column - 1.5], [g for g in ln.frags if g.x >= column - 1.5])
            for side, frags in zip((left, right), cells):
                if frags:
                    side.append(render.inline(Line(frags)))
        return [f'- {item}' for item in left + right]

    def caption(self, lines: list[Line]) -> list[str]:
        """`*Figure 1.1* The process of ...`: the label in its font, then the text."""
        render = self.book.render
        label = ''.join(f.text for f in lines[0].frags if render.role(f) == 'caption').strip()
        rest = [Line([f for f in lines[0].frags if render.role(f) != 'caption'])] + lines[1:]
        text = join_lines([render.inline(ln) for ln in rest if ln.frags])
        return [f'*{label}* {text}'.strip()]

    # -- dialogue ------------------------------------------------------------

    def dialogue(self, parts: PageParts, calls: list[str]) -> None:
        """Pair each question block with the answer block level with it. A block with no
        partner continues the frame above it (a cell with a blank line inside); the page
        is recorded so that the README can list where to check."""
        lay = self.book.profile.layout
        frames: list[Frame] = []
        left = blocks(parts.left, lay.frame_gap)
        right = blocks(parts.right, lay.frame_gap)
        for q in left:
            frames.append(Frame(q[0].y, question=list(q)))
        frames.sort(key=lambda fr: -fr.top)
        for a in right:
            # The answer's top is level with its question's, or a line lower: its frame
            # is the nearest question that starts above it (within the tolerance).
            top = a[0].y
            above = [fr for fr in frames if fr.top >= top - lay.pair_tolerance]
            if not above:
                frames.append(Frame(top, answer=list(a)))
                frames.sort(key=lambda fr: -fr.top)
            elif not above[-1].answer:
                above[-1].answer = list(a)
            else:
                above[-1].answer.extend(a)
                self.joined.append(parts.number)
        merged: list[Frame] = []
        for fr in frames:
            if merged and not fr.answer and fr.question:
                merged[-1].question.extend(fr.question)
                self.joined.append(parts.number)
                continue
            merged.append(fr)
        items: list[tuple[float, list[str]]] = []
        for y, box in parts.boxes:
            items.append((y, self.book.render_box(box)))
        for fr in merged:
            items.append((fr.top, self.frame(fr, calls)))
        items.sort(key=lambda it: -it[0])
        for _, md in items:
            self.emit(md)

    def frame(self, fr: Frame, calls: list[str]) -> list[str]:
        self.frames += 1
        profile = self.book.profile
        n = self.frames
        chapter = self.spec.chapter or 0
        render = self.book.render
        q = mark_calls(render.block(fr.question, profile.layout.paragraph_gap), calls)
        a = mark_calls(render.block(fr.answer, profile.layout.paragraph_gap), calls)
        out = labelled(profile.frame_label.format(chapter=chapter, n=n), q)
        out.append('')
        out += labelled(profile.answer_label.format(chapter=chapter, n=n), a)
        out.append('')
        return out


def estimated_end(frag: Frag) -> float:
    """Where a fragment of text ends, roughly: half an em per character."""
    return frag.x + 0.5 * frag.size * len(frag.text.strip())


def heading_items(headings: list[tuple[float, int, str]]) -> list[tuple[float, list[str]]]:
    return [(y, ['#' * (level + 1) + ' ' + text]) for y, level, text in headings]


def labelled(label: str, body: list[str]) -> list[str]:
    """`**Q 1.1**` before the first paragraph of the cell; on its own line when the cell
    opens with a code fence."""
    if not body:
        return [f'**{label}** —']
    if body[0].startswith('```'):
        return [f'**{label}**', '', *body]
    return [f'**{label}** {body[0]}', *body[1:]]


# ---------------------------------------------------------------------------
# Driver
# ---------------------------------------------------------------------------


def convert(profile: Profile) -> None:
    started = time.monotonic()
    book = Book(profile)
    out = profile.out
    out.mkdir(parents=True, exist_ok=True)
    stats = []
    for n, spec in enumerate(profile.files):
        spec.name = f'{n:02d}-{spec.slug}.md'
        w = Writer(book, spec)
        for number in spec.pages:
            w.page(number)
        (out / spec.name).write_text(w.text(), encoding='utf-8')
        stats.append((spec, w.frames or len(w.exercises), sorted(set(w.joined))))
        extra = f', {w.frames} frames' if spec.layout == 'dialogue' else ''
        if w.exercises:
            extra += f', {len(w.exercises)} exercises'
            if profile.exercise and profile.exercise.groups:
                gaps = numbering_gaps(profile.exercise, w.exercises)
                if gaps:
                    extra += f' (numbering: {gaps})'
        if w.joined:
            extra += f', blocks joined on pdf pages {page_range(sorted(set(w.joined)))}'
        print(f'{spec.name}: pdf {page_range(spec.pages)}{extra}')
    write_readme(profile, stats)
    print(f'{len(profile.files)} files in {out.relative_to(REPO_ROOT).as_posix()} ({time.monotonic() - started:.1f} s)')


def numbering_gaps(pattern: re.Pattern[str], names: list[str]) -> str:
    """Missing, repeated or out-of-order numbers in a file's exercises: the pattern's last
    group is the number within the chapter."""
    numbers = [int(pattern.fullmatch(n)[pattern.groups]) for n in names]
    problems = []
    expected = numbers[0]
    for n in numbers:
        if n != expected:
            problems.append(f'{n} after {expected - 1}')
        expected = n + 1
    return ', '.join(problems)


def page_range(pages: list[int]) -> str:
    runs: list[list[int]] = []
    for p in pages:
        if runs and p == runs[-1][-1] + 1:
            runs[-1].append(p)
        else:
            runs.append([p])
    return ', '.join(f'{r[0]}–{r[-1]}' if len(r) > 1 else str(r[0]) for r in runs)


def write_readme(profile: Profile, stats: list[tuple[FileSpec, int, list[int]]]) -> None:
    defects = profile.path.with_suffix('.defects.md')
    lines = [
        f'# {profile.title}',
        '',
        f'- **Authors:** {profile.authors}',
        f'- **Edition:** {profile.publisher}',
        f'- **Source:** `{profile.source}` (PDF with a text layer)',
        f'- **Page numbers:** printed page = PDF page − {profile.page_offset}.',
        *([f'- **Licence:** {profile.licence}'] if profile.licence else []),
        '',
        'Personal reference copy, converted automatically: the book is in copyright, so this',
        'folder is git-ignored and never published. Each file marks where a page starts with',
        '`<!-- page P (pdf N) -->`; pictures are not reproduced.',
        '',
    ]
    if defects.exists():
        lines += defects.read_text(encoding='utf-8').rstrip().splitlines() + ['']
    if profile.readme:
        lines += profile.readme.strip().splitlines() + ['']
    count = 'Exercises' if profile.exercise else 'Frames'
    lines += ['## Files', '', f'| File | Title | PDF pages | {count} |', '|---|---|---|---|']
    for spec, frames, _ in stats:
        title = spec.title + (f' ({spec.note})' if spec.note else '')
        lines.append(f'| [{spec.name}]({spec.name}) | {title} | {page_range(spec.pages)} | {frames or ""} |')
    rel = profile.path.relative_to(REPO_ROOT).as_posix()
    lines += [
        '',
        '## Regenerating',
        '',
        'From the repository root:',
        '',
        '```sh',
        f'make {profile.target}',
        f'# that is: uv run --group libros tools/pdf2md.py {rel}',
        '```',
    ]
    (profile.out / 'README.md').write_text('\n'.join(lines) + '\n', encoding='utf-8')


def list_fonts(profile: Profile) -> None:
    reader = pypdf.PdfReader(profile.pdf)
    chars: collections.Counter[str] = collections.Counter()
    sizes: dict[str, collections.Counter[float]] = collections.defaultdict(collections.Counter)
    pages: dict[str, set[int]] = collections.defaultdict(set)
    samples: dict[str, list[str]] = collections.defaultdict(list)
    for number, page in enumerate(reader.pages, start=1):
        for f in read_page(page):
            chars[f.font] += len(f.text.strip())
            sizes[f.font][f.size] += 1
            pages[f.font].add(number)
            if len(samples[f.font]) < 4:
                samples[f.font].append(f.text.strip()[:12])
    for font, count in chars.most_common():
        role = profile.roles.get(font, 'text')
        size = ', '.join(f'{s}' for s, _ in sizes[font].most_common(2))
        print(f'{font:>10} {role:>9} chars={count:6} size={size:10} pages={page_range(sorted(pages[font]))[:40]:40} {samples[font]}')


def dump(profile: Profile, spec: str) -> None:
    book = Book(profile)
    for number in parse_pages(spec):
        print(f'=== pdf page {number}')
        for ln in group_lines(book.frags(number), profile.layout.line_tolerance):
            cells = ' | '.join(f'{f.x:5.0f} {f.size:4.1f} {f.font}:{book.render.role(f)[:4]} {f.text.strip()[:14]!r}' for f in ln.frags)
            print(f'{ln.y:5.0f}  {cells}')


def main() -> None:
    sys.stdout.reconfigure(encoding='utf-8')
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('profile', type=Path, help='the book profile, e.g. tools/pdf-profiles/little-schemer.toml')
    ap.add_argument('--fonts', action='store_true', help='list the fonts of the PDF and exit')
    ap.add_argument('--dump', help='print the parsed lines of these PDF pages (e.g. 17-18,30) and exit')
    args = ap.parse_args()
    profile = load_profile(args.profile.resolve())
    if args.fonts:
        list_fonts(profile)
    elif args.dump:
        dump(profile, args.dump)
    else:
        convert(profile)


if __name__ == '__main__':
    main()
