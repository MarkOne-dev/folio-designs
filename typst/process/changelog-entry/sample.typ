// typst/changelog-entry/sample.typ
#import "preset.typ": changelog-entry

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let history = (
  (version: "v1.2", date: "2026-12-18", author: "E. Vance", summary: "Added formal theorem and citation presets."),
  (version: "v1.1", date: "2026-12-04", author: "M. Thorne", summary: "Standardized dark-mode contrast tokens."),
  (version: "v1.0", date: "2026-11-15", author: "Platform", summary: "Initial controlled release."),
)

#stack(
  spacing: 10pt,
  changelog-entry(theme: "light", entries: history),
  changelog-entry(theme: "dark", entries: history),
)
