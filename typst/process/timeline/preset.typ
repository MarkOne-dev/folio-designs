// typst/timeline/preset.typ
#let timeline(
  theme: "light", // "light" | "dark"
  accent: auto,
  radius: 6pt,
  events: (), // array of dictionaries: (date, title, description: none, state: "done" | "current" | "upcoming")
) = context {
  let is-dark = theme == "dark"
  let shared-accent = state("folio-accent", none).get()
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let c-accent = if accent != auto { accent } else if shared-accent != none { shared-accent } else if is-dark { rgb("#89B4FA") } else { rgb("#111111") }
  let c-done = if is-dark { rgb("#A6E3A1") } else { rgb("#0F766E") }

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 14pt, y: 12pt),
    stack(
      dir: ttb,
      spacing: 0pt,
      ..events.enumerate().map(((idx, ev)) => {
        let is-last = idx == events.len() - 1
        let state = ev.at("state", default: "done")
        let dot-fill = if state == "done" { c-done } else if state == "current" { c-accent } else { c-bg }
        let dot-stroke = if state == "done" { c-done } else if state == "current" { c-accent } else { c-muted }

        grid(
          columns: (14pt, 1fr),
          column-gutter: 10pt,
          {
            align(center, stack(
              dir: ttb,
              v(3pt),
              circle(radius: 3.5pt, fill: dot-fill, stroke: 1.2pt + dot-stroke),
              if not is-last {
                v(3pt)
                line(angle: 90deg, length: 24pt, stroke: 1pt + c-border)
              },
            ))
          },
          block(
            inset: (bottom: if is-last { 0pt } else { 10pt }),
            stack(
              dir: ttb,
              spacing: 2pt,
              grid(
                columns: (1fr, auto),
                align: (left + horizon, right + horizon),
                text(size: 0.94em, weight: "semibold", fill: c-fg, ev.at("title", default: "")),
                text(size: 0.78em, weight: "medium", fill: c-muted, ev.at("date", default: "")),
              ),
              if ev.at("description", default: none) != none {
                text(size: 0.85em, fill: c-muted, ev.at("description"))
              },
            ),
          ),
        )
      }),
    ),
  )
}
