// typst/bar-chart/sample.typ
#import "preset.typ": bar-chart

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let dataset = (
  ("Auth Service", 92),
  ("API Gateway", 84),
  ("Search Index", 67),
  ("Batch Worker", 45),
)

#stack(
  spacing: 10pt,
  bar-chart(theme: "light", title: "Cache Hit Ratio by Service", unit: "%", max-val: 100, data: dataset),
  bar-chart(theme: "dark", title: "Cache Hit Ratio by Service", unit: "%", max-val: 100, data: dataset),
)
