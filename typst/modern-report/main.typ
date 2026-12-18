#import "../folio-components.typ": *

#set page(
  paper: "a4",
  margin: (top: 1.8cm, bottom: 1.8cm, left: 2.4cm, right: 2.4cm),
  header: folio-header(left: "FOLIO / DOCUMENT SYSTEM", right: "MODERN REPORT"),
  footer: folio-footer(left: "Design principles for documentation teams", right: ""),
)
#set text(font: "Libertinus Serif", size: 10.5pt, fill: ink)
#set par(leading: 0.72em, justify: true)
#show heading.where(level: 1): set text(size: 21pt, weight: "bold", fill: ink)
#show heading.where(level: 2): set text(size: 14pt, weight: "bold", fill: accent)
#show heading.where(level: 1): it => block(above: 1.4em, below: 0.7em)[
  text(size: 8pt, weight: "bold", fill: accent, tracking: 1pt)[SECTION]
  v(0.2cm)
  it
]

#folio-cover(
  title: "Modern Report",
  subtitle: "A restrained system for technical communication",
  author: "Folio Design Team",
  date: "17 December 2026",
)

#folio-toc()
#pagebreak()

= The case for designed documentation

Documentation is not a container for information. It is the interface through which a team makes decisions, shares context, and preserves operational memory.

#folio-callout(kind: "success", title: "Design principle")[
  A document should make the next action obvious — whether that action is reading, deciding, implementing, or reviewing.
]

== A visual contract

A good preset makes the right things easy to scan. It gives structure to long pages without competing with the content, and it uses emphasis only when emphasis carries meaning.

#folio-table(
  (1.2fr, 1fr, 1fr),
  (
    [*Concern*], [*Decision*], [*Signal*],
    [Hierarchy], [Clear section rhythm], [Scale and whitespace],
    [Navigation], [Stable page context], [Header and footer],
    [Emphasis], [Semantic callouts], [Color and weight],
  ),
)

= A system, not a skin

The preset is built from a small vocabulary of components. Each component has a clear role, a controlled visual weight, and an implementation for every supported rendering engine.

== Component anatomy

#folio-callout(kind: "warning", title: "Implementation note")[
  Components should expose intent — `warning`, `success`, and `info` — rather than forcing authors to choose arbitrary colors.
]

#folio-code("#let folio-callout(body, kind: \"info\") = { ... }", language: "typst")

#folio-quote(author: "Folio principles")[
  Consistency is not repetition. It is the quiet confidence that every part belongs to the same system.
]

= Adoption checklist

- Define the document intent before choosing a preset.
- Use one primary accent and reserve it for meaning.
- Keep examples short enough to scan and real enough to trust.
- Treat the footer, table of contents, and references as part of the design.

#folio-bibliography((
  [Folio Design Principles. Internal working paper, 2026.],
  [Documentation Systems for Product Teams. Folio Research, 2025.],
  [Typesetting as an Information Architecture. Design Systems Review, 2024.],
))
