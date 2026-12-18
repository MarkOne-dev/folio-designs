// typst/typography/footnote-aside/preset.typ
#let footnote-aside(
  theme: "light", // "light" | "dark"
  label: "Note 1",
  body,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#181825") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-title = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  block(
    width: 100%,
    fill: c-bg,
    stroke: (top: 0.8pt + c-border, bottom: 0.8pt + c-border),
    inset: (x: 12pt, y: 8pt),
    breakable: false,
    grid(
      columns: (auto, 1fr),
      column-gutter: 10pt,
      align: (left + top, left + top),
      text(size: 0.8em, weight: "bold", fill: c-title, label),
      text(size: 0.84em, style: "italic", fill: c-fg, body),
    ),
  )
}

#let apply(theme: "light", accent: auto, body) = {
  let is-dark = theme == "dark"
  let c-fg = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  show footnote.entry: it => text(size: 0.85em, style: "italic", fill: c-fg, it)
  show quote.where(block: true): it => footnote-aside(
    theme: theme,
    label: if it.attribution != none { it.attribution } else { "Note" },
    it.body,
  )
  body
}
