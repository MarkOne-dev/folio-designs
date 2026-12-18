// typst/comparison-grid/sample.typ
#import "preset.typ": comparison-grid

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let pros = (
  "Zero runtime dependencies",
  "Deterministic PDF output",
  "Supports light and dark tokens",
)
#let cons = (
  "Requires Typst 0.12+ compiler",
  "Manual preview regeneration",
)

#stack(
  spacing: 10pt,
  comparison-grid(theme: "light", left-items: pros, right-items: cons),
  comparison-grid(theme: "dark", left-items: pros, right-items: cons),
)
