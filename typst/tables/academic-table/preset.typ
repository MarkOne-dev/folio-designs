// typst/academic-table/preset.typ
#let academic-table(
  theme: "light", // "light" | "dark"
  caption: none,
  note: none,
  inset-x: 8pt,
  inset-y: 6pt,
  body,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-rule = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-mid = if is-dark { rgb("#45475A") } else { rgb("#71717A") }

  block(
    width: 100%,
    fill: c-bg,
    inset: (x: 12pt, y: 10pt),
    breakable: true,
    {
      if caption != none {
        text(size: 0.9em, fill: c-fg, caption)
        v(6pt)
      }

      // Booktabs-style rules: top rule, midrule under header, bottom rule; no vertical lines
      set table(
        inset: (x: inset-x, y: inset-y),
        fill: none,
        stroke: (_, y) => if y == 0 {
          (top: 1.4pt + c-rule, bottom: 0.7pt + c-mid)
        } else {
          none
        },
      )

      show table.cell: set text(fill: c-fg, size: 0.9em)
      show table.cell.where(y: 0): set text(weight: "bold", fill: c-fg)

      show table: it => block(
        width: 100%,
        stroke: (bottom: 1.4pt + c-rule),
        it,
      )

      body

      if note != none {
        v(5pt)
        text(size: 0.78em, style: "italic", fill: c-muted, note)
      }
    },
  )
}

#let apply(
  theme: "light", // "light" | "dark"
  accent: auto,
  inset-x: 8pt,
  inset-y: 6pt,
  body,
) = {
  let is-dark = theme == "dark"
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-rule = if accent != auto { accent } else if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-mid = if is-dark { rgb("#45475A") } else { rgb("#71717A") }

  set table(
    inset: (x: inset-x, y: inset-y),
    fill: none,
    stroke: (_, y) => if y == 0 {
      (top: 1.4pt + c-rule, bottom: 0.7pt + c-mid)
    } else {
      none
    },
  )

  show table.cell: set text(fill: c-fg, size: 0.9em)
  show table.cell.where(y: 0): set text(weight: "bold", fill: c-fg)

  show table: it => block(
    width: 100%,
    stroke: (bottom: 1.4pt + c-rule),
    it,
  )

  body
}

#let apply-academic-table = apply
