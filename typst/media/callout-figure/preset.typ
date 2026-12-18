// typst/media/callout-figure/preset.typ
#let callout-figure(
  theme: "light", // "light" | "dark"
  title: none,
  annotations: (), // array of (title, desc) tuples
  radius: 6pt,
  figure-body,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-panel = if is-dark { rgb("#181825") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if shared-accent != none { shared-accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }
  let c-badge-fg = if is-dark { rgb("#11111B") } else { white }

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
          fill: c-panel,
          inset: (x: 12pt, y: 7pt),
          stroke: (bottom: 0.5pt + c-border),
          text(size: 0.85em, weight: "semibold", fill: c-fg, title),
        )
      }
      grid(
        columns: (1.1fr, 1fr),
        block(inset: 12pt, align(center + horizon, figure-body)),
        block(
          fill: c-panel,
          stroke: (left: 0.5pt + c-border),
          inset: 12pt,
          stack(
            dir: ttb,
            spacing: 8pt,
            ..annotations.enumerate().map(((idx, item)) => {
              let (t, d) = item
              grid(
                columns: (16pt, 1fr),
                column-gutter: 7pt,
                box(
                  width: 15pt,
                  height: 15pt,
                  radius: 99pt,
                  fill: c-accent,
                  align(center + horizon, text(size: 0.72em, weight: "bold", fill: c-badge-fg, str(idx + 1))),
                ),
                stack(
                  dir: ttb,
                  spacing: 1pt,
                  text(size: 0.84em, weight: "semibold", fill: c-fg, t),
                  text(size: 0.78em, fill: c-muted, d),
                ),
              )
            }),
          ),
        ),
      )
    },
  )
}
