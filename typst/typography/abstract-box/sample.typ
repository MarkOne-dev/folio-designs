// typst/abstract-box/sample.typ
#import "preset.typ": abstract-box

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let text-body = [
  We present a deterministic model for multi-region state replication that reduces tail-latency variance by 38% under asymmetric network partitions without sacrificing linearizability.
]

#stack(
  spacing: 10pt,
  abstract-box(
    theme: "light",
    keywords: ("Consensus", "Linearizability", "Distributed Systems", "Formal Methods"),
    classification: "ACM CCS: C.2.4; D.4.5",
    text-body,
  ),
  abstract-box(
    theme: "dark",
    keywords: ("Consensus", "Linearizability", "Distributed Systems", "Formal Methods"),
    classification: "ACM CCS: C.2.4; D.4.5",
    text-body,
  ),
)
