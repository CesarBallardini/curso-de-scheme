# DjVuLibre and Tesseract for tools/djvu-extract/extract.sh: they are not Python, so they run
# here and write raw text files that tools/djvu2md.py parses from the uv venv.
FROM debian:stable-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends djvulibre-bin tesseract-ocr tesseract-ocr-eng \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /work
