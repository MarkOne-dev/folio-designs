// typst/lists/definition-list/preset.typ
#let definition-list(
  theme: "light", // "light" | "dark"
  title: none,
  term-width: 110pt,
  entries: (), // array of (term, definition) tuples
  radius: 4pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 14pt, y: 12pt),
    breakable: true,
    {
      if title != none {
        text(size: 0.84em, weight: "bold", tracking: 0.06em, fill: c-fg, upper(title))
        v(4pt)
        line(length: 100%, stroke: 0.8pt + c-fg)
        v(8pt)
      }
      stack(
        dir: ttb,
        spacing: 7pt,
        ..entries.map(((term, def)) => grid(
          columns: (term-width, 1fr),
          column-gutter: 12pt,
          align: (left + top, left + top),
          text(size: 0.9em, weight: "bold", fill: c-fg, term),
          text(size: 0.88em, fill: c-muted, def),
        )),
      )
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  let is-dark = theme == "dark"
  let c-accent = if accent != auto { accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }
  set terms(spacing: 0.7em, hanging-indent: 1.5em)
  show terms.item: it => {
    text(weight: "bold", fill: c-accent, it.term)
    h(6pt)
    it.description
  }
  body
}
