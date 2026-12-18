// typst/badges/tag-cloud/preset.typ
#let tag-cloud(
  theme: "light", // "light" | "dark"
  title: none,
  tags: (), // array of strings or (label, count) tuples
  radius: 6pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-chip = if is-dark { rgb("#313244") } else { rgb("#F4F4F5") }
  let c-border = if is-dark { rgb("#45475A") } else { rgb("#E4E4E7") }

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 12pt, y: 10pt),
    breakable: false,
    {
      if title != none {
        text(size: 0.78em, weight: "semibold", tracking: 0.05em, fill: c-muted, upper(title))
        v(6pt)
      }
      box(
        width: 100%,
        tags.map(t => {
          let is-pair = type(t) == array
          let lbl = if is-pair { t.at(0) } else { t }
          let cnt = if is-pair and t.len() > 1 { t.at(1) } else { none }
          box(
            fill: c-chip,
            stroke: 0.5pt + c-border,
            radius: 99pt,
            inset: (x: 8pt, y: 3pt),
            text(size: 0.8em, fill: c-fg, [
              #lbl
              #if cnt != none {
                h(4pt)
                text(weight: "semibold", fill: c-muted, str(cnt))
              }
            ]),
          )
        }).join(h(5pt))
      )
    },
  )
}
