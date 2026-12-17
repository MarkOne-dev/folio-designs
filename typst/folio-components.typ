#let folio-cover(title: "", subtitle: none, author: none, date: none, accent: rgb("2563eb")) = {
  align(center + horizon)[
    #rect(width: 100%, height: 4pt, fill: accent)
    #v(2.5cm)
    #text(size: 28pt, weight: "bold")[#title]
    #if subtitle != none { v(0.5cm); text(size: 15pt, fill: gray)[#subtitle] }
    #if author != none { v(1.5cm); text(size: 11pt)[#author] }
    #if date != none { v(0.25cm); text(size: 10pt, fill: gray)[#date] }
  ]
}

#let folio-header(left: "", right: "", accent: rgb("2563eb")) = {
  grid(columns: (1fr, 1fr),
    text(size: 9pt, fill: gray)[#left],
    align(right)[text(size: 9pt, fill: accent)[#right]],
  )
  line(length: 100%, stroke: 0.5pt + luma(220))
}

#let folio-footer(left: "", right: "", show-page: true) = {
  line(length: 100%, stroke: 0.5pt + luma(220))
  grid(columns: (1fr, 1fr),
    text(size: 8pt, fill: gray)[#left],
    align(right)[text(size: 8pt, fill: gray)[#right #if show-page { counter(page).display() }]],
  )
}

#let folio-toc(title: "Contents", depth: 3) = {
  heading(level: 1, outlined: false)[#title]
  outline(depth: depth, indent: auto)
}

#let folio-callout(body, kind: "info", title: none) = {
  let colors = (
    info: (rgb("dbeafe"), rgb("1d4ed8")),
    warning: (rgb("fef3c7"), rgb("b45309")),
    danger: (rgb("fee2e2"), rgb("b91c1c")),
    success: (rgb("dcfce7"), rgb("15803d")),
  )
  let palette = colors.at(kind, default: colors.info)
  block(fill: palette.at(0), stroke: (left: 3pt + palette.at(1)), radius: 4pt, inset: 10pt)[
    #if title != none { text(weight: "bold", fill: palette.at(1))[#title]; v(4pt) }
    #body
  ]
}

#let folio-table(columns, rows, header: true) = {
  table(columns: columns, inset: 8pt, stroke: 0.5pt + luma(210),
    fill: (_, y) => if header and y == 0 { luma(235) } else { none },
    ..rows,
  )
}

#let folio-code(code, language: none) = {
  block(fill: luma(242), radius: 4pt, inset: 10pt, width: 100%)[
    #if language != none { text(size: 8pt, fill: gray)[#language]; v(4pt) }
    #raw(code, lang: language)
  ]
}

#let folio-quote(body, author: none) = {
  block(stroke: (left: 3pt + luma(170)), inset: (left: 12pt))[
    emph[#body]
    #if author != none { v(4pt); text(size: 9pt, fill: gray)[— #author] }
  ]
}

#let folio-figure(image, caption: none, label: none) = {
  figure(image, caption: caption, label: label)
}

#let folio-section(title, level: 1, body: none) = {
  heading(level: level, outlined: true)[#title]
  #if body != none { body }
}

#let folio-bibliography(entries) = {
  heading(level: 1, outlined: false)[References]
  for (index, entry) in entries.enumerate() {
    [#(index + 1). #entry]
    linebreak()
  }
}
