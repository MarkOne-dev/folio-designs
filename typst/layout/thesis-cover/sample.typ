// typst/thesis-cover/sample.typ
#import "preset.typ": thesis-cover

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#stack(
  spacing: 10pt,
  thesis-cover(
    theme: "light",
    institution: "Harvard University",
    department: "School of Engineering and Applied Sciences",
    doc-type: "Research Monograph",
    title: "Formal Verification of Distributed Consensus Protocols",
    subtitle: "Safety and Liveness Guarantees under Byzantine Faults",
    author: "Elena Vance, Ph.D. Candidate",
    advisor: "Prof. Marcus Thorne",
    date: "December 2026",
    identifier: "DOI: 10.1000/182",
  ),
  thesis-cover(
    theme: "dark",
    institution: "Harvard University",
    department: "School of Engineering and Applied Sciences",
    doc-type: "Research Monograph",
    title: "Formal Verification of Distributed Consensus Protocols",
    subtitle: "Safety and Liveness Guarantees under Byzantine Faults",
    author: "Elena Vance, Ph.D. Candidate",
    advisor: "Prof. Marcus Thorne",
    date: "December 2026",
    identifier: "DOI: 10.1000/182",
  ),
)
