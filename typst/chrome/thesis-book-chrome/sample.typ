// typst/thesis-book-chrome/sample.typ
#import "preset.typ": render-book-header

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let spread-preview(theme) = {
  let is-dark = theme == "dark"
  let bg = if is-dark { rgb("#1E1E2E") } else { white }
  let muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  grid(
    columns: (1fr, 1fr),
    gutter: 8pt,
    block(
      width: 100%,
      fill: bg,
      stroke: 0.6pt + border,
      inset: (x: 12pt, y: 10pt),
      stack(
        dir: ttb,
        spacing: 10pt,
        render-book-header(theme: theme, page-num: 24, thesis-title: "Consensus Protocols"),
        text(size: 0.8em, fill: muted, [Verso (even) page places the folio number on the outer-left edge.]),
      ),
    ),
    block(
      width: 100%,
      fill: bg,
      stroke: 0.6pt + border,
      inset: (x: 12pt, y: 10pt),
      stack(
        dir: ttb,
        spacing: 10pt,
        render-book-header(theme: theme, page-num: 25, chapter-title: "Ch. 3 · Safety Proofs"),
        text(size: 0.8em, fill: muted, [Recto (odd) page places the folio number on the outer-right edge.]),
      ),
    ),
  )
}

#stack(spacing: 10pt, spread-preview("light"), spread-preview("dark"))
