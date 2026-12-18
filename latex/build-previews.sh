#!/usr/bin/env bash
set -euo pipefail

if ! command -v pdflatex >/dev/null 2>&1; then
  echo "Error: pdflatex is not installed. Install TeX Live or MiKTeX first." >&2
  exit 1
fi
if ! command -v pdftoppm >/dev/null 2>&1; then
  echo "Error: pdftoppm is not installed (poppler-utils)." >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for tex in "$SCRIPT_DIR"/*/*/sample.tex; do
  dir="$(dirname "$tex")"
  echo "Compiling ${dir#$SCRIPT_DIR/}..."
  (
    cd "$dir"
    pdflatex -interaction=nonstopmode -halt-on-error sample.tex >/dev/null
    pdftoppm -png -singlefile -r 144 sample.pdf preview
    rm -f sample.aux sample.log sample.pdf
  )
done

echo "All LaTeX previews built successfully."
