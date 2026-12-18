// typst/theorem-box/preset.typ
#let theorem-box(
  theme: "light", // "light" | "dark"
  kind: "Theorem", // "Theorem" | "Lemma" | "Definition" | "Proposition" | "Proof" | "Corollary"
  number: none,
  title: none,
  qed: false,
  accent: auto,
  body,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#CBA6F7") } else { rgb("#111111") }

  let header-text = kind + if number != none { " " + str(number) } else { "" } + if title != none { " (" + title + ")" } else { "" } + "."
  let is-proof = lower(kind) == "proof"

  block(
    width: 100%,
    fill: c-bg,
    stroke: (
      left: 2pt + c-accent,
      rest: 0.5pt + c-border,
    ),
    inset: (x: 12pt, y: 9pt),
    breakable: true,
    {
      text(
        size: 0.92em,
        fill: c-fg,
        [
          #text(
            weight: if is-proof { "medium" } else { "bold" },
            style: if is-proof { "italic" } else { "normal" },
            fill: c-accent,
            header-text,
          )
          #h(4pt)
          #text(
            style: if is-proof { "normal" } else { "italic" },
            body,
          )
          #if qed {
            h(1fr)
            text(fill: c-accent, "□")
          }
        ],
      )
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  show quote.where(block: true): it => theorem-box(
    theme: theme,
    kind: if it.attribution != none { it.attribution } else { "Note" },
    accent: accent,
    it.body,
  )
  body
}
