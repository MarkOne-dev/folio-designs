// typst/heatmap-grid/sample.typ
#import "preset.typ": heatmap-grid

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let rows = ("US-East", "EU-West", "AP-South")
#let cols = ("Q1", "Q2", "Q3", "Q4")
#let matrix = (
  (92, 85, 78, 95),
  (64, 72, 88, 81),
  (22, 41, 58, 69),
)

#stack(
  spacing: 10pt,
  heatmap-grid(theme: "light", title: "Regional Adoption Score (%)", row-labels: rows, col-labels: cols, values: matrix),
  heatmap-grid(theme: "dark", title: "Regional Adoption Score (%)", row-labels: rows, col-labels: cols, values: matrix),
)
