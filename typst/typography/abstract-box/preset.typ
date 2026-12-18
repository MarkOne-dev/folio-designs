// typst/abstract-box/preset.typ
#let abstract-box(
  theme: "light", // "light" | "dark"
  title: "Abstract",
  keywords: (),
  classification: none,
  body,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-rule = if is-dark { rgb("#45475A") } else { rgb("#111111") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  block(
    width: 100%,
    fill: c-bg,
    stroke: (
      top: 1.2pt + c-rule,
      bottom: 1.2pt + c-rule,
      left: 0.5pt + c-border,
      right: 0.5pt + c-border,
    ),
    inset: (x: 16pt, y: 12pt),
    breakable: true,
    {
      align(center, text(size: 0.88em, weight: "bold", tracking: 0.1em, fill: c-fg, upper(title)))
      v(6pt)
      par(justify: true, text(size: 0.9em, fill: c-fg, body))
      if keywords.len() > 0 or classification != none {
        v(8pt)
        line(length: 100%, stroke: 0.5pt + c-border)
        v(5pt)
        if keywords.len() > 0 {
          text(size: 0.8em, fill: c-muted, [
            #strong(text(fill: c-fg, "Keywords: "))
            #keywords.join(", ")
          ])
        }
        if classification != none {
          if keywords.len() > 0 { v(2pt) }
          text(size: 0.8em, fill: c-muted, [
            #strong(text(fill: c-fg, "Classification: "))
            #classification
          ])
        }
      }
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  show quote.where(block: true): it => abstract-box(
    theme: theme,
    title: if it.attribution != none { it.attribution } else { "Abstract" },
    it.body,
  )
  body
}
