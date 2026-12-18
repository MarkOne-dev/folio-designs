# Folio Designs

Reusable, theme-aware (**Light** and **Dark**) document components for **Typst** and **LaTeX**, served with a static **Astro** catalog gallery on GitHub Pages.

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
│   └── <category>/<id>/
│       ├── preset.sty
│       ├── sample.tex
│       └── preview.png
├── web/                    # Static Astro catalog with Shiki & OLED dark mode
├── validate-indexes.py     # Validates both engine indexes and file paths
└── .github/workflows/
    └── pages.yml           # Builds & deploys web/dist to GitHub Pages
```

## Querying the Catalog Server

### Public Endpoints (GitHub Pages)

- **Typst index:** `https://markone-dev.github.io/folio-designs/typst/index.json`
- **LaTeX index:** `https://markone-dev.github.io/folio-designs/latex/index.json`
- **Preset / Preview assets:** `https://markone-dev.github.io/folio-designs/<preset|preview>`

### Example Requests

```bash
# Fetch Typst catalog index
curl -s https://markone-dev.github.io/folio-designs/typst/index.json | jq '.[0]'

# Fetch LaTeX catalog index
curl -s https://markone-dev.github.io/folio-designs/latex/index.json | jq '.[0]'

# Fetch a specific preset file
curl -s https://markone-dev.github.io/folio-designs/typst/callouts/callout-box/preset.typ
```

### Local Web Server

```bash
cd web
bun install
bun run dev
```

Once running on `http://localhost:4321`, the same endpoints are available locally:
- `http://localhost:4321/typst/index.json`
- `http://localhost:4321/latex/index.json`

## Folio Integration (Typst)

Typst presets avoid overriding global `set page(...)` or `set text(font: ..., size: ...)` rules so they inherit project typography and margins from `style.typ`.

- Relative units (`em`, `%`) are used across component typography and layout.
- Shared accent color can be provided via `state("folio-accent", none)` (or passed via `accent:`).
- `recommended_font` is stored purely as informative metadata in `typst/index.json` and `latex/index.json`.

## Index Validation

```bash
python3 validate-indexes.py
```
