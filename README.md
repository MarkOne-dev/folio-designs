# Folio Designs

Reusable, theme-aware (**Light** and **Dark**) document components for **Typst** and **LaTeX**, paired with a static **Astro** catalog gallery for GitHub Pages.

## Catalog Overview

- **100 components** total (**50 Typst** + **50 LaTeX**) across **13 categories**:
  `badges`, `callouts`, `charts`, `chrome`, `code`, `layout`, `lists`, `media`, `metadata`, `process`, `tables`, `technical`, `typography`
- **3 style registers:** `minimal`, `formal`, and `academic` (research papers, monographs, Harvard-style citations, booktabs tables, theorems/proofs)
- **Dual-theme support:** every component supports `light` and `dark` themes
- **Engine-separated manifests:**
  - [typst/index.json](typst/index.json)
  - [latex/index.json](latex/index.json)

## Directory Structure

```text
folio-designs/
├── typst/                  # 50 Typst components grouped by category
│   ├── index.json
│   └── <category>/<id>/
│       ├── preset.typ
│       ├── sample.typ
│       └── preview.png
├── latex/                  # 50 LaTeX components grouped by category
│   ├── index.json
│   ├── build-previews.sh
│   └── <category>/<id>/
│       ├── preset.sty
│       ├── sample.tex
│       └── preview.png
├── web/                    # Static Astro catalog with Shiki & OLED dark mode
├── validate-indexes.py     # Validates both engine indexes and file paths
└── .github/workflows/
    └── pages.yml           # Builds & deploys web/dist to GitHub Pages
```

## Folio Integration (Typst)

Typst presets avoid overriding global `set page(...)` or `set text(font: ..., size: ...)` rules so they inherit project typography and margins from `style.typ`.

- Relative units (`em`, `%`) are used across component typography and layout.
- Shared accent color can be provided via `state("folio-accent", none)` (or passed via `accent:`).
- `recommended_font` is stored purely as informative metadata in `typst/index.json` and `latex/index.json`.

## Local Development

### Validate Catalog Indexes

```bash
python3 validate-indexes.py
```

### Recompile Previews

```bash
# Typst
for f in typst/*/*/sample.typ; do typst compile "$f" "${f%sample.typ}preview.png" --ppi 144; done

# LaTeX (requires pdflatex + pdftoppm)
./latex/build-previews.sh
```

### Run the Web Gallery

```bash
cd web
bun install
bun run dev
```
