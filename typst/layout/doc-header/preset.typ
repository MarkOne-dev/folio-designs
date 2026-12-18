// typst/doc-header/preset.typ
#let doc-header(
  theme: "light", // "light" | "dark"
  eyebrow: none,
  title: "Document Title",
  subtitle: none,
  author: none,
  date: none,
  version: none,
  status: none,
  accent: auto,
  radius: 6pt,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { rgb("#FAFAFA") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }
  let c-pill-bg = if is-dark { rgb("#313244") } else { rgb("#F4F4F5") }

  let meta-items = ()
  if author != none { meta-items.push([Author: #strong(text(fill: c-fg, author))]) }
  if date != none { meta-items.push([Date: #strong(text(fill: c-fg, date))]) }
  if version != none { meta-items.push([Version: #strong(text(fill: c-fg, version))]) }

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: (
      top: 3pt + c-accent,
      rest: 0.6pt + c-border,
    ),
    inset: (x: 16pt, y: 14pt),
    breakable: false,
    {
      if eyebrow != none or status != none {
        grid(
          columns: (1fr, auto),
          align: (left + horizon, right + horizon),
          if eyebrow != none {
            text(size: 0.78em, weight: "semibold", tracking: 0.08em, fill: c-accent, upper(eyebrow))
          } else { [] },
          if status != none {
            box(
              fill: c-pill-bg,
              stroke: 0.5pt + c-border,
              radius: 99pt,
              inset: (x: 8pt, y: 3pt),
              text(size: 0.75em, weight: "semibold", fill: c-accent, upper(status)),
            )
          } else { [] },
        )
        v(6pt)
      }

      text(size: 1.55em, weight: "bold", fill: c-fg, title)

      if subtitle != none {
        v(4pt)
        text(size: 0.98em, fill: c-muted, subtitle)
      }

      if meta-items.len() > 0 {
        v(10pt)
        line(length: 100%, stroke: 0.5pt + c-border)
        v(8pt)
        text(
          size: 0.82em,
          fill: c-muted,
          meta-items.join(h(12pt) + text(fill: c-border)[|] + h(12pt)),
        )
      }
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  show heading.where(level: 1): it => doc-header(
    theme: theme,
    accent: accent,
    title: it.body,
  )
  body
}
