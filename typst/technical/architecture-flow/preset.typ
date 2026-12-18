// typst/technical/architecture-flow/preset.typ
#let architecture-flow(
  theme: "light", // "light" | "dark"
  title: none,
  nodes: (), // array of dictionaries: (label, sub: none, highlight: false)
  radius: 6pt,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-node = if is-dark { rgb("#181825") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if shared-accent != none { shared-accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 14pt, y: 12pt),
    breakable: false,
    {
      if title != none {
        text(size: 0.85em, weight: "semibold", fill: c-muted, title)
        v(8pt)
      }
      align(
        center,
        stack(
          dir: ltr,
          spacing: 6pt,
          ..nodes.enumerate().map(((idx, n)) => {
            let hl = n.at("highlight", default: false)
            let item = box(
              fill: c-node,
              stroke: if hl { 1.2pt + c-accent } else { 0.7pt + c-border },
              radius: 5pt,
              inset: (x: 10pt, y: 7pt),
              stack(
                dir: ttb,
                spacing: 2pt,
                align(center, text(size: 0.84em, weight: "semibold", fill: if hl { c-accent } else { c-fg }, n.at("label", default: ""))),
                if n.at("sub", default: none) != none {
                  align(center, text(size: 0.72em, fill: c-muted, n.at("sub")))
                },
              ),
            )
            if idx < nodes.len() - 1 {
              (item, align(horizon, text(size: 1.1em, weight: "bold", fill: c-accent, "→")))
            } else {
              (item,)
            }
          }).flatten(),
        ),
      )
    },
  )
}
