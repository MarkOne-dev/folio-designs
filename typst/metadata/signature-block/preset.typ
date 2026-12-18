// typst/signature-block/preset.typ
#let signature-block(
  theme: "light", // "light" | "dark"
  columns: 2,
  title: none,
  signers: (), // array of dictionaries: (name, role, date: none)
  radius: 4pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }
  let c-line = if is-dark { rgb("#585B70") } else { rgb("#71717A") }

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 14pt, y: 12pt),
    breakable: false,
    {
      if title != none {
        text(size: 0.8em, weight: "bold", tracking: 0.06em, fill: c-muted, upper(title))
        v(10pt)
      }
      grid(
        columns: (1fr,) * columns,
        column-gutter: 18pt,
        row-gutter: 16pt,
        ..signers.map(s => {
          let name = s.at("name", default: "")
          let role = s.at("role", default: "")
          let date = s.at("date", default: none)
          stack(
            dir: ttb,
            spacing: 3pt,
            v(18pt),
            line(length: 100%, stroke: 0.7pt + c-line),
            v(2pt),
            text(size: 0.88em, weight: "semibold", fill: c-fg, name),
            text(size: 0.78em, fill: c-muted, role),
            if date != none {
              text(size: 0.74em, fill: c-muted, [Date: #date])
            },
          )
        }),
      )
    },
  )
}
