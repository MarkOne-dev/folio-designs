// typst/minimal-table/preset.typ
#let minimal-table(
  theme: "light", // "light" | "dark"
  accent: auto,
  stripe: auto,
  border: auto,
  divider: auto,
  header-fg: auto,
  fg: auto,
  bg: auto,
  radius: 6pt,
  inset-x: 10pt,
  inset-y: 7pt,
  body,
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#313244") } else { rgb("#111111") }
  let c-stripe = if stripe != auto { stripe } else if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-border = if border != auto { border } else if is-dark { rgb("#45475A") } else { rgb("#D4D4D8") }
  let c-divider = if divider != auto { divider } else if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-header-fg = if header-fg != auto { header-fg } else if is-dark { rgb("#CDD6F4") } else { white }
  let c-fg = if fg != auto { fg } else if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-bg = if bg != auto { bg } else if is-dark { rgb("#1E1E2E") } else { white }

  set table(
    inset: (x: inset-x, y: inset-y),
    stroke: (_, y) => if y == 0 {
      (bottom: 1.5pt + c-accent)
    } else {
      (bottom: 0.5pt + c-divider)
    },
    fill: (_, y) => if y == 0 {
      c-accent
    } else if calc.rem(y, 2) == 0 {
      c-stripe
    } else {
      c-bg
    },
  )

  show table.cell: set text(fill: c-fg)
  show table.cell.where(y: 0): set text(fill: c-header-fg, weight: "semibold")

  show table: it => block(
    clip: true,
    radius: radius,
    stroke: 0.6pt + c-border,
    width: 100%,
    it,
  )

  body
}

#let apply(theme: "light", accent: auto, body) = minimal-table(
  theme: theme,
  accent: accent,
  body,
)

#let apply-minimal-table = apply
