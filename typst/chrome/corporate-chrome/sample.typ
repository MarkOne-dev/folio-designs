// typst/corporate-chrome/sample.typ
#import "preset.typ": render-corporate-header, render-corporate-footer

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let page-preview(theme) = {
  let is-dark = theme == "dark"
  let bg = if is-dark { rgb("#1E1E2E") } else { white }
  let muted = if is-dark { rgb("#A6ADC8") } else { rgb("#52525B") }
  let border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  block(
    width: 100%,
    radius: 4pt,
    fill: bg,
    stroke: 0.6pt + border,
    inset: (x: 16pt, y: 12pt),
    stack(
      dir: ttb,
      spacing: 12pt,
      render-corporate-header(theme: theme, org: "Northstar Capital", classification: "CONFIDENTIAL"),
      text(size: 0.85em, fill: muted, [Formal executive report chrome with classification badge, accent rule, and 3-column audit footer.]),
      render-corporate-footer(theme: theme, doc-id: "FIN-2026-Q4", legal: "© 2026 Northstar Capital", page-label: "Page 2 of 18"),
    ),
  )
}

#stack(spacing: 10pt, page-preview("light"), page-preview("dark"))
