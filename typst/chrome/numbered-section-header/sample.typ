// typst/numbered-section-header/sample.typ
#import "preset.typ": render-sop-header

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
      render-sop-header(theme: theme, doc-code: "SOP-042", revision: "Rev 2.1", section-title: "3. Incident Escalation"),
      text(size: 0.85em, fill: muted, [Controlled operational header for Standard Operating Procedures, compliance manuals, and audit specifications.]),
    ),
  )
}

#stack(spacing: 10pt, page-preview("light"), page-preview("dark"))
