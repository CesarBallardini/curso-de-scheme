#!/bin/sh
# Dump the hidden text layer of a DjVu book, one file per page, for tools/djvu2md.py.
#
# Runs inside the curso-de-scheme/djvu-extract image, with the repository root mounted at /work:
#
#   MSYS_NO_PATHCONV=1 docker run --rm -v "$(pwd -W):/work" curso-de-scheme/djvu-extract \
#       sh tools/djvu-extract/extract.sh "libros/BOOK.djvu" libros/OUT/.crudo
#
# Writes OUT_DIR/pNNNN.txt with `djvutxt --detail=word` for page NNNN (1-based): an
# S-expression of (line x0 y0 x1 y1 (word x0 y0 x1 y1 "text") ...), y growing upward. Word
# detail is kept rather than line detail because word positions let the converter split an
# equation number from its equation and keep the indentation of program text.
#
# Pages whose text layer is empty are listed in OUT_DIR/no-text.txt and OCR'd with
# Tesseract into OUT_DIR/pNNNN.hocr; the existing layer is never re-OCR'd.
set -eu

book=$1
out=$2
mkdir -p "$out"
pages=$(djvused "$book" -e n)
: > "$out/no-text.txt"
n=1
while [ "$n" -le "$pages" ]; do
    name=$(printf 'p%04d' "$n")
    djvutxt --page="$n" --detail=word "$book" > "$out/$name.txt"
    if ! grep -q '(word' "$out/$name.txt"; then
        echo "$n" >> "$out/no-text.txt"
        ddjvu -format=tiff -page="$n" "$book" "/tmp/$name.tif"
        tesseract "/tmp/$name.tif" "$out/$name" -l eng hocr 2> /dev/null || true
        rm -f "/tmp/$name.tif"
    fi
    n=$((n + 1))
done
echo "$pages pages; $(wc -l < "$out/no-text.txt") without a text layer (see $out/no-text.txt)"
