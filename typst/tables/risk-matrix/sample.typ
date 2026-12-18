// typst/tables/risk-matrix/sample.typ
#import "preset.typ": risk-matrix

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let risks = (
  (id: "R-01", risk: "Single-region database failover delay", likelihood: "Medium", impact: "High", level: "crit"),
  (id: "R-02", risk: "Token signing key rotation drift", likelihood: "Low", impact: "High", level: "high"),
  (id: "R-03", risk: "CDN cache cold-start spike", likelihood: "Medium", impact: "Low", level: "med"),
)

#stack(
  spacing: 10pt,
  risk-matrix(theme: "light", rows: risks),
  risk-matrix(theme: "dark", rows: risks),
)
