// typst/quote-card/sample.typ
#import "preset.typ": quote-card

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#stack(
  spacing: 10pt,
  quote-card(
    theme: "light",
    author: "Folio Notes",
    source: "Minimal Light Preset",
  )[
    Simplicity in a design system is not about removing features, but making the default path effortless.
  ],
  quote-card(
    theme: "dark",
    author: "Folio Notes",
    source: "Catppuccin Mocha Preset",
  )[
    Simplicity in a design system is not about removing features, but making the default path effortless.
  ],
)
