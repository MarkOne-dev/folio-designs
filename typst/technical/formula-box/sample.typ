// typst/formula-box/sample.typ
#import "preset.typ": formula-box

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let eq = $ R(t) = exp(-integral_0^t lambda(tau) dif tau) $
#let vars = (
  ($R(t)$, "System reliability at time t"),
  ($lambda(tau)$, "Instantaneous failure hazard rate"),
)

#stack(
  spacing: 10pt,
  formula-box(theme: "light", title: "Reliability Function", eq-number: "4.2", variables: vars, eq),
  formula-box(theme: "dark", title: "Reliability Function", eq-number: "4.2", variables: vars, eq),
)
