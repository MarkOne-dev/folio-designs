// typst/academic-running-head/sample.typ
#import "preset.typ": render-academic-header, render-academic-footer

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let page-preview(theme) = {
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
      render-academic-header(theme: theme, section-title: "Chapter 2. Experimental Setup", short-title: "Byzantine Fault Tolerance"),
      text(size: 0.88em, fill: muted, [Classic academic running head with small-caps short title, italicized active chapter, and centered folio numbering.]),
      render-academic-footer(theme: theme, page-label: "14"),
    ),
  )
}

#stack(spacing: 10pt, page-preview("light"), page-preview("dark"))
