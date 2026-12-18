// typst/chrome/thesis-book-chrome/preset.typ
#let render-book-header(
  theme: "light",
  page-num: 2,
  thesis-title: "Formal Verification of Consensus",
  chapter-title: "Chapter 3. Safety Proofs",
) = {
  let is-dark = theme == "dark"
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-rule = if is-dark { rgb("#45475A") } else { rgb("#71717A") }
  let is-even = calc.even(page-num)

  stack(
    dir: ttb,
    spacing: 3pt,
    if is-even {
      grid(
        columns: (auto, 1fr),
        align: (left + horizon, right + horizon),
        text(size: 0.85em, weight: "semibold", fill: c-fg, str(page-num)),
        text(size: 0.85em, style: "italic", fill: c-muted, thesis-title),
      )
    } else {
      grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        text(size: 0.85em, style: "italic", fill: c-muted, chapter-title),
        text(size: 0.85em, weight: "semibold", fill: c-fg, str(page-num)),
      )
    },
    line(length: 100%, stroke: 0.5pt + c-rule),
  )
}

#let thesis-book-chrome(
  theme: "light", // "light" | "dark"
  thesis-title: "Doctoral Dissertation",
  skip-first: true,
  body,
) = {
  set page(
    binding: left,
    header: context {
      let p = counter(page).get().first()
      if skip-first and p == 1 { return }
      let headings = query(heading.where(level: 1).before(here()))
      let chap = if headings.len() > 0 { headings.last().body } else { [] }
      render-book-header(theme: theme, page-num: p, thesis-title: thesis-title, chapter-title: chap)
    },
    footer: none,
  )
  body
}

#let apply(theme: "light", accent: auto, body) = thesis-book-chrome(
  theme: theme,
  body,
)

#let apply-thesis-book-chrome = apply
