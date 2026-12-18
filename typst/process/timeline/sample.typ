// typst/timeline/sample.typ
#import "preset.typ": timeline

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let roadmap = (
  (date: "Phase 1 · Q4", title: "Token Standardization", description: "Unified light and dark color tokens across all presets.", state: "done"),
  (date: "Phase 2 · Q1", title: "Component Expansion", description: "Added metadata, timeline, checklist, and API blocks.", state: "current"),
  (date: "Phase 3 · Q2", title: "CLI Validation", description: "Automated preview rendering and schema checks.", state: "upcoming"),
)

#stack(
  spacing: 10pt,
  timeline(theme: "light", events: roadmap),
  timeline(theme: "dark", events: roadmap),
)
