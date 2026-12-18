// typst/comparison-grid/preset.typ
#let comparison-grid(
  theme: "light", // "light" | "dark"
  left-title: "Pros",
  right-title: "Cons",
  left-tone: "positive", // "positive" | "neutral"
  right-tone: "negative", // "negative" | "neutral"
  left-items: (),
  right-items: (),
  radius: 6pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  let tone-style(tone) = {
    if is-dark {
      if tone == "positive" { (bar: rgb("#A6E3A1"), header: rgb("#172A24"), marker: "+") }
      else if tone == "negative" { (bar: rgb("#F38BA8"), header: rgb("#2F1B24"), marker: "−") }
      else { (bar: rgb("#89B4FA"), header: rgb("#181825"), marker: "•") }
    } else {
      if tone == "positive" { (bar: rgb("#0F766E"), header: rgb("#F0FDFA"), marker: "+") }
      else if tone == "negative" { (bar: rgb("#B91C1C"), header: rgb("#FEF2F2"), marker: "−") }
      else { (bar: rgb("#111111"), header: rgb("#F4F4F5"), marker: "•") }
    }
  }

  let render-col(title, tone, items) = {
    let st = tone-style(tone)
    block(
      width: 100%,
      radius: radius,
      clip: true,
      fill: c-bg,
      stroke: 0.6pt + c-border,
      breakable: false,
      {
        block(
          width: 100%,
          fill: st.header,
          inset: (x: 12pt, y: 7pt),
          stroke: (bottom: 1.5pt + st.bar),
          text(size: 0.85em, weight: "semibold", tracking: 0.04em, fill: st.bar, upper(title)),
        )
        block(
          width: 100%,
          inset: (x: 12pt, y: 10pt),
          stack(
            dir: ttb,
            spacing: 6pt,
            ..items.map(item => grid(
              columns: (10pt, 1fr),
              column-gutter: 6pt,
              align: (left + top, left + top),
              text(weight: "bold", fill: st.bar, st.marker),
              text(size: 0.88em, fill: c-fg, item),
            )),
          ),
        )
      },
    )
  }

  grid(
    columns: (1fr, 1fr),
    gutter: 8pt,
    render-col(left-title, left-tone, left-items),
    render-col(right-title, right-tone, right-items),
  )
}

#let apply(theme: "light", accent: auto, body) = {
  let is-dark = theme == "dark"
  let c-accent = if accent != auto { accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  show heading.where(level: 2): it => block(
    width: 100%,
    inset: (bottom: 3pt),
    stroke: (bottom: 1pt + c-border),
    text(weight: "semibold", fill: c-accent, it.body),
  )
  body
}
