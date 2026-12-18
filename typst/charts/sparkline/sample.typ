// typst/sparkline/sample.typ
#import "preset.typ": sparkline-card

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let series = (18, 22, 19, 27, 25, 34, 31, 42, 48)

#stack(
  spacing: 10pt,
  sparkline-card(theme: "light", title: "Monthly Active Researchers", value: "4,820", delta: "+14.2%", data: series),
  sparkline-card(theme: "dark", title: "Monthly Active Researchers", value: "4,820", delta: "+14.2%", data: series),
)
