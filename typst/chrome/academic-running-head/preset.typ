// typst/chrome/academic-running-head/preset.typ
#let render-academic-header(
  theme: "light",
  section-title: "Chapter 2. Methodology",
  short-title: "Distributed Consensus Protocols",
) = {
  let is-dark = theme == "dark"
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-rule = if is-dark { rgb("#45475A") } else { rgb("#71717A") }

  stack(
    dir: ttb,
    spacing: 3pt,
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 0.85em, style: "italic", fill: c-muted, section-title),
      text(size: 0.82em, tracking: 0.04em, fill: c-fg, smallcaps(short-title)),
    ),
    line(length: 100%, stroke: 0.5pt + c-rule),
  )
}

#let render-academic-footer(
  theme: "light",
  page-label: "14",
) = {
  let is-dark = theme == "dark"
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  align(center, text(size: 0.88em, fill: c-fg, page-label))
}

#let academic-running-head(
  theme: "light", // "light" | "dark"
  short-title: "Research Monograph",
  skip-first: true,
  body,
) = {
  set page(
    header: context {
      if skip-first and counter(page).get().first() == 1 { return }
      let headings = query(heading.where(level: 1).before(here()))
      let sec = if headings.len() > 0 { headings.last().body } else { [] }
      render-academic-header(theme: theme, section-title: sec, short-title: short-title)
    },
    footer: context {
      let p = counter(page).get().first()
      if skip-first and p == 1 { return }
      render-academic-footer(theme: theme, page-label: str(p))
    },
  )
  body
}

#let apply(theme: "light", accent: auto, body) = academic-running-head(
  theme: theme,
  body,
)

#let apply-academic-running-head = apply
