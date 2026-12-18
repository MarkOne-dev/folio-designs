// typst/technical/architecture-flow/sample.typ
#import "preset.typ": architecture-flow

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let pipeline = (
  (label: "Client SDK", sub: "TLS 1.3"),
  (label: "Edge Proxy", sub: "Rate Limit", highlight: true),
  (label: "Auth Worker", sub: "JWT / RBAC"),
  (label: "Postgres", sub: "Primary"),
)

#stack(
  spacing: 10pt,
  architecture-flow(theme: "light", title: "Request Lifecycle", nodes: pipeline),
  architecture-flow(theme: "dark", title: "Request Lifecycle", nodes: pipeline),
)
