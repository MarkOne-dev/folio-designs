// typst/donut-chart/preset.typ
#let donut-chart(
  theme: "light", // "light" | "dark"
  title: none,
  center-label: none,
  center-value: none,
  radius: 6pt,
  segments: (), // array of dictionaries: (label, value, color: auto)
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  let default-colors = if is-dark {
    ("#89B4FA", "#A6E3A1", "#F9E2AF", "#CBA6F7", "#F38BA8")
  } else {
    ("#111111", "#0F766E", "#B45309", "#6D28D9", "#B91C1C")
  }

  let total = segments.fold(0.0, (acc, s) => acc + s.at("value", default: 0))
  let safe-total = if total <= 0 { 1.0 } else { total }

  // Build SVG ring using stroke-dasharray segments
  let r = 36.0
  let circ = 2.0 * calc.pi * r
  let svg-circles = ""
  let offset = 0.0

  for (idx, seg) in segments.enumerate() {
    let val = seg.at("value", default: 0)
    let frac = val / safe-total
    let dash = frac * circ
    let col = seg.at("color", default: default-colors.at(calc.rem(idx, default-colors.len())))
    let dash-str = str(calc.round(dash, digits: 3)) + " " + str(calc.round(circ, digits: 3))
    let off-str = str(calc.round(-offset, digits: 3))
    svg-circles += "<circle cx='50' cy='50' r='36' fill='none' stroke='" + col + "' stroke-width='14' stroke-dasharray='" + dash-str + "' stroke-dashoffset='" + off-str + "' transform='rotate(-90 50 50)'/>"
    offset += dash
  }

  let svg = "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'>" + svg-circles + "</svg>"

  block(
    width: 100%,
    radius: radius,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    inset: (x: 14pt, y: 12pt),
    breakable: false,
    {
      if title != none {
        text(size: 0.92em, weight: "semibold", fill: c-fg, title)
        v(8pt)
      }
      grid(
        columns: (84pt, 1fr),
        column-gutter: 16pt,
        align: (center + horizon, left + horizon),
        box(
          width: 84pt,
          height: 84pt,
          {
            place(center + horizon, image(bytes(svg), width: 84pt, height: 84pt))
            if center-value != none or center-label != none {
              place(
                center + horizon,
                stack(
                  dir: ttb,
                  spacing: 1pt,
                  if center-value != none { align(center, text(size: 1.05em, weight: "bold", fill: c-fg, center-value)) },
                  if center-label != none { align(center, text(size: 0.68em, fill: c-muted, center-label)) },
                ),
              )
            }
          },
        ),
        stack(
          dir: ttb,
          spacing: 6pt,
          ..segments.enumerate().map(((idx, seg)) => {
            let col = seg.at("color", default: default-colors.at(calc.rem(idx, default-colors.len())))
            let val = seg.at("value", default: 0)
            let pct = calc.round((val / safe-total) * 100)
            grid(
              columns: (8pt, 1fr, auto),
              column-gutter: 8pt,
              align: (left + horizon, left + horizon, right + horizon),
              box(width: 8pt, height: 8pt, radius: 2pt, fill: rgb(col)),
              text(size: 0.85em, fill: c-fg, seg.at("label", default: "")),
              text(size: 0.82em, weight: "semibold", fill: c-muted, str(pct) + "%"),
            )
          }),
        ),
      )
    },
  )
}
