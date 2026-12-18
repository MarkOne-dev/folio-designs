// typst/badges/priority-badge/sample.typ
#import "preset.typ": priority-badge

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let row(theme) = {
  let is-dark = theme == "dark"
  block(
    width: 100%,
    radius: 6pt,
    fill: if is-dark { rgb("#1E1E2E") } else { white },
    stroke: 0.6pt + if is-dark { rgb("#313244") } else { rgb("#E4E4E7") },
    inset: 12pt,
    stack(
      dir: ltr,
      spacing: 8pt,
      priority-badge(theme: theme, level: "P0"),
      priority-badge(theme: theme, level: "P1"),
      priority-badge(theme: theme, level: "P2"),
      priority-badge(theme: theme, level: "P3"),
    ),
  )
}

#stack(spacing: 10pt, row("light"), row("dark"))
