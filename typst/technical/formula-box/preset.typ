// typst/formula-box/preset.typ
#let formula-box(
  theme: "light", // "light" | "dark"
  title: none,
  eq-number: none,
  variables: (), // array of (symbol, description) tuples
  radius: 4pt,
  equation,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 14pt, y: 11pt),
    breakable: false,
    {
      if title != none {
        text(size: 0.8em, weight: "semibold", tracking: 0.05em, fill: c-muted, upper(title))
        v(6pt)
      }
      grid(
        columns: (1fr, auto),
        align: (center + horizon, right + horizon),
        text(size: 1.05em, fill: c-fg, equation),
        if eq-number != none {
          text(size: 0.88em, fill: c-muted, [(#eq-number)])
        } else { [] },
      )
      if variables.len() > 0 {
        v(8pt)
        line(length: 100%, stroke: 0.5pt + c-border)
        v(6pt)
        grid(
          columns: (auto, 1fr),
          column-gutter: 10pt,
          row-gutter: 3pt,
          ..variables.map(((sym, desc)) => (
            text(size: 0.82em, weight: "semibold", fill: c-fg, sym),
            text(size: 0.82em, fill: c-muted, desc),
          )).flatten(),
        )
      }
    },
  )
}
