// typst/media/gallery-grid/sample.typ
#import "preset.typ": gallery-grid

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let swatch(col) = rect(width: 100%, height: 26pt, radius: 3pt, fill: col)

#let subfigures = (
  ("(a) Baseline", swatch(rgb("#94A3B8"))),
  ("(b) Quantized", swatch(rgb("#0F766E"))),
  ("(c) Distilled", swatch(rgb("#6D28D9"))),
)

#stack(
  spacing: 10pt,
  gallery-grid(theme: "light", caption: [*Figure 3.* Visual comparison across model compression stages.], panels: subfigures),
  gallery-grid(theme: "dark", caption: [*Figure 3.* Visual comparison across model compression stages.], panels: subfigures),
)
