// typst/academic-table/sample.typ
#import "preset.typ": academic-table

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let sample-tbl = table(
  columns: (1.5fr, 1fr, 1fr, 1fr),
  align: (left, right, right, right),
  table.header([Model], [Accuracy (%)], [F1 Score], [Latency (ms)]),
  [Baseline Linear], [78.4], [0.76], [2.1],
  [Random Forest], [86.2], [0.85], [8.4],
  [Proposed Transformer], [93.7], [0.93], [14.2],
)

#stack(
  spacing: 10pt,
  academic-table(
    theme: "light",
    caption: [*Table 1.* Comparative evaluation across validation cohorts ($n = 1,240$).],
    note: "Note: Values represent 5-fold cross-validation means. Bold indicates best-in-class.",
    sample-tbl,
  ),
  academic-table(
    theme: "dark",
    caption: [*Table 1.* Comparative evaluation across validation cohorts ($n = 1,240$).],
    note: "Note: Values represent 5-fold cross-validation means. Bold indicates best-in-class.",
    sample-tbl,
  ),
)
