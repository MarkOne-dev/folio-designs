// typst/progress-bar/preset.typ
#let progress-bar(
  theme: "light", // "light" | "dark"
  title: none,
  radius: 6pt,
  items: (), // array of dictionaries: (label, value, total: 100, tone: "accent" | "success" | "warn" | "danger")
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-track = if is-dark { rgb("#313244") } else { rgb("#F4F4F5") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  let tone-color(tone) = {
    if is-dark {
      if tone == "success" { rgb("#A6E3A1") }
      else if tone == "warn" { rgb("#F9E2AF") }
      else if tone == "danger" { rgb("#F38BA8") }
      else { rgb("#89B4FA") }
    } else {
      if tone == "success" { rgb("#0F766E") }
      else if tone == "warn" { rgb("#B45309") }
      else if tone == "danger" { rgb("#B91C1C") }
      else { rgb("#111111") }
    }
  }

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
      stack(
        dir: ttb,
        spacing: 8pt,
        ..items.map(item => {
          let label = item.at("label", default: "")
          let val = item.at("value", default: 0)
          let total = item.at("total", default: 100)
          let tone = item.at("tone", default: "accent")
          let ratio = calc.min(calc.max(val / total, 0.0), 1.0)
          let pct = calc.round(ratio * 100)

          stack(
            dir: ttb,
            spacing: 3pt,
            grid(
              columns: (1fr, auto),
              text(size: 0.85em, weight: "medium", fill: c-fg, label),
              text(size: 0.82em, weight: "semibold", fill: c-muted, str(pct) + "%"),
            ),
            layout(avail => {
              let w = avail.width
              box(
                width: w,
                height: 7pt,
                radius: 3.5pt,
                fill: c-track,
                clip: true,
                place(
                  left + top,
                  rect(width: w * ratio, height: 7pt, fill: tone-color(tone), radius: 3.5pt),
                ),
              )
            }),
          )
        }),
      )
    },
  )
}
