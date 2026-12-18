// typst/kpi-cards/preset.typ
#let kpi-cards(
  theme: "light", // "light" | "dark"
  columns: 3,
  radius: 6pt,
  items: (), // array of dictionaries: (label, value, delta: none, trend: "neutral", note: none)
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  let trend-colors = if is-dark {
    (
      up: (bg: rgb("#172A24"), fg: rgb("#A6E3A1")),
      down: (bg: rgb("#2F1B24"), fg: rgb("#F38BA8")),
      neutral: (bg: rgb("#313244"), fg: rgb("#A6ADC8")),
    )
  } else {
    (
      up: (bg: rgb("#F0FDF4"), fg: rgb("#15803D")),
      down: (bg: rgb("#FEF2F2"), fg: rgb("#B91C1C")),
      neutral: (bg: rgb("#F4F4F5"), fg: rgb("#52525B")),
    )
  }

  grid(
    columns: (1fr,) * columns,
    gutter: 8pt,
    ..items.map(item => {
      let label = item.at("label", default: "")
      let value = item.at("value", default: "")
      let delta = item.at("delta", default: none)
      let trend = item.at("trend", default: "neutral")
      let note = item.at("note", default: none)
      let tc = trend-colors.at(trend, default: trend-colors.neutral)

      block(
        width: 100%,
        radius: radius,
        fill: c-bg,
        stroke: 0.6pt + c-border,
        inset: (x: 12pt, y: 10pt),
        breakable: false,
        stack(
          dir: ttb,
          spacing: 5pt,
          text(size: 0.78em, weight: "medium", fill: c-muted, label),
          grid(
            columns: (1fr, auto),
            align: (left + horizon, right + horizon),
            text(size: 1.45em, weight: "bold", fill: c-fg, value),
            if delta != none {
              box(
                fill: tc.bg,
                radius: 99pt,
                inset: (x: 6pt, y: 2pt),
                text(size: 0.74em, weight: "semibold", fill: tc.fg, delta),
              )
            } else { [] },
          ),
          if note != none {
            text(size: 0.76em, fill: c-muted, note)
          },
        ),
      )
    }),
  )
}
