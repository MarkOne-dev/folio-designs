// typst/status-badge/sample.typ
#import "preset.typ": status-badge, kbd

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let showcase(theme) = {
  let is-dark = theme == "dark"
  block(
    width: 100%,
    radius: 6pt,
    fill: if is-dark { rgb("#1E1E2E") } else { white },
    stroke: 0.6pt + if is-dark { rgb("#313244") } else { rgb("#D4D4D8") },
    inset: 12pt,
    {
      stack(
        dir: ttb,
        spacing: 8pt,
        stack(
          dir: ltr,
          spacing: 6pt,
          status-badge(theme: theme, variant: "neutral")[Draft],
          status-badge(theme: theme, variant: "info")[In Review],
          status-badge(theme: theme, variant: "success")[Approved],
          status-badge(theme: theme, variant: "warn")[Beta],
          status-badge(theme: theme, variant: "danger")[Deprecated],
          status-badge(theme: theme, variant: "accent")[v2.0],
        ),
        text(
          size: 0.9em,
          fill: if is-dark { rgb("#CDD6F4") } else { rgb("#27272A") },
          [Press #kbd(theme: theme, "Ctrl") + #kbd(theme: theme, "K") to open the command palette.],
        ),
      )
    },
  )
}

#stack(
  spacing: 10pt,
  showcase("light"),
  showcase("dark"),
)
