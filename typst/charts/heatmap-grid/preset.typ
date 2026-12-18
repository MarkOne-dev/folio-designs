// typst/heatmap-grid/preset.typ
#let heatmap-grid(
  theme: "light", // "light" | "dark"
  title: none,
  row-labels: (),
  col-labels: (),
  values: (), // 2D array of numbers in 0..100
  radius: 6pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  let cell-style(v) = {
    if is-dark {
      if v >= 75 { (bg: rgb("#A6E3A1"), fg: rgb("#11111B")) }
      else if v >= 50 { (bg: rgb("#40A02B").lighten(15%), fg: white) }
      else if v >= 25 { (bg: rgb("#313244"), fg: rgb("#CDD6F4")) }
      else { (bg: rgb("#181825"), fg: rgb("#A6ADC8")) }
    } else {
      if v >= 75 { (bg: rgb("#111111"), fg: white) }
      else if v >= 50 { (bg: rgb("#52525B"), fg: white) }
      else if v >= 25 { (bg: rgb("#D4D4D8"), fg: rgb("#18181B")) }
      else { (bg: rgb("#F4F4F5"), fg: rgb("#71717A")) }
    }
  }

  let ncols = col-labels.len()

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 14pt, y: 12pt),
    breakable: false,
    {
      if title != none {
        text(size: 0.92em, weight: "semibold", fill: c-fg, title)
        v(8pt)
      }
      grid(
        columns: (auto, ..((1fr,) * ncols)),
        gutter: 4pt,
        align: center + horizon,
        [],
        ..col-labels.map(c => text(size: 0.76em, weight: "semibold", fill: c-muted, c)),
        ..values.enumerate().map(((r-idx, row)) => {
          let r-lbl = if r-idx < row-labels.len() { row-labels.at(r-idx) } else { "" }
          (
            align(left, text(size: 0.8em, weight: "medium", fill: c-fg, r-lbl)),
            ..row.map(v => {
              let st = cell-style(v)
              box(
                width: 100%,
                height: 20pt,
                radius: 3pt,
                fill: st.bg,
                align(center + horizon, text(size: 0.76em, weight: "semibold", fill: st.fg, str(v))),
              )
            }),
          )
        }).flatten(),
      )
    },
  )
}
