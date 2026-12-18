// typst/badges/tag-cloud/sample.typ
#import "preset.typ": tag-cloud

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let topics = (
  ("Distributed Systems", 14),
  ("Typst", 9),
  ("Formal Methods", 6),
  ("Zero-Knowledge", 4),
  ("Observability", 11),
  ("Cloud Native", 8),
)

#stack(
  spacing: 10pt,
  tag-cloud(theme: "light", title: "Research Topics", tags: topics),
  tag-cloud(theme: "dark", title: "Research Topics", tags: topics),
)
