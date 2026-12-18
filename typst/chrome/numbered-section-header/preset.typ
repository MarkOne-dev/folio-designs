// typst/chrome/numbered-section-header/preset.typ
#let render-sop-header(
  theme: "light",
  doc-code: "SOP-042",
  revision: "Rev 2.1",
  section-title: "1. Scope & Applicability",
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  block(
    width: 100%,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    radius: 3pt,
    inset: (x: 10pt, y: 6pt),
    grid(
      columns: (auto, 1fr, auto),
      column-gutter: 10pt,
      align: (left + horizon, center + horizon, right + horizon),
      text(size: 0.78em, weight: "bold", fill: c-fg, raw(doc-code)),
      text(size: 0.82em, weight: "medium", fill: c-fg, section-title),
      text(size: 0.78em, fill: c-muted, revision),
    ),
  )
}

#let numbered-section-header(
  theme: "light", // "light" | "dark"
  doc-code: "SOP-042",
  revision: "Rev 2.1",
  skip-first: true,
  body,
) = {
  set page(
    header: context {
      if skip-first and counter(page).get().first() == 1 { return }
      let headings = query(heading.where(level: 1).before(here()))
      let sec = if headings.len() > 0 { headings.last().body } else { [] }
      render-sop-header(theme: theme, doc-code: doc-code, revision: revision, section-title: sec)
    },
  )
  body
}

#let apply(theme: "light", accent: auto, body) = numbered-section-header(
  theme: theme,
  body,
)

#let apply-numbered-section-header = apply
