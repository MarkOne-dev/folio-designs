// typst/kpi-cards/sample.typ
#import "preset.typ": kpi-cards

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let metrics = (
  (label: "Availability", value: "99.98%", delta: "+0.04%", trend: "up", note: "Last 30 days"),
  (label: "P95 Latency", value: "18 ms", delta: "-6 ms", trend: "up", note: "Edge gateway"),
  (label: "Error Rate", value: "0.14%", delta: "+0.03%", trend: "down", note: "2xx/5xx ratio"),
)

#stack(
  spacing: 10pt,
  kpi-cards(theme: "light", items: metrics),
  kpi-cards(theme: "dark", items: metrics),
)
