// typst/typography/dropcap-lead/preset.typ
#let dropcap-lead(
  theme: "light", // "light" | "dark"
  letter: "T",
  lead-in: none,
  accent: auto,
  body,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#F38BA8") } else { rgb("#A51C30") }

  block(
    width: 100%,
    fill: c-bg,
    stroke: 0.5pt + c-border,
    inset: (x: 14pt, y: 12pt),
    breakable: true,
    grid(
      columns: (auto, 1fr),
      column-gutter: 8pt,
      align: (left + top, left + top),
      box(
        inset: (top: 1pt, right: 2pt),
        text(size: 2.6em, weight: "bold", fill: c-accent, letter),
      ),
      par(
        justify: true,
        text(size: 0.94em, fill: c-fg, [
          #if lead-in != none {
            text(weight: "semibold", tracking: 0.04em, smallcaps(lead-in))
            h(3pt)
          }
          #body
        ]),
      ),
    ),
  )
}

#let apply(theme: "light", accent: auto, body) = {
  let is-dark = theme == "dark"
  let c-accent = if accent != auto { accent } else if is-dark { rgb("#F38BA8") } else { rgb("#A51C30") }
  set par(justify: true, leading: 0.68em)
  show heading.where(level: 1): it => {
    v(1.2em, weak: true)
    text(weight: "bold", fill: c-accent, it)
    v(0.5em, weak: true)
  }
  body
}
