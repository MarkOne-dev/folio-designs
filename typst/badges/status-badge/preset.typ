// typst/status-badge/preset.typ
#let status-badge(
  variant: "neutral", // "neutral" | "info" | "success" | "warn" | "danger" | "accent"
  theme: "light",     // "light" | "dark"
  label,
) = {
  let light-palette = (
    neutral: (bg: rgb("#F4F4F5"), fg: rgb("#3F3F46"), border: rgb("#D4D4D8")),
    info: (bg: rgb("#EFF6FF"), fg: rgb("#1D4ED8"), border: rgb("#BFDBFE")),
    success: (bg: rgb("#F0FDF4"), fg: rgb("#15803D"), border: rgb("#BBF7D0")),
    warn: (bg: rgb("#FFFBEB"), fg: rgb("#B45309"), border: rgb("#FDE68A")),
    danger: (bg: rgb("#FEF2F2"), fg: rgb("#B91C1C"), border: rgb("#FECACA")),
    accent: (bg: rgb("#F5F3FF"), fg: rgb("#6D28D9"), border: rgb("#DDD6FE")),
  )
  let dark-palette = (
    neutral: (bg: rgb("#313244"), fg: rgb("#CDD6F4"), border: rgb("#45475A")),
    info: (bg: rgb("#1E293B"), fg: rgb("#89B4FA"), border: rgb("#334155")),
    success: (bg: rgb("#172A24"), fg: rgb("#A6E3A1"), border: rgb("#284B3E")),
    warn: (bg: rgb("#2D2518"), fg: rgb("#F9E2AF"), border: rgb("#4D3E25")),
    danger: (bg: rgb("#2F1B24"), fg: rgb("#F38BA8"), border: rgb("#522B3B")),
    accent: (bg: rgb("#272136"), fg: rgb("#CBA6F7"), border: rgb("#43385E")),
  )

  let palette = if theme == "dark" { dark-palette } else { light-palette }
  let style = palette.at(variant, default: palette.neutral)

  box(
    fill: style.bg,
    stroke: 0.5pt + style.border,
    radius: 99pt,
    inset: (x: 7pt, y: 2.5pt),
    baseline: 15%,
    text(size: 0.78em, weight: "semibold", fill: style.fg, label),
  )
}

#let kbd(
  theme: "light", // "light" | "dark"
  key,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-border = if is-dark { rgb("#45475A") } else { rgb("#D4D4D8") }

  box(
    fill: c-bg,
    stroke: (bottom: 1.2pt + c-border, rest: 0.6pt + c-border),
    radius: 3.5pt,
    inset: (x: 5pt, y: 2pt),
    baseline: 15%,
    text(size: 0.78em, weight: "medium", fill: c-fg, raw(key)),
  )
}
