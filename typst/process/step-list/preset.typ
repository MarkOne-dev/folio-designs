// typst/step-list/preset.typ
#let step-list(
  theme: "light", // "light" | "dark"
  accent: auto,
  radius: 6pt,
  steps: (), // array of dictionaries: (title, body)
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#CBA6F7") } else { rgb("#111111") }
  let c-badge-fg = if is-dark { rgb("#11111B") } else { white }

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 14pt, y: 12pt),
    stack(
      dir: ttb,
      spacing: 9pt,
      ..steps.enumerate().map(((idx, step)) => {
        grid(
          columns: (20pt, 1fr),
          column-gutter: 10pt,
          align: (left + top, left + top),
          box(
            width: 18pt,
            height: 18pt,
            radius: 99pt,
            fill: c-accent,
            align(center + horizon, text(size: 0.78em, weight: "bold", fill: c-badge-fg, str(idx + 1))),
          ),
          stack(
            dir: ttb,
            spacing: 2pt,
            text(size: 0.94em, weight: "semibold", fill: c-fg, step.at("title", default: "")),
            text(size: 0.86em, fill: c-muted, step.at("body", default: "")),
          ),
        )
      }),
    ),
  )
}
