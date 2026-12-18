// typst/badges/priority-badge/preset.typ
#let priority-badge(
  theme: "light", // "light" | "dark"
  level: "P1",    // "P0" | "P1" | "P2" | "P3"
  label: auto,
) = {
  let is-dark = theme == "dark"
  let styles = if is-dark {
    (
      P0: (bg: rgb("#2F1B24"), fg: rgb("#F38BA8"), border: rgb("#522B3B"), text: "P0 · Critical"),
      P1: (bg: rgb("#2D2518"), fg: rgb("#FAB387"), border: rgb("#4D3E25"), text: "P1 · High"),
      P2: (bg: rgb("#1E293B"), fg: rgb("#89B4FA"), border: rgb("#334155"), text: "P2 · Medium"),
      P3: (bg: rgb("#313244"), fg: rgb("#A6ADC8"), border: rgb("#45475A"), text: "P3 · Low"),
    )
  } else {
    (
      P0: (bg: rgb("#FEF2F2"), fg: rgb("#B91C1C"), border: rgb("#FECACA"), text: "P0 · Critical"),
      P1: (bg: rgb("#FFF7ED"), fg: rgb("#C2410C"), border: rgb("#FED7AA"), text: "P1 · High"),
      P2: (bg: rgb("#EFF6FF"), fg: rgb("#1D4ED8"), border: rgb("#BFDBFE"), text: "P2 · Medium"),
      P3: (bg: rgb("#F4F4F5"), fg: rgb("#52525B"), border: rgb("#D4D4D8"), text: "P3 · Low"),
    )
  }

  let st = styles.at(upper(level), default: styles.P2)
  let txt = if label != auto { label } else { st.text }

  box(
    fill: st.bg,
    stroke: 0.6pt + st.border,
    radius: 4pt,
    inset: (x: 7pt, y: 2.5pt),
    baseline: 15%,
    stack(
      dir: ltr,
      spacing: 4pt,
      align(horizon, circle(radius: 2.2pt, fill: st.fg)),
      text(size: 0.78em, weight: "bold", fill: st.fg, txt),
    ),
  )
}
