// typst/figure-frame/preset.typ
#let figure-frame(
  theme: "light", // "light" | "dark"
  label: none,
  caption: none,
  radius: 6pt,
  padding: 10pt,
  body,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-footer = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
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
        inset: padding,
        align(center, body),
      )
      if label != none or caption != none {
        block(
          width: 100%,
          fill: c-footer,
          inset: (x: 12pt, y: 7pt),
          stroke: (top: 0.5pt + c-border),
          text(
            size: 0.84em,
            fill: c-muted,
            [
              #if label != none { strong(text(fill: c-fg, label + ": ")) }
              #if caption != none { caption }
            ],
          ),
        )
      }
    },
  )
}
