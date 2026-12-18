// typst/signature-block/sample.typ
#import "preset.typ": signature-block

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let committee = (
  (name: "Dr. Elena Vance", role: "Principal Investigator", date: "2026-12-18"),
  (name: "Prof. Marcus Thorne", role: "Thesis Committee Chair", date: "2026-12-18"),
)

#stack(
  spacing: 10pt,
  signature-block(theme: "light", title: "Approval & Sign-Off", signers: committee),
  signature-block(theme: "dark", title: "Approval & Sign-Off", signers: committee),
)
