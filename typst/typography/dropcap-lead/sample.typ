// typst/typography/dropcap-lead/sample.typ
#import "preset.typ": dropcap-lead

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let intro = [architecture of modern technical monographs demands clarity at every level of hierarchy, from macro chapter openings down to inline typographic emphasis.]

#stack(
  spacing: 10pt,
  dropcap-lead(theme: "light", letter: "T", lead-in: "he visual", intro),
  dropcap-lead(theme: "dark", letter: "T", lead-in: "he visual", intro),
)
