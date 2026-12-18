// typst/clean-footer/sample.typ
#import "preset.typ": render-clean-footer

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let page-preview(theme, centered) = {
  let is-dark = theme == "dark"
  let bg = if is-dark { rgb("#1E1E2E") } else { white }
  let muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  block(
    width: 100%,
    radius: 6pt,
    fill: bg,
    stroke: 0.6pt + border,
    inset: (x: 16pt, y: 12pt),
    stack(
      dir: ttb,
      spacing: 12pt,
      text(size: 0.85em, fill: muted, [Minimalist footer layout for technical notes, articles, and lightweight reports.]),
      render-clean-footer(theme: theme, left-text: "Folio Design Notes", page-label: "Page 3", centered: centered),
    ),
  )
}

#stack(spacing: 10pt, page-preview("light", false), page-preview("dark", true))
