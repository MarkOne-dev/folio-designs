// typst/api-endpoint/preset.typ
#let api-endpoint(
  theme: "light", // "light" | "dark"
  method: "GET",  // "GET" | "POST" | "PUT" | "PATCH" | "DELETE"
  path: "/v1/resource",
  summary: none,
  params: (), // array of dictionaries: (name, type, required: false, desc: "")
  radius: 6pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-header = if is-dark { rgb("#181825") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  let method-colors = if is-dark {
    (
      GET: (bg: rgb("#172A24"), fg: rgb("#A6E3A1")),
      POST: (bg: rgb("#1E293B"), fg: rgb("#89B4FA")),
      PUT: (bg: rgb("#2D2518"), fg: rgb("#F9E2AF")),
      PATCH: (bg: rgb("#272136"), fg: rgb("#CBA6F7")),
      DELETE: (bg: rgb("#2F1B24"), fg: rgb("#F38BA8")),
    )
  } else {
    (
      GET: (bg: rgb("#DCFCE7"), fg: rgb("#15803D")),
      POST: (bg: rgb("#DBEAFE"), fg: rgb("#1D4ED8")),
      PUT: (bg: rgb("#FEF3C7"), fg: rgb("#B45309")),
      PATCH: (bg: rgb("#EDE9FE"), fg: rgb("#6D28D9")),
      DELETE: (bg: rgb("#FEE2E2"), fg: rgb("#B91C1C")),
    )
  }

  let mc = method-colors.at(upper(method), default: method-colors.GET)

  block(
    width: 100%,
    radius: radius,
    clip: true,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    breakable: false,
    {
      block(
        width: 100%,
        fill: c-header,
        inset: (x: 12pt, y: 8pt),
        stroke: (bottom: 0.5pt + c-border),
        stack(
          dir: ltr,
          spacing: 8pt,
          box(
            fill: mc.bg,
            radius: 4pt,
            inset: (x: 7pt, y: 3pt),
            text(size: 0.78em, weight: "bold", fill: mc.fg, upper(method)),
          ),
          align(horizon, text(size: 0.92em, weight: "semibold", fill: c-fg, raw(path))),
        ),
      )
      block(
        width: 100%,
        inset: (x: 12pt, y: 10pt),
        stack(
          dir: ttb,
          spacing: 8pt,
          if summary != none {
            text(size: 0.9em, fill: c-muted, summary)
          },
          if params.len() > 0 {
            stack(
              dir: ttb,
              spacing: 5pt,
              ..params.map(p => {
                let req = p.at("required", default: false)
                grid(
                  columns: (auto, auto, 1fr),
                  column-gutter: 8pt,
                  align: (left + horizon, left + horizon, left + horizon),
                  text(size: 0.85em, weight: "semibold", fill: c-fg, raw(p.at("name", default: ""))),
                  text(size: 0.76em, fill: c-muted, [
                    #raw(p.at("type", default: "string"))
                    #if req { text(fill: if is-dark { rgb("#F38BA8") } else { rgb("#B91C1C") }, " *") }
                  ]),
                  text(size: 0.84em, fill: c-muted, p.at("desc", default: "")),
                )
              }),
            )
          },
        ),
      )
    },
  )
}
