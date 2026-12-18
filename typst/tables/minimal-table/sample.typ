// typst/minimal-table/sample.typ
#import "preset.typ": minimal-table

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#stack(
  spacing: 10pt,
  {
    show: minimal-table.with(theme: "light")
    table(
      columns: (1fr, auto, auto),
      table.header([Service], [Status], [Latency]),
      [API Gateway], [Active], [9 ms],
      [Auth Service], [Active], [14 ms],
      [Event Queue], [Beta], [22 ms],
    )
  },
  {
    show: minimal-table.with(theme: "dark")
    table(
      columns: (1fr, auto, auto),
      table.header([Service], [Status], [Latency]),
      [API Gateway], [Active], [9 ms],
      [Auth Service], [Active], [14 ms],
      [Event Queue], [Beta], [22 ms],
    )
  },
)
