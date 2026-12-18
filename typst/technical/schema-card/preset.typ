// typst/technical/schema-card/preset.typ
#let schema-card(
  theme: "light", // "light" | "dark"
  entity: "users",
  fields: (), // array of dictionaries: (name, type, tag: none, desc: "")
  radius: 6pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-hdr = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if is-dark { rgb("#CBA6F7") } else { rgb("#6D28D9") }

  block(
    width: 100%,
    radius: radius,
    clip: true,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    breakable: true,
    {
      block(
        width: 100%,
        fill: c-hdr,
        inset: (x: 12pt, y: 7pt),
        stroke: (bottom: 0.5pt + c-border),
        grid(
          columns: (1fr, auto),
          text(size: 0.88em, weight: "bold", fill: c-fg, raw(entity)),
          text(size: 0.74em, weight: "semibold", fill: c-muted, "SCHEMA"),
        ),
      )
      block(
        width: 100%,
        inset: (x: 12pt, y: 8pt),
        stack(
          dir: ttb,
          spacing: 5pt,
          ..fields.map(f => {
            let tag = f.at("tag", default: none)
            grid(
              columns: (95pt, 70pt, 1fr),
              column-gutter: 8pt,
              align: (left + horizon, left + horizon, left + horizon),
              text(size: 0.84em, weight: "semibold", fill: c-fg, [
                #raw(f.at("name", default: ""))
                #if tag != none {
                  h(4pt)
                  text(size: 0.78em, weight: "bold", fill: c-accent, tag)
                }
              ]),
              text(size: 0.8em, fill: c-muted, raw(f.at("type", default: ""))),
              text(size: 0.82em, fill: c-muted, f.at("desc", default: "")),
            )
          }),
        ),
      )
    },
  )
}
