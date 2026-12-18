// typst/code-block/sample.typ
#import "preset.typ": code-block-theme

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#stack(
  spacing: 10pt,
  {
    show: code-block-theme.with(theme: "light", traffic-glyphs: true)
    raw(
      "package main\n\nimport \"fmt\"\n\nfunc main() {\n\tfmt.Println(\"light theme\")\n}",
      lang: "go",
      block: true,
    )
  },
  {
    show: code-block-theme.with(theme: "dark", traffic-glyphs: true)
    raw(
      "package main\n\nimport \"fmt\"\n\nfunc main() {\n\tfmt.Println(\"catppuccin mocha\")\n}",
      lang: "go",
      block: true,
    )
  },
)
