// typst/bar-chart/preset.typ
#let bar-chart(
  theme: "light", // "light" | "dark"
  title: none,
  unit: "",
  max-val: auto,
  accent: auto,
  radius: 6pt,
  data: (), // array of (label, value) tuples
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-track = if is-dark { rgb("#313244") } else { rgb("#F4F4F5") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }

  let computed-max = if max-val != auto {
    max-val
  } else if data.len() > 0 {
    calc.max(..data.map(d => d.at(1)))
  } else {
    100
  }
  let safe-max = if computed-max <= 0 { 1 } else { computed-max }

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
        columns: (auto, 1fr, auto),
        column-gutter: 10pt,
        row-gutter: 7pt,
        align: (left + horizon, left + horizon, right + horizon),
        ..data.map(((label, val)) => {
          let ratio = calc.min(calc.max(val / safe-max, 0.0), 1.0)
          (
            text(size: 0.85em, fill: c-fg, label),
            layout(avail => {
              let bar-w = avail.width
              box(
                width: bar-w,
                height: 9pt,
                radius: 4.5pt,
                fill: c-track,
                clip: true,
                place(
                  left + top,
                  rect(width: bar-w * ratio, height: 9pt, fill: c-accent, radius: 4.5pt),
                ),
              )
            }),
            text(size: 0.82em, weight: "semibold", fill: c-muted, str(val) + unit),
          )
        }).flatten(),
      )
    },
  )
}
