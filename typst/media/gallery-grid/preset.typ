// typst/media/gallery-grid/preset.typ
#let gallery-grid(
  theme: "light", // "light" | "dark"
  columns: 3,
  caption: none,
  panels: (), // array of (label, content) tuples
  radius: 6pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-panel = if is-dark { rgb("#181825") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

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
        inset: 10pt,
        grid(
          columns: (1fr,) * columns,
          gutter: 8pt,
          ..panels.map(((lbl, body)) => block(
            width: 100%,
            radius: 4pt,
            fill: c-panel,
            stroke: 0.5pt + c-border,
            inset: 8pt,
            stack(
              dir: ttb,
              spacing: 6pt,
              align(center, body),
              align(center, text(size: 0.78em, weight: "semibold", fill: c-muted, lbl)),
            ),
          )),
        ),
      )
      if caption != none {
        block(
          width: 100%,
          fill: c-panel,
          stroke: (top: 0.5pt + c-border),
          inset: (x: 12pt, y: 7pt),
          text(size: 0.82em, fill: c-fg, caption),
        )
      }
    },
  )
}
