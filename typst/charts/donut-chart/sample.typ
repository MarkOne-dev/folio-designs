// typst/donut-chart/sample.typ
#import "preset.typ": donut-chart

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let breakdown = (
  (label: "Compute", value: 48),
  (label: "Storage", value: 27),
  (label: "Network", value: 15),
  (label: "Observability", value: 10),
)

#stack(
  spacing: 10pt,
  donut-chart(theme: "light", title: "Infrastructure Cost Allocation", center-value: "$42k", center-label: "Monthly", segments: breakdown),
  donut-chart(theme: "dark", title: "Infrastructure Cost Allocation", center-value: "$42k", center-label: "Monthly", segments: breakdown),
)
