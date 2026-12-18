// typst/tables/risk-matrix/preset.typ
#let risk-matrix(
  theme: "light", // "light" | "dark"
  title: "Risk Assessment Matrix",
  rows: (), // array of dictionaries: (id, risk, likelihood, impact, level: "low" | "med" | "high" | "crit")
  radius: 4pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-hdr = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  let badge(level) = {
    let st = if is-dark {
      if level == "crit" { (bg: rgb("#2F1B24"), fg: rgb("#F38BA8"), lbl: "CRITICAL") }
      else if level == "high" { (bg: rgb("#2D2518"), fg: rgb("#FAB387"), lbl: "HIGH") }
      else if level == "med" { (bg: rgb("#1E293B"), fg: rgb("#89B4FA"), lbl: "MEDIUM") }
      else { (bg: rgb("#172A24"), fg: rgb("#A6E3A1"), lbl: "LOW") }
    } else {
      if level == "crit" { (bg: rgb("#FEF2F2"), fg: rgb("#B91C1C"), lbl: "CRITICAL") }
      else if level == "high" { (bg: rgb("#FFF7ED"), fg: rgb("#C2410C"), lbl: "HIGH") }
      else if level == "med" { (bg: rgb("#EFF6FF"), fg: rgb("#1D4ED8"), lbl: "MEDIUM") }
      else { (bg: rgb("#F0FDF4"), fg: rgb("#15803D"), lbl: "LOW") }
    }
    box(
      fill: st.bg,
      radius: 3pt,
      inset: (x: 6pt, y: 2pt),
      text(size: 0.72em, weight: "bold", fill: st.fg, st.lbl),
    )
  }

  block(
    width: 100%,
    radius: radius,
    clip: true,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    breakable: true,
    {
      if title != none {
        block(
          width: 100%,
          fill: c-hdr,
          inset: (x: 12pt, y: 7pt),
          stroke: (bottom: 0.6pt + c-border),
          text(size: 0.8em, weight: "bold", tracking: 0.05em, fill: c-muted, upper(title)),
        )
      }
      table(
        columns: (auto, 1fr, auto, auto, auto),
        inset: (x: 9pt, y: 6pt),
        stroke: (_, y) => (bottom: 0.5pt + c-border),
        fill: (_, y) => if y == 0 { c-hdr } else { c-bg },
        table.header(
          text(size: 0.76em, weight: "bold", fill: c-muted, "ID"),
          text(size: 0.76em, weight: "bold", fill: c-muted, "Risk Factor"),
          text(size: 0.76em, weight: "bold", fill: c-muted, "Likelihood"),
          text(size: 0.76em, weight: "bold", fill: c-muted, "Impact"),
          text(size: 0.76em, weight: "bold", fill: c-muted, "Severity"),
        ),
        ..rows.map(r => (
          text(size: 0.82em, weight: "semibold", fill: c-muted, r.at("id", default: "")),
          text(size: 0.84em, fill: c-fg, r.at("risk", default: "")),
          text(size: 0.82em, fill: c-muted, r.at("likelihood", default: "")),
          text(size: 0.82em, fill: c-muted, r.at("impact", default: "")),
          badge(r.at("level", default: "low")),
        )).flatten(),
      )
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-hdr = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }
  let c-accent = if accent != auto { accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }

  set table(
    inset: (x: 9pt, y: 6pt),
    stroke: (_, y) => if y == 0 { (bottom: 1.2pt + c-accent) } else { (bottom: 0.5pt + c-border) },
    fill: (_, y) => if y == 0 { c-hdr } else { c-bg },
  )
  show table.cell: set text(fill: c-fg, size: 0.9em)
  show table.cell.where(y: 0): set text(weight: "bold", fill: c-accent)
  show table: it => block(width: 100%, radius: 4pt, clip: true, stroke: 0.6pt + c-border, it)

  body
}
