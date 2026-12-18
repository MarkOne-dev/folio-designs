// typst/citation-block/sample.typ
#import "preset.typ": citation-block

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let ref-entry = [Lamport, L. (1978) ‘Time, clocks, and the ordering of events in a distributed system’, *Communications of the ACM*, 21(7), pp. 558–565.]

#stack(
  spacing: 10pt,
  citation-block(
    theme: "light",
    style-label: "Harvard",
    quote-text: "The concept of one event happening before another is fundamental to reasoning about distributed computation.",
    reference: ref-entry,
    doi: "doi:10.1145/359545.359563",
  ),
  citation-block(
    theme: "dark",
    style-label: "Harvard",
    quote-text: "The concept of one event happening before another is fundamental to reasoning about distributed computation.",
    reference: ref-entry,
    doi: "doi:10.1145/359545.359563",
  ),
)
