// typst/changelog-entry/preset.typ
#let changelog-entry(
  theme: "light", // "light" | "dark"
  title: "Document Revision History",
  entries: (), // array of dictionaries: (version, date, author, summary)
  radius: 4pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-hdr = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }
  let c-accent = if is-dark { rgb("#89B4FA") } else { rgb("#111111") }

  block(
    width: 100%,
    radius: radius,
    clip: true,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    breakable: true,
    {
      if title != none {
        block(
          width: 100%,
          fill: c-hdr,
          inset: (x: 12pt, y: 7pt),
          stroke: (bottom: 0.6pt + c-border),
          text(size: 0.8em, weight: "bold", tracking: 0.06em, fill: c-muted, upper(title)),
        )
      }
      table(
        columns: (auto, auto, auto, 1fr),
        inset: (x: 10pt, y: 6pt),
        stroke: (_, y) => (bottom: 0.5pt + c-border),
        fill: (_, y) => if y == 0 { c-hdr } else { c-bg },
        table.header(
          text(size: 0.78em, weight: "bold", fill: c-muted, "Version"),
          text(size: 0.78em, weight: "bold", fill: c-muted, "Date"),
          text(size: 0.78em, weight: "bold", fill: c-muted, "Author"),
          text(size: 0.78em, weight: "bold", fill: c-muted, "Summary"),
        ),
        ..entries.map(e => (
          text(size: 0.84em, weight: "semibold", fill: c-accent, e.at("version", default: "")),
          text(size: 0.82em, fill: c-muted, e.at("date", default: "")),
          text(size: 0.84em, fill: c-fg, e.at("author", default: "")),
          text(size: 0.84em, fill: c-fg, e.at("summary", default: "")),
        )).flatten(),
      )
    },
  )
}
