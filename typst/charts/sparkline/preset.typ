// typst/sparkline/preset.typ
#let sparkline-card(
  theme: "light", // "light" | "dark"
  title: "Metric Trend",
  value: "0",
  delta: none,
  accent: auto,
  radius: 6pt,
  data: (), // array of numbers
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#A6E3A1") } else { rgb("#0F766E") }

  let min-v = if data.len() > 0 { calc.min(..data) } else { 0 }
  let max-v = if data.len() > 0 { calc.max(..data) } else { 1 }
  let span = if max-v == min-v { 1 } else { max-v - min-v }

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 12pt, y: 10pt),
    breakable: false,
    grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      align: (left + horizon, right + horizon),
      stack(
        dir: ttb,
        spacing: 3pt,
        text(size: 0.78em, weight: "medium", fill: c-muted, title),
        stack(
          dir: ltr,
          spacing: 6pt,
          text(size: 1.35em, weight: "bold", fill: c-fg, value),
          if delta != none {
            align(horizon, text(size: 0.78em, weight: "semibold", fill: c-accent, delta))
          },
        ),
      ),
      if data.len() >= 2 {
        let w = 90pt
        let h = 26pt
        let pts = data.enumerate().map(((i, v)) => {
          let x = (i / (data.len() - 1)) * w
          let y = h - ((v - min-v) / span) * (h - 4pt) - 2pt
          (x, y)
        })
        let last-pt = pts.last()
        box(
          width: w,
          height: h,
          {
            place(top + left, curve(stroke: 1.5pt + c-accent, curve.move(pts.first()), ..pts.slice(1).map(p => curve.line(p))))
            place(top + left, dx: last-pt.at(0) - 2.2pt, dy: last-pt.at(1) - 2.2pt, circle(radius: 2.2pt, fill: c-accent))
          },
        )
      } else { [] },
    ),
  )
}
