// typst/step-list/sample.typ
#import "preset.typ": step-list

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let items = (
  (title: "Import the preset", body: "Reference the component file from your document entrypoint."),
  (title: "Select a theme", body: "Pass theme: \"light\" or theme: \"dark\" to match your page style."),
  (title: "Compile to PDF", body: "Run typst compile to generate the final document output."),
)

#stack(
  spacing: 10pt,
  step-list(theme: "light", steps: items),
  step-list(theme: "dark", steps: items),
)
