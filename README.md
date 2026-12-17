# Folio Designs

Folio Designs is a catalog of reusable document designs and components for documentation-as-code workflows.

The catalog is organized by rendering engine. Each design provides a manifest, an engine-specific entrypoint, and reusable components such as headers, footers, callouts, tables, and code blocks.

## Repository layout

```text
folio-designs/
├── index.json
├── schemas/
│   ├── catalog.schema.json
│   └── design.schema.json
├── typst/
├── latex/
├── tectonic/
├── quarto/
├── pandoc/
└── html/
```

## Catalog contract

`index.json` is the catalog entrypoint. It contains the available designs and references the JSON Schema definitions under `schemas/`.

Each design must declare:

- A stable kebab-case `id`.
- A semantic `version`.
- One supported rendering `engine`.
- A document `category`.
- A human-readable `description`.
- An engine-specific `entrypoint`.
- Optional reusable `components` and `tags`.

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
