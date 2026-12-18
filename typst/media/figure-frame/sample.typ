// typst/figure-frame/sample.typ
#import "preset.typ": figure-frame

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let diagram(theme) = {
  let is-dark = theme == "dark"
  let box-fill = if is-dark { rgb("#313244") } else { rgb("#F4F4F5") }
  let box-stroke = if is-dark { rgb("#89B4FA") } else { rgb("#111111") }
  let fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }

  stack(
    dir: ltr,
    spacing: 10pt,
    box(fill: box-fill, stroke: 0.8pt + box-stroke, radius: 4pt, inset: (x: 10pt, y: 6pt), text(fill: fg, "Client")),
    align(horizon, text(fill: fg, "→")),
    box(fill: box-fill, stroke: 0.8pt + box-stroke, radius: 4pt, inset: (x: 10pt, y: 6pt), text(fill: fg, "API Gateway")),
    align(horizon, text(fill: fg, "→")),
    box(fill: box-fill, stroke: 0.8pt + box-stroke, radius: 4pt, inset: (x: 10pt, y: 6pt), text(fill: fg, "Cache")),
  )
}

#stack(
  spacing: 10pt,
  figure-frame(
    theme: "light",
    label: "Figure 1",
    caption: "Request flow through the edge caching layer.",
    diagram("light"),
  ),
  figure-frame(
    theme: "dark",
    label: "Figure 1",
    caption: "Request flow through the edge caching layer.",
    diagram("dark"),
  ),
)
