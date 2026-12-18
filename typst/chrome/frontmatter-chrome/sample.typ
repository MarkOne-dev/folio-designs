// typst/frontmatter-chrome/sample.typ
#import "preset.typ": render-frontmatter-footer

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let page-preview(theme, numeral) = {
  let is-dark = theme == "dark"
  let bg = if is-dark { rgb("#1E1E2E") } else { white }
  let muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  block(
    width: 100%,
    fill: bg,
    stroke: 0.6pt + border,
    inset: (x: 16pt, y: 12pt),
    stack(
      dir: ttb,
      spacing: 12pt,
      text(size: 0.85em, fill: muted, [Front-matter layout with suppressed header and centered Roman numerals for abstracts, dedications, and tables of contents.]),
      render-frontmatter-footer(theme: theme, roman-numeral: numeral, section-note: "Preliminary Pages"),
    ),
  )
}

#stack(spacing: 10pt, page-preview("light", "III"), page-preview("dark", "IV"))
