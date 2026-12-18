// typst/checklist/sample.typ
#import "preset.typ": checklist

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let tasks = (
  (label: "Define light and dark color tokens", state: "done"),
  (label: "Verify contrast ratios on PDF export", state: "doing"),
  (label: "Publish release notes to stakeholders", state: "todo"),
)

#stack(
  spacing: 10pt,
  checklist(theme: "light", title: "Release Readiness", items: tasks),
  checklist(theme: "dark", title: "Release Readiness", items: tasks),
)
