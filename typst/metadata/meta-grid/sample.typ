// typst/meta-grid/sample.typ
#import "preset.typ": meta-grid

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let props = (
  ("Owner", "Core Infrastructure"),
  ("Reviewers", "Security, SRE"),
  ("Classification", "Internal"),
  ("Target Release", "Q1 2027"),
)

#stack(
  spacing: 10pt,
  meta-grid(theme: "light", title: "Document Properties", columns: 2, items: props),
  meta-grid(theme: "dark", title: "Document Properties", columns: 2, items: props),
)
