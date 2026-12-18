// typst/tables/pricing-table/preset.typ
#let pricing-table(
  theme: "light", // "light" | "dark"
  plans: (), // array of dictionaries: (name, price, period: "/mo", featured: false, features: ())
  radius: 6pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-feat-bg = if is-dark { rgb("#181825") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }
  let c-accent = if is-dark { rgb("#89B4FA") } else { rgb("#111111") }

  grid(
    columns: (1fr,) * plans.len(),
    gutter: 8pt,
    ..plans.map(plan => {
      let feat = plan.at("featured", default: false)
      block(
        width: 100%,
        radius: radius,
        fill: if feat { c-feat-bg } else { c-bg },
        stroke: if feat { 1.4pt + c-accent } else { 0.6pt + c-border },
        inset: (x: 12pt, y: 12pt),
        breakable: false,
        stack(
          dir: ttb,
          spacing: 6pt,
          grid(
            columns: (1fr, auto),
            text(size: 0.88em, weight: "bold", fill: if feat { c-accent } else { c-fg }, plan.at("name", default: "")),
            if feat {
              box(
                fill: c-accent,
                radius: 3pt,
                inset: (x: 5pt, y: 1.5pt),
                text(size: 0.65em, weight: "bold", fill: if is-dark { rgb("#11111B") } else { white }, "RECOMMENDED"),
              )
            } else { [] },
          ),
          text(size: 1.35em, weight: "bold", fill: c-fg, [
            #plan.at("price", default: "")
            #text(size: 0.55em, weight: "regular", fill: c-muted, plan.at("period", default: ""))
          ]),
          line(length: 100%, stroke: 0.5pt + c-border),
          ..plan.at("features", default: ()).map(f => grid(
            columns: (10pt, 1fr),
            column-gutter: 5pt,
            text(size: 0.82em, weight: "bold", fill: c-accent, "✓"),
            text(size: 0.82em, fill: c-muted, f),
          )),
        ),
      )
    }),
  )
}

#let apply(theme: "light", accent: auto, body) = {
  let is-dark = theme == "dark"
  let c-accent = if accent != auto { accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }
  let c-hdr-fg = if is-dark { rgb("#11111B") } else { white }
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-alt = if is-dark { rgb("#181825") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  set table(
    inset: (x: 10pt, y: 7pt),
    stroke: 0.5pt + c-border,
    fill: (_, y) => if y == 0 { c-accent } else if calc.rem(y, 2) == 0 { c-alt } else { c-bg },
  )
  show table.cell: set text(fill: c-fg)
  show table.cell.where(y: 0): set text(fill: c-hdr-fg, weight: "bold")
  show table: it => block(width: 100%, radius: 6pt, clip: true, stroke: 0.8pt + c-accent, it)

  body
}
