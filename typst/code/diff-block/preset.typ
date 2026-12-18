// typst/code/diff-block/preset.typ
#let diff-block(
  theme: "light", // "light" | "dark"
  file-path: "config.yaml",
  lines: (), // array of ("add" | "del" | "ctx", text) tuples
  radius: 6pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#1E1E2E") } else { white }
  let c-hdr = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }

  let line-style(kind) = {
    if is-dark {
      if kind == "add" { (bg: rgb("#172A24"), fg: rgb("#A6E3A1"), sign: "+") }
      else if kind == "del" { (bg: rgb("#2F1B24"), fg: rgb("#F38BA8"), sign: "-") }
      else { (bg: c-bg, fg: c-muted, sign: " ") }
    } else {
      if kind == "add" { (bg: rgb("#F0FDF4"), fg: rgb("#15803D"), sign: "+") }
      else if kind == "del" { (bg: rgb("#FEF2F2"), fg: rgb("#B91C1C"), sign: "-") }
      else { (bg: c-bg, fg: c-muted, sign: " ") }
    }
  }

  block(
    width: 100%,
    radius: radius,
    clip: true,
    fill: c-bg,
    stroke: 0.6pt + c-border,
    breakable: true,
    {
      block(
        width: 100%,
        fill: c-hdr,
        inset: (x: 12pt, y: 6pt),
        stroke: (bottom: 0.5pt + c-border),
        text(size: 0.8em, weight: "semibold", fill: c-fg, raw(file-path)),
      )
      stack(
        dir: ttb,
        spacing: 0pt,
        ..lines.map(((kind, content)) => {
          let st = line-style(kind)
          block(
            width: 100%,
            fill: st.bg,
            inset: (x: 10pt, y: 3pt),
            grid(
              columns: (10pt, 1fr),
              column-gutter: 6pt,
              text(size: 0.82em, weight: "bold", fill: st.fg, raw(st.sign)),
              text(size: 0.82em, fill: if kind == "ctx" { c-fg } else { st.fg }, raw(content)),
            ),
          )
        }),
      )
    },
  )
}

#let apply(theme: "light", accent: auto, body) = {
  show raw.where(block: true): it => {
    let parsed = it.text.split("\n").map(ln => {
      if ln.starts-with("+") { ("add", ln.slice(1).trim(at: start)) }
      else if ln.starts-with("-") { ("del", ln.slice(1).trim(at: start)) }
      else { ("ctx", ln) }
    })
    diff-block(
      theme: theme,
      file-path: if it.lang != none { it.lang } else { "diff" },
      lines: parsed,
    )
  }
  body
}
