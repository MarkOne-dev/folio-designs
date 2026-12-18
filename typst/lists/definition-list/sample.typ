// typst/lists/definition-list/sample.typ
#import "preset.typ": definition-list

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let glossary = (
  ("Linearizability", "Strongest single-object consistency model ensuring real-time ordering."),
  ("Quorum", "Minimum number of replicas required to commit a state transition."),
  ("Epoch", "Monotonically increasing logical period governing leader leases."),
)

#stack(
  spacing: 10pt,
  definition-list(theme: "light", title: "Nomenclature & Glossary", entries: glossary),
  definition-list(theme: "dark", title: "Nomenclature & Glossary", entries: glossary),
)
