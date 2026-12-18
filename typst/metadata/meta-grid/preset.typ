// typst/meta-grid/preset.typ
#let meta-grid(
  theme: "light", // "light" | "dark"
  columns: 2,
  title: none,
  radius: 6pt,
  items: (), // array of (key, value) tuples
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { rgb("#FAFAFA") }
  let c-header = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  block(
    width: 100%,
    radius: radius,
    clip: true,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    breakable: false,
    {
      if title != none {
        block(
          width: 100%,
          fill: c-header,
          inset: (x: 12pt, y: 7pt),
          stroke: (bottom: 0.5pt + c-border),
          text(size: 0.8em, weight: "semibold", tracking: 0.06em, fill: c-muted, upper(title)),
        )
      }
      block(
        width: 100%,
        inset: (x: 12pt, y: 10pt),
        grid(
          columns: (1fr,) * columns,
          column-gutter: 14pt,
          row-gutter: 9pt,
          ..items.map(pair => {
            let (k, v) = pair
            stack(
              dir: ttb,
              spacing: 2pt,
              text(size: 0.76em, weight: "medium", tracking: 0.03em, fill: c-muted, upper(k)),
              text(size: 0.92em, weight: "semibold", fill: c-fg, v),
            )
          }),
        ),
      )
    },
  )
}
