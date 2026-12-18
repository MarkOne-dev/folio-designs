// typst/exec-summary/preset.typ
#let exec-summary(
  theme: "light", // "light" | "dark"
  title: "Executive Summary",
  recommendation: none,
  takeaways: (),
  accent: auto,
  radius: 4pt,
  body,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-hdr = if is-dark { rgb("#181825") } else { rgb("#111111") }
  let c-hdr-fg = if is-dark { rgb("#CDD6F4") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }
  let c-rec-bg = if is-dark { rgb("#172A24") } else { rgb("#F0FDFA") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#A6E3A1") } else { rgb("#0F766E") }

  block(
    width: 100%,
    radius: radius,
    clip: true,
    fill: c-bg,
    stroke: 0.7pt + c-border,
    breakable: false,
    {
      block(
        width: 100%,
        fill: c-hdr,
        inset: (x: 14pt, y: 8pt),
        text(size: 0.85em, weight: "bold", tracking: 0.08em, fill: c-hdr-fg, upper(title)),
      )
      block(
        width: 100%,
        inset: (x: 14pt, y: 12pt),
        stack(
          dir: ttb,
          spacing: 8pt,
          text(size: 0.92em, fill: c-fg, body),
          if takeaways.len() > 0 {
            stack(
              dir: ttb,
              spacing: 4pt,
              text(size: 0.78em, weight: "bold", tracking: 0.05em, fill: c-muted, "KEY TAKEAWAYS"),
              ..takeaways.map(t => grid(
                columns: (10pt, 1fr),
                column-gutter: 6pt,
                text(weight: "bold", fill: c-accent, "▪"),
                text(size: 0.88em, fill: c-fg, t),
              )),
            )
          },
          if recommendation != none {
            block(
              width: 100%,
              radius: 3pt,
              fill: c-rec-bg,
              stroke: (left: 2.5pt + c-accent),
              inset: (x: 10pt, y: 7pt),
              text(size: 0.86em, fill: c-fg, [
                #strong(text(fill: c-accent, "Recommendation: "))
                #recommendation
              ]),
            )
          },
        ),
      )
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  let is-dark = theme == "dark"
  let c-accent = if accent != auto { accent } else if is-dark { rgb("#A6E3A1") } else { rgb("#0F766E") }
  show heading.where(level: 1): it => block(
    width: 100%,
    inset: (bottom: 4pt),
    stroke: (bottom: 1.5pt + c-accent),
    text(weight: "bold", fill: c-accent, it.body),
  )
  body
}
