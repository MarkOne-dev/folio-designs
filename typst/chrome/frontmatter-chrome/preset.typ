// typst/chrome/frontmatter-chrome/preset.typ
#let render-frontmatter-footer(
  theme: "light",
  roman-numeral: "I",
  section-note: none,
) = {
  let is-dark = theme == "dark"
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#111111") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }

  align(
    center,
    stack(
      dir: ttb,
      spacing: 3pt,
      text(size: 0.88em, tracking: 0.06em, fill: c-fg, roman-numeral),
      if section-note != none {
        text(size: 0.74em, style: "italic", fill: c-muted, section-note)
      },
    ),
  )
}

#let frontmatter-chrome(
  theme: "light", // "light" | "dark"
  reset-counter: true,
  body,
) = {
  set page(
    numbering: "I",
    header: none,
    footer: context {
      let val = counter(page).display("I")
      render-frontmatter-footer(theme: theme, roman-numeral: val)
    },
  )
  if reset-counter {
    counter(page).update(1)
  }
  body
}

#let apply(theme: "light", accent: auto, body) = frontmatter-chrome(
  theme: theme,
  body,
)

#let apply-frontmatter-chrome = apply
