// typst/checklist/preset.typ
#let checklist(
  theme: "light", // "light" | "dark"
  title: none,
  radius: 6pt,
  items: (), // array of dictionaries: (label, state: "done" | "doing" | "todo")
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-header = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-done = if is-dark { rgb("#A6E3A1") } else { rgb("#0F766E") }
  let c-doing = if is-dark { rgb("#F9E2AF") } else { rgb("#B45309") }

  let icon(state) = {
    if state == "done" {
      box(
        width: 11pt,
        height: 11pt,
        radius: 3pt,
        fill: c-done,
        align(center + horizon, text(size: 0.72em, weight: "bold", fill: if is-dark { rgb("#11111B") } else { white }, "✓")),
      )
    } else if state == "doing" {
      box(
        width: 11pt,
        height: 11pt,
        radius: 3pt,
        fill: if is-dark { rgb("#2D2518") } else { rgb("#FFFBEB") },
        stroke: 0.8pt + c-doing,
        align(center + horizon, circle(radius: 2pt, fill: c-doing)),
      )
    } else {
      box(
        width: 11pt,
        height: 11pt,
        radius: 3pt,
        fill: c-bg,
        stroke: 0.8pt + c-muted,
      )
    }
  }

  block(
    width: 100%,
    radius: radius,
    clip: true,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    breakable: false,
    {
      if title != none {
        block(
          width: 100%,
          fill: c-header,
          inset: (x: 12pt, y: 7pt),
          stroke: (bottom: 0.5pt + c-border),
          text(size: 0.82em, weight: "semibold", tracking: 0.05em, fill: c-muted, upper(title)),
        )
      }
      block(
        width: 100%,
        inset: (x: 12pt, y: 10pt),
        stack(
          dir: ttb,
          spacing: 6pt,
          ..items.map(item => {
            let state = item.at("state", default: "todo")
            let label = item.at("label", default: "")
            grid(
              columns: (13pt, 1fr),
              column-gutter: 8pt,
              align: (left + horizon, left + horizon),
              icon(state),
              text(
                size: 0.9em,
                fill: if state == "done" { c-muted } else { c-fg },
                if state == "done" { strike(label) } else { label },
              ),
            )
          }),
        ),
      )
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  let is-dark = theme == "dark"
  let c-accent = if accent != auto { accent } else if is-dark { rgb("#A6E3A1") } else { rgb("#0F766E") }
  set list(
    spacing: 0.65em,
    marker: text(fill: c-accent, weight: "bold", "▪"),
  )
  body
}
