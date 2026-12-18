// typst/letterhead-header/sample.typ
#import "preset.typ": letterhead-header

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#stack(
  spacing: 10pt,
  letterhead-header(
    theme: "light",
    organization: "Office of Research Compliance",
    ref-id: "MEM-2026-084",
    to: "Department Chairs & Principal Investigators",
    from: "Institutional Review Board",
    date: "December 18, 2026",
    subject: "Updated Data Retention Policy for Funded Studies",
  ),
  letterhead-header(
    theme: "dark",
    organization: "Office of Research Compliance",
    ref-id: "MEM-2026-084",
    to: "Department Chairs & Principal Investigators",
    from: "Institutional Review Board",
    date: "December 18, 2026",
    subject: "Updated Data Retention Policy for Funded Studies",
  ),
)
