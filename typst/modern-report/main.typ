#import "../folio-components.typ": *

#set page(
  paper: "a4",
  margin: (top: 2.2cm, bottom: 2cm, left: 2.2cm, right: 2.2cm),
  header: folio-header(left: "Folio Designs", right: "Modern Report"),
  footer: folio-footer(left: "Documentation as code"),
)
#set text(font: "Libertinus Serif", size: 10.5pt)

#folio-cover(
  title: "Modern Report",
  subtitle: "A documentation-as-code preset",
  author: "Folio",
  date: "2026",
)
#pagebreak()
#folio-toc()
#pagebreak()

= Introduction

This preset demonstrates reusable document components for Folio.

#folio-callout(kind: "info", title: "About this preset")[
  Components are defined once and implemented per rendering engine.
]

= Implementation

#folio-section("Code example", level: 2)
#folio-code("#let hello = \\\"world\\\"", language: "typst")

#folio-section("Summary", level: 2)
#folio-quote[Good document design should be reusable, predictable, and readable.]
