// typst/tables/pricing-table/sample.typ
#import "preset.typ": pricing-table

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let tiers = (
  (name: "Starter", price: "$290", period: "/mo", featured: false, features: ("Up to 10 users", "Standard SLA")),
  (name: "Enterprise", price: "$890", period: "/mo", featured: true, features: ("Unlimited users", "99.99% SLA + Audit")),
)

#stack(
  spacing: 10pt,
  pricing-table(theme: "light", plans: tiers),
  pricing-table(theme: "dark", plans: tiers),
)
