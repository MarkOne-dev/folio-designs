// typst/chrome/clean-footer/preset.typ
#let render-clean-footer(
  theme: "light",
  left-text: "",
  page-label: "1",
  centered: false,
) = {
  let is-dark = theme == "dark"
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }

  if centered {
    align(center, text(size: 0.82em, fill: c-muted, [
      #if left-text != "" { [#left-text #h(6pt) · #h(6pt)] }
      #text(weight: "semibold", fill: c-fg, page-label)
    ]))
  } else {
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 0.82em, fill: c-muted, left-text),
      text(size: 0.82em, weight: "semibold", fill: c-fg, page-label),
    )
  }
}

#let clean-footer(
  theme: "light", // "light" | "dark"
  left-text: "",
  centered: false,
  skip-first: false,
  body,
) = {
  set page(
    footer: context {
      let p = counter(page).get().first()
      if skip-first and p == 1 { return }
      render-clean-footer(theme: theme, left-text: left-text, page-label: str(p), centered: centered)
    },
  )
  body
}

#let apply(theme: "light", accent: auto, body) = clean-footer(
  theme: theme,
  body,
)

#let apply-clean-footer = apply
