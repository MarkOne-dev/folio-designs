// typst/typography/footnote-aside/sample.typ
#import "preset.typ": footnote-aside

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let comment = [See Appendix B for the complete covariance derivation and sensitivity bounds under non-stationary workloads.]

#stack(
  spacing: 10pt,
  footnote-aside(theme: "light", label: "Author's Note", comment),
  footnote-aside(theme: "dark", label: "Author's Note", comment),
)
