// typst/callout-box/preset.typ
#let callout-box(
  variant: "note", // "note" | "tip" | "warn" | "danger"
  theme: "light",  // "light" | "dark"
  title: none,
  radius: 6pt,
  body,
) = {
  let light-palette = (
    note: (bar: rgb("#111111"), bg: rgb("#F4F4F5"), fg: rgb("#18181B"), border: rgb("#E4E4E7"), label: "NOTE"),
    tip: (bar: rgb("#0F766E"), bg: rgb("#F0FDFA"), fg: rgb("#134E4A"), border: rgb("#CCFBF1"), label: "TIP"),
    warn: (bar: rgb("#B45309"), bg: rgb("#FFFBEB"), fg: rgb("#78350F"), border: rgb("#FDE68A"), label: "WARNING"),
    danger: (bar: rgb("#991B1B"), bg: rgb("#FEF2F2"), fg: rgb("#7F1D1D"), border: rgb("#FECACA"), label: "CRITICAL"),
  )
  let dark-palette = (
    note: (bar: rgb("#89B4FA"), bg: rgb("#1E1E2E"), fg: rgb("#CDD6F4"), border: rgb("#313244"), label: "NOTE"),
    tip: (bar: rgb("#94E2D5"), bg: rgb("#18272A"), fg: rgb("#CDD6F4"), border: rgb("#294549"), label: "TIP"),
    warn: (bar: rgb("#F9E2AF"), bg: rgb("#2A241A"), fg: rgb("#FDE68A"), border: rgb("#4A3D23"), label: "WARNING"),
    danger: (bar: rgb("#F38BA8"), bg: rgb("#2B1A22"), fg: rgb("#F9D0DC"), border: rgb("#4D2736"), label: "CRITICAL"),
  )

  let palette = if theme == "dark" { dark-palette } else { light-palette }
  let style = palette.at(variant, default: palette.note)
  let heading = if title != none { title } else { style.label }

  block(
    width: 100%,
    radius: radius,
    fill: style.bg,
    stroke: (
      left: 3pt + style.bar,
      rest: 0.6pt + style.border,
    ),
    inset: (x: 12pt, y: 10pt),
    breakable: false,
    [
      #text(weight: "semibold", size: 0.85em, tracking: 0.06em, fill: style.bar)[#heading]
      #v(4pt)
      #text(size: 0.95em, fill: style.fg)[#body]
    ],
  )
}

#let apply(theme: "light", accent: auto, body) = {
  show quote.where(block: true): it => callout-box(
    theme: theme,
    variant: "note",
    title: it.attribution,
    it.body,
  )
  body
}
