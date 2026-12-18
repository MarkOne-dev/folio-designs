// typst/minimal-page-chrome/sample.typ
#import "preset.typ": render-minimal-header, render-minimal-footer

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let page-preview(theme) = {
  let is-dark = theme == "dark"
  let bg = if is-dark { rgb("#1E1E2E") } else { white }
  let fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let border = if is-dark { rgb("#313244") } else { rgb("#D4D4D8") }

  block(
    width: 100%,
    radius: 6pt,
    fill: bg,
    stroke: 0.6pt + border,
    inset: (x: 16pt, y: 12pt),
    stack(
      dir: ttb,
      spacing: 12pt,
      render-minimal-header(theme: theme, doc-title: "Architecture Spec", section-title: "2. Storage Layer"),
      text(size: 0.88em, fill: muted, [Body content sits within the main page margins with clean breathing room above and below the running chrome.]),
      render-minimal-footer(theme: theme, meta: "Updated Dec 2026 · v1.4", page-label: "4 / 12"),
    ),
  )
}

#stack(spacing: 10pt, page-preview("light"), page-preview("dark"))
