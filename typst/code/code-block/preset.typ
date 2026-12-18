// typst/code-block/preset.typ
#let code-block-theme(
  theme: "dark", // "dark" | "light"
  bg: auto,
  header-bg: auto,
  fg: auto,
  lang-fg: auto,
  border: auto,
  radius: 6pt,
  show-dots: true,
  traffic-glyphs: true,
  body,
) = {
  let is-light = theme == "light"
  let c-bg = if bg != auto { bg } else if is-light { rgb("#FAFAFA") } else { rgb("#1E1E2E") }
  let c-header-bg = if header-bg != auto { header-bg } else if is-light { rgb("#F4F4F5") } else { rgb("#181825") }
  let c-fg = if fg != auto { fg } else if is-light { rgb("#18182B") } else { rgb("#CDD6F4") }
  let c-lang-fg = if lang-fg != auto { lang-fg } else if is-light { rgb("#52525B") } else { rgb("#A6ADC8") }
  let c-border = if border != auto { border } else if is-light { rgb("#E4E4E7") } else { rgb("#313244") }

  let r = 4.2pt

  let btn(fill-color, stroke-color, glyph) = circle(
    radius: r,
    fill: fill-color,
    stroke: 0.5pt + stroke-color,
    align(center + horizon, glyph),
  )

  let close-glyph = {
    let s = 3.6pt
    let c = rgb("#11111B")
    place(center + horizon, rotate(45deg, line(length: s, stroke: 1.0pt + c)))
    place(center + horizon, rotate(-45deg, line(length: s, stroke: 1.0pt + c)))
  }

  let min-glyph = line(length: 4.2pt, stroke: 1.1pt + rgb("#11111B"))

  let zoom-glyph = {
    let c = rgb("#11111B")
    let d = 2 * r
    box(
      width: d,
      height: d,
      clip: true,
      {
        place(
          top + right,
          dx: -1.6pt,
          dy: 1.6pt,
          polygon(fill: c, (0pt, 0pt), (3.0pt, 0pt), (3.0pt, 3.0pt)),
        )
        place(
          bottom + left,
          dx: 1.6pt,
          dy: -1.6pt,
          polygon(fill: c, (0pt, 0pt), (0pt, -3.0pt), (3.0pt, 0pt)),
        )
      },
    )
  }

  let traffic-lights = box(
    stack(
      dir: ltr,
      spacing: 5.5pt,
      btn(
        rgb("#F38BA8"),
        rgb("#EBA0AC"),
        if traffic-glyphs { close-glyph } else { [] },
      ),
      btn(
        rgb("#F9E2AF"),
        rgb("#FAB387"),
        if traffic-glyphs { min-glyph } else { [] },
      ),
      btn(
        rgb("#A6E3A1"),
        rgb("#94E2D5"),
        if traffic-glyphs { zoom-glyph } else { [] },
      ),
    ),
  )

  show raw.where(block: true): it => block(
    width: 100%,
    radius: radius,
    clip: true,
    stroke: 0.6pt + c-border,
    fill: c-bg,
    breakable: true,
    {
      block(
        width: 100%,
        fill: c-header-bg,
        inset: (x: 12pt, y: 6pt),
        stroke: (bottom: 0.5pt + c-border),
        grid(
          columns: (auto, 1fr, auto),
          align: (left + horizon, left + horizon, right + horizon),
          if show-dots { traffic-lights } else { [] },
          [],
          if it.lang != none {
            text(
              size: 0.78em,
              weight: "semibold",
              tracking: 0.05em,
              fill: c-lang-fg,
              upper(it.lang),
            )
          } else {
            []
          },
        ),
      )
      block(
        width: 100%,
        inset: (x: 12pt, y: 10pt),
        text(size: 0.88em, fill: c-fg, it),
      )
    },
  )

  body
}

#let apply(theme: "dark", accent: auto, body) = code-block-theme(
  theme: theme,
  body,
)

#let apply-code-block = apply
