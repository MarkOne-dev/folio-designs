// typst/citation-block/preset.typ
#let citation-block(
  theme: "light", // "light" | "dark"
  style-label: "HARVARD",
  quote-text: none,
  reference: "",
  doi: none,
  accent: auto,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#F38BA8") } else { rgb("#A51C30") }

  block(
    width: 100%,
    fill: c-bg,
    stroke: (left: 2.5pt + c-accent, rest: 0.5pt + c-border),
    inset: (x: 14pt, y: 11pt),
    breakable: false,
    stack(
      dir: ttb,
      spacing: 6pt,
      if style-label != none {
        text(size: 0.72em, weight: "bold", tracking: 0.08em, fill: c-accent, upper(style-label) + " CITATION")
      },
      if quote-text != none {
        text(size: 0.92em, style: "italic", fill: c-fg, [“#quote-text”])
      },
      block(
        inset: (left: 14pt),
        text(size: 0.84em, fill: c-muted, [
          #h(-14pt)
          #reference
          #if doi != none {
            [ #text(fill: c-accent, doi)]
          }
        ]),
      ),
    ),
  )
}

#let apply(theme: "light", accent: auto, body) = {
  show quote.where(block: true): it => citation-block(
    theme: theme,
    accent: accent,
    quote-text: it.body,
    reference: if it.attribution != none { it.attribution } else { "" },
  )
  body
}
