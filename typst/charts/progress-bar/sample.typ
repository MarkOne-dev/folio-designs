// typst/progress-bar/sample.typ
#import "preset.typ": progress-bar

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let goals = (
  (label: "Literature Review", value: 100, total: 100, tone: "success"),
  (label: "Experimental Benchmarks", value: 72, total: 100, tone: "accent"),
  (label: "Statistical Validation", value: 45, total: 100, tone: "warn"),
)

#stack(
  spacing: 10pt,
  progress-bar(theme: "light", title: "Thesis Milestone Completion", items: goals),
  progress-bar(theme: "dark", title: "Thesis Milestone Completion", items: goals),
)
