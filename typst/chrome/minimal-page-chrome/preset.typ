// typst/chrome/minimal-page-chrome/preset.typ
#let render-minimal-header(
  theme: "light",
  doc-title: "Document Title",
  section-title: "",
) = {
  let is-dark = theme == "dark"
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-rule = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  stack(
    dir: ttb,
    spacing: 4pt,
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 0.85em, weight: "medium", fill: c-fg, doc-title),
      text(size: 0.85em, fill: c-muted, section-title),
    ),
    line(length: 100%, stroke: 0.5pt + c-rule),
  )
}

#let render-minimal-footer(
  theme: "light",
  meta: "v1.0",
  page-label: "1 / 1",
) = {
  let is-dark = theme == "dark"
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-rule = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  stack(
    dir: ttb,
    spacing: 4pt,
    line(length: 100%, stroke: 0.5pt + c-rule),
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 0.8em, fill: c-muted, meta),
      text(size: 0.8em, weight: "medium", fill: c-muted, page-label),
    ),
  )
}

#let minimal-page-chrome(
  theme: "light", // "light" | "dark"
  doc-title: "Document Title",
  meta: "v1.0",
  skip-first: true,
  body,
) = {
  set page(
    header: context {
      let p = counter(page).get().first()
      if skip-first and p == 1 { return }
      let headings = query(heading.where(level: 1).before(here()))
      let sec = if headings.len() > 0 { headings.last().body } else { [] }
      render-minimal-header(theme: theme, doc-title: doc-title, section-title: sec)
    },
    footer: context {
      let p = counter(page).get().first()
      if skip-first and p == 1 { return }
      let total = counter(page).final().first()
      render-minimal-footer(theme: theme, meta: meta, page-label: [#p / #total])
    },
  )
  body
}

#let apply(theme: "light", accent: auto, body) = minimal-page-chrome(
  theme: theme,
  body,
)

#let apply-minimal-page-chrome = apply
