#let ink = rgb("1c2321")
#let muted = rgb("68736e")
#let rule-color = rgb("d9dfdc")
#let paper = rgb("f7f8f5")
#let accent = rgb("1e6b57")
#let accent-soft = rgb("e3eee9")
#let warm = rgb("f3eee5")

#let folio-cover(title: "", subtitle: none, author: none, date: none) = {
  pagebreak(weak: true)
  set align(left)
  rect(width: 100%, height: 5pt, fill: accent)
  v(2.4cm)
  text(size: 9pt, weight: "bold", fill: accent, tracking: 1.5pt)[FOLIO / DOCUMENT SYSTEM]
  v(1.2cm)
  text(size: 38pt, weight: "bold", fill: ink, font: "Libertinus Serif")[#title]
  v(0.45cm)
  if subtitle != none {
    text(size: 16pt, fill: muted)[#subtitle]
  }
  v(5cm)
  grid(columns: (1fr, 1fr), gutter: 1cm,
    [
      text(size: 8pt, weight: "bold", fill: accent, tracking: 1pt)[PREPARED BY]
      v(0.18cm)
      text(size: 11pt)[#author]
    ],
    [
      text(size: 8pt, weight: "bold", fill: accent, tracking: 1pt)[ISSUED]
      v(0.18cm)
      text(size: 11pt)[#date]
    ],
  )
  pagebreak()
}

#let folio-header(left: "", right: "") = {
  grid(columns: (1fr, 1fr),
    text(size: 8pt, weight: "bold", fill: accent, tracking: 0.8pt)[#left],
    text(size: 8pt, fill: muted)[#right],
  )
}

#let folio-footer(left: "", right: "", show-page: true) = {
  line(length: 100%, stroke: 0.5pt + rule-color)
  grid(columns: (1fr, 1fr),
    text(size: 8pt, fill: muted)[#left],
    text(size: 8pt, fill: muted)[#right #if show-page { context counter(page).display() }],
  )
}

#let folio-toc(title: "Contents", depth: 3) = {
  text(size: 8pt, weight: "bold", fill: accent, tracking: 1pt)[CONTENTS]
  v(0.35cm)
  heading(level: 1, outlined: false)[#title]
  v(0.4cm)
  outline(depth: depth, indent: 1.2em)
}

#let folio-callout(body, kind: "info", title: none) = {
  let palette = if kind == "warning" { (warm, rgb("9a5b20")) } else if kind == "success" { (accent-soft, accent) } else { (accent-soft, accent) }
  block(fill: palette.at(0), stroke: (left: 3pt + palette.at(1)), radius: 2pt, inset: (x: 13pt, y: 11pt))[
    #if title != none { text(weight: "bold", fill: palette.at(1))[#title]; v(4pt) }
    text(fill: ink)[#body]
  ]
}

#let folio-table(columns, rows, header: true) = {
  table(columns: columns, inset: (x: 8pt, y: 7pt), stroke: (x: 0pt, y: 0.5pt + rule-color),
    fill: (_, y) => if header and y == 0 { accent-soft } else { none },
    ..rows,
  )
}

#let folio-code(code, language: none) = {
  block(fill: ink, radius: 2pt, inset: 12pt, width: 100%)[
    #if language != none { text(size: 8pt, weight: "bold", fill: rgb("8fc9b6"), tracking: 0.8pt)[#language]; v(6pt) }
    #text(fill: rgb("edf2ef"))[#raw(code, lang: language)]
  ]
}

#let folio-quote(body, author: none) = {
  block(stroke: (left: 3pt + accent), inset: (left: 15pt, y: 5pt))[
    text(size: 14pt, font: "Libertinus Serif", fill: ink)[#emph[#body]]
    #if author != none { v(7pt); text(size: 8pt, fill: muted)[— #author] }
  ]
}

#let folio-figure(image, caption: none, label: none) = {
  figure(image, caption: caption, label: label)
}

#let folio-section(title, level: 1, body: none) = {
  heading(level: level, outlined: true)[#title]
  if body != none { body }
}

#let folio-bibliography(entries) = {
  text(size: 8pt, weight: "bold", fill: accent, tracking: 1pt)[REFERENCES]
  v(0.25cm)
  heading(level: 1, outlined: false)[References]
  for (index, entry) in entries.enumerate() {
    grid(columns: (2em, 1fr), gutter: 0.4em, text(fill: accent)[#(index + 1)], [#entry])
    v(0.2cm)
  }
}
