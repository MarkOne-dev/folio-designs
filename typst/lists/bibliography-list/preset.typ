// typst/lists/bibliography-list/preset.typ
#let bibliography-list(
  theme: "light", // "light" | "dark"
  title: "References",
  numbered: false,
  entries: (),
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  block(
    width: 100%,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 16pt, y: 12pt),
    breakable: true,
    {
      if title != none {
        text(size: 0.92em, weight: "bold", tracking: 0.05em, fill: c-fg, upper(title))
        v(4pt)
        line(length: 100%, stroke: 0.8pt + c-fg)
        v(8pt)
      }
      stack(
        dir: ttb,
        spacing: 6pt,
        ..entries.enumerate().map(((idx, ref)) => {
          if numbered {
            grid(
              columns: (22pt, 1fr),
              column-gutter: 6pt,
              text(size: 0.84em, weight: "semibold", fill: c-muted, [\[#(idx + 1)\]]),
              text(size: 0.84em, fill: c-fg, ref),
            )
          } else {
            block(
              inset: (left: 16pt),
              text(size: 0.84em, fill: c-fg, [#h(-16pt)#ref]),
            )
          }
        }),
      )
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  let is-dark = theme == "dark"
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  show bibliography: set par(leading: 0.65em)
  show bibliography: set text(size: 0.9em, fill: c-fg)
  body
}
