// typst/exec-summary/sample.typ
#import "preset.typ": exec-summary

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let summary-text = [
  Consolidating regional storage clusters into a unified tier reduces annual infrastructure expenditure while preserving sub-20ms read latency.
]
#let bullets = (
  "Projected 24% reduction in annual cloud spend ($180k/year).",
  "Zero-downtime migration path validated in staging.",
)

#stack(
  spacing: 10pt,
  exec-summary(
    theme: "light",
    takeaways: bullets,
    recommendation: "Approve Phase 1 migration for Q1 2027.",
    summary-text,
  ),
  exec-summary(
    theme: "dark",
    takeaways: bullets,
    recommendation: "Approve Phase 1 migration for Q1 2027.",
    summary-text,
  ),
)
