// typst/callout-box/sample.typ
#import "preset.typ": callout-box

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#stack(
  spacing: 8pt,
  callout-box(theme: "light", variant: "note", title: "Architecture")[The catalog is resolved from `index.json` without touching the core engine.],
  callout-box(theme: "light", variant: "warn")[Verify cache headers before forcing a full refresh.],
  callout-box(theme: "dark", variant: "tip", title: "Dark Mode")[All presets adapt their contrast tokens for dark-themed documents.],
  callout-box(theme: "dark", variant: "danger")[Never commit production credentials to version control.],
)
