// typst/media/callout-figure/sample.typ
#import "preset.typ": callout-figure

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let mock-visual(theme) = {
  let is-dark = theme == "dark"
  let b = if is-dark { rgb("#313244") } else { rgb("#F4F4F5") }
  let s = if is-dark { rgb("#89B4FA") } else { rgb("#111111") }
  let fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  stack(
    dir: ttb,
    spacing: 6pt,
    box(width: 100%, fill: b, stroke: 0.8pt + s, radius: 4pt, inset: 8pt, align(center, text(size: 0.85em, fill: fg, "1. Ingress Router"))),
    align(center, text(fill: s, "↓")),
    box(width: 100%, fill: b, stroke: 0.8pt + s, radius: 4pt, inset: 8pt, align(center, text(size: 0.85em, fill: fg, "2. Policy Engine"))),
  )
}

#let notes = (
  ("Ingress Router", "Terminates TLS and routes by tenant header."),
  ("Policy Engine", "Evaluates RBAC rules in < 2ms."),
)

#stack(
  spacing: 10pt,
  callout-figure(theme: "light", title: "Request Inspection Pipeline", annotations: notes, mock-visual("light")),
  callout-figure(theme: "dark", title: "Request Inspection Pipeline", annotations: notes, mock-visual("dark")),
)
