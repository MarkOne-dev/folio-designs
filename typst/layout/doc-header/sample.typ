// typst/doc-header/sample.typ
#import "preset.typ": doc-header

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#stack(
  spacing: 10pt,
  doc-header(
    theme: "light",
    eyebrow: "Technical RFC-014",
    title: "Distributed Cache Invalidation",
    subtitle: "Architecture proposal for low-latency edge synchronization across regions.",
    author: "Platform Team",
    date: "2026-12-18",
    version: "1.2.0",
    status: "Approved",
  ),
  doc-header(
    theme: "dark",
    eyebrow: "Technical RFC-014",
    title: "Distributed Cache Invalidation",
    subtitle: "Architecture proposal for low-latency edge synchronization across regions.",
    author: "Platform Team",
    date: "2026-12-18",
    version: "1.2.0",
    status: "Approved",
  ),
)
