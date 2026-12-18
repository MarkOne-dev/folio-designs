// typst/quote-card/preset.typ
#let quote-card(
  theme: "dark", // "dark" | "light"
  bg: auto,
  accent: auto,
  border: auto,
  fg: auto,
  muted: auto,
  radius: 6pt,
  author: none,
  source: none,
  body,
) = context {
  let is-light = theme == "light"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if bg != auto { bg } else if is-light { rgb("#FAFAFA") } else { rgb("#1E1E2E") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-light { rgb("#111111") } else { rgb("#CBA6F7") }
  let c-border = if border != auto { border } else if is-light { rgb("#E4E4E7") } else { rgb("#313244") }
  let c-fg = if fg != auto { fg } else if is-light { rgb("#18181B") } else { rgb("#CDD6F4") }
  let c-muted = if muted != auto { muted } else if is-light { rgb("#52525B") } else { rgb("#A6ADC8") }

  block(
    width: 100%,
    radius: radius,
    clip: true,
    fill: c-bg,
    stroke: (
      left: 3pt + c-accent,
      rest: 0.6pt + c-border,
    ),
    inset: (left: 14pt, right: 14pt, top: 11pt, bottom: 11pt),
    breakable: true,
    {
      stack(
        dir: ttb,
        spacing: 6pt,
        text(
          size: 0.96em,
          style: "italic",
          fill: c-fg,
          body,
        ),
        if author != none or source != none {
          text(
            size: 0.82em,
            fill: c-muted,
            [
              —
              #if author != none { strong(text(fill: c-accent, author)) }
              #if author != none and source != none { [, ] }
              #if source != none { text(style: "italic", source) }
            ],
          )
        },
      )
    },
  )
}

#let apply(
  theme: "dark", // "dark" | "light"
  accent: auto,
  body,
) = {
  show quote.where(block: true): it => quote-card(
    theme: theme,
    accent: accent,
    author: it.attribution,
    it.body,
  )
  body
}

#let apply-quote-card = apply
