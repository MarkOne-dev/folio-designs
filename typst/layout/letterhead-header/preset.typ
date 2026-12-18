// typst/letterhead-header/preset.typ
#let letterhead-header(
  theme: "light", // "light" | "dark"
  organization: "INSTITUTIONAL MEMORANDUM",
  ref-id: none,
  to: none,
  from: none,
  date: none,
  subject: none,
  accent: auto,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }

  let rows = ()
  if to != none { rows.push(("TO:", to)) }
  if from != none { rows.push(("FROM:", from)) }
  if date != none { rows.push(("DATE:", date)) }
  if subject != none { rows.push(("SUBJECT:", subject)) }

  block(
    width: 100%,
    fill: c-bg,
    stroke: (top: 2.5pt + c-accent, bottom: 1.2pt + c-accent, left: 0.5pt + c-border, right: 0.5pt + c-border),
    inset: (x: 16pt, y: 12pt),
    breakable: false,
    {
      grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        text(size: 0.92em, weight: "bold", tracking: 0.1em, fill: c-accent, upper(organization)),
        if ref-id != none {
          text(size: 0.78em, weight: "medium", fill: c-muted, [REF: #ref-id])
        } else { [] },
      )
      if rows.len() > 0 {
        v(8pt)
        line(length: 100%, stroke: 0.5pt + c-border)
        v(8pt)
        grid(
          columns: (58pt, 1fr),
          row-gutter: 4pt,
          ..rows.map(((k, v)) => (
            text(size: 0.8em, weight: "bold", fill: c-muted, k),
            text(size: 0.88em, weight: if k == "SUBJECT:" { "semibold" } else { "regular" }, fill: c-fg, v),
          )).flatten(),
        )
      }
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  show heading.where(level: 1): it => letterhead-header(
    theme: theme,
    accent: accent,
    organization: it.body,
  )
  body
}
