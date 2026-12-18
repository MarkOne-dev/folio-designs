// typst/chrome/corporate-chrome/preset.typ
#let render-corporate-header(
  theme: "light",
  org: "ACME CORPORATION",
  classification: "INTERNAL USE ONLY",
  accent: auto,
) = {
  let is-dark = theme == "dark"
  let c-accent = if accent != auto { accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }
  let c-pill-bg = if is-dark { rgb("#313244") } else { rgb("#F4F4F5") }
  let c-pill-fg = if is-dark { rgb("#F9E2AF") } else { rgb("#B45309") }

  stack(
    dir: ttb,
    spacing: 4pt,
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 0.82em, weight: "bold", tracking: 0.08em, fill: c-accent, upper(org)),
      box(
        fill: c-pill-bg,
        radius: 3pt,
        inset: (x: 6pt, y: 2pt),
        text(size: 0.7em, weight: "bold", tracking: 0.05em, fill: c-pill-fg, upper(classification)),
      ),
    ),
    line(length: 100%, stroke: 1.2pt + c-accent),
  )
}

#let render-corporate-footer(
  theme: "light",
  doc-id: "DOC-2026-01",
  legal: "Confidential — Proprietary Information",
  page-label: "Page 1 of 1",
) = {
  let is-dark = theme == "dark"
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-rule = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  stack(
    dir: ttb,
    spacing: 4pt,
    line(length: 100%, stroke: 0.6pt + c-rule),
    grid(
      columns: (auto, 1fr, auto),
      column-gutter: 10pt,
      align: (left + horizon, center + horizon, right + horizon),
      text(size: 0.78em, weight: "medium", fill: c-muted, doc-id),
      text(size: 0.76em, fill: c-muted, legal),
      text(size: 0.78em, weight: "semibold", fill: c-fg, page-label),
    ),
  )
}

#let corporate-chrome(
  theme: "light", // "light" | "dark"
  org: "ACME CORPORATION",
  classification: "INTERNAL USE ONLY",
  doc-id: "DOC-2026-01",
  legal: "Confidential — Proprietary Information",
  accent: auto,
  skip-first: true,
  body,
) = {
  set page(
    header: context {
      if skip-first and counter(page).get().first() == 1 { return }
      let shared-acc = state("folio-accent", none).get()
      let resolved-acc = if accent != auto { accent } else if shared-acc != none { shared-acc } else { auto }
      render-corporate-header(theme: theme, org: org, classification: classification, accent: resolved-acc)
    },
    footer: context {
      let p = counter(page).get().first()
      if skip-first and p == 1 { return }
      let total = counter(page).final().first()
      render-corporate-footer(theme: theme, doc-id: doc-id, legal: legal, page-label: [Page #p of #total])
    },
  )
  body
}

#let apply(theme: "light", accent: auto, body) = corporate-chrome(
  theme: theme,
  accent: accent,
  body,
)

#let apply-corporate-chrome = apply
