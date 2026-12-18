// typst/thesis-cover/preset.typ
#let thesis-cover(
  theme: "light", // "light" | "dark"
  institution: "HARVARD UNIVERSITY",
  department: none,
  doc-type: "Doctoral Dissertation",
  title: "Thesis Title",
  subtitle: none,
  author: "Author Name",
  advisor: none,
  date: none,
  identifier: none,
  accent: auto,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-rule = if is-dark { rgb("#45475A") } else { rgb("#D4D4D8") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#F38BA8") } else { rgb("#A51C30") }

  block(
    width: 100%,
    fill: c-bg,
    stroke: 0.6pt + c-rule,
    inset: (x: 20pt, y: 18pt),
    breakable: false,
    align(center, {
      text(size: 0.85em, weight: "bold", tracking: 0.14em, fill: c-accent, upper(institution))
      if department != none {
        v(2pt)
        text(size: 0.8em, tracking: 0.04em, fill: c-muted, department)
      }

      v(10pt)
      line(length: 40%, stroke: 0.8pt + c-accent)
      v(10pt)

      if doc-type != none {
        text(size: 0.78em, style: "italic", fill: c-muted, doc-type)
        v(5pt)
      }

      text(size: 1.45em, weight: "bold", fill: c-fg, title)

      if subtitle != none {
        v(4pt)
        text(size: 0.95em, style: "italic", fill: c-muted, subtitle)
      }

      v(12pt)
      line(length: 100%, stroke: 0.5pt + c-rule)
      v(9pt)

      text(size: 0.92em, weight: "semibold", fill: c-fg, author)
      if advisor != none {
        v(2pt)
        text(size: 0.8em, fill: c-muted, [Advisor: #advisor])
      }
      if date != none or identifier != none {
        v(5pt)
        text(
          size: 0.76em,
          fill: c-muted,
          (date, identifier).filter(x => x != none).join("  ·  "),
        )
      }
    }),
  )
}

#let apply(theme: "light", accent: auto, body) = {
  show heading.where(level: 1): it => thesis-cover(
    theme: theme,
    accent: accent,
    title: it.body,
  )
  body
}
