# Folio Designs

Folio Designs is a catalog of reusable document designs and components for documentation-as-code workflows.

The catalog is organized by rendering engine. Each design provides a manifest, an engine-specific entrypoint, and reusable components such as headers, footers, callouts, tables, and code blocks.

## Repository layout

```text
folio-designs/
├── index.json
├── schemas/
│   ├── catalog.schema.json
│   ├── component-catalog.schema.json
│   ├── component.schema.json
│   └── design.schema.json
├── components/
│   └── index.json
├── site/
│   ├── index.html
│   ├── styles.css
│   └── app.js
├── web/
│   ├── src/lib.rs
│   ├── src/main.js
│   ├── package.json
│   └── vite.config.js
├── typst/
├── latex/
├── tectonic/
├── quarto/
├── pandoc/
└── html/
```

## Catalog contract

`index.json` is the catalog entrypoint. It contains the available designs and reusable components, and references the JSON Schema definitions under `schemas/`. `components/index.json` is the standalone component catalog for clients that only need component discovery.

Each design must declare:

- A stable kebab-case `id`.
- A semantic `version`.
- One supported rendering `engine`.
- A document `category`.
- A human-readable `description`.
- An engine-specific `entrypoint`.
- Optional reusable `components` and `tags`.

Each component must declare:

- A stable kebab-case `id` and semantic `version`.
- A component `type`, such as `header`, `footer`, `callout`, `table`, or `code-block`.
- At least one engine-specific implementation and entrypoint.
- Optional variants, content slots, configuration options, and dependencies.

A component is engine-agnostic at the catalog level. Its implementation points to the source file for each supported engine, allowing the same component contract to be reused by Typst, LaTeX, Quarto, Pandoc, or HTML designs.

## Component gallery

The static gallery under `site/` previews the component library without requiring a rendering engine. The primary gallery under `web/` is a Rust/WebAssembly application built with `gpui-kit`; it renders the same component catalog on a GPU-accelerated canvas. GPUI Kit currently requires the nightly Rust toolchain for its WASM dependency stack. Open `site/index.html` for the fallback or run `make -C web build` to build the GPUI Kit gallery. The GitHub Pages workflow publishes the WASM gallery from the `develop` branch.

All metadata and source code in this repository must be written in English.

## Contribution workflow

Work is developed on feature branches from `develop` and merged through pull requests. Use Conventional Commits for every microtask:

```text
<type>(<scope>): <description>
```

Examples:

```text
chore(catalog): initialize design catalog
feat(typst): add modern report design
fix(schema): allow additional document category
```
