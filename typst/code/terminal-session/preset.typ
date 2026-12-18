// typst/code/terminal-session/preset.typ
#let terminal-session(
  theme: "dark", // "dark" | "light"
  shell: "bash",
  command: "",
  output: none,
  exit-code: 0,
  radius: 6pt,
) = {
  let is-dark = theme == "dark"
  let c-bg = if is-dark { rgb("#11111B") } else { rgb("#FAFAFA") }
  let c-hdr = if is-dark { rgb("#181825") } else { rgb("#F4F4F5") }
  let c-fg = if is-dark { rgb("#CDD6F4") } else { rgb("#18181B") }
  let c-muted = if is-dark { rgb("#A6ADC8") } else { rgb("#71717A") }
  let c-prompt = if is-dark { rgb("#A6E3A1") } else { rgb("#0F766E") }
  let c-border = if is-dark { rgb("#313244") } else { rgb("#E4E4E7") }
  let ok = exit-code == 0
  let c-exit-bg = if is-dark {
    if ok { rgb("#172A24") } else { rgb("#2F1B24") }
  } else {
    if ok { rgb("#F0FDFA") } else { rgb("#FEF2F2") }
  }
  let c-exit-fg = if is-dark {
    if ok { rgb("#A6E3A1") } else { rgb("#F38BA8") }
  } else {
    if ok { rgb("#0F766E") } else { rgb("#B91C1C") }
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
        grid(
          columns: (1fr, auto),
          align: (left + horizon, right + horizon),
          text(size: 0.78em, weight: "semibold", fill: c-muted, upper(shell)),
          box(
            fill: c-exit-bg,
            radius: 3pt,
            inset: (x: 6pt, y: 1.5pt),
            text(size: 0.72em, weight: "bold", fill: c-exit-fg, [exit #exit-code]),
          ),
        ),
      )
      block(
        width: 100%,
        inset: (x: 12pt, y: 10pt),
        stack(
          dir: ttb,
          spacing: 6pt,
          text(size: 0.86em, [
            #text(weight: "bold", fill: c-prompt, raw("$ "))
            #text(weight: "semibold", fill: c-fg, raw(command))
          ]),
          if output != none {
            text(size: 0.82em, fill: c-muted, raw(output))
          },
        ),
      )
    },
  )
}

#let apply(theme: "dark", accent: auto, body) = {
  show raw.where(block: true): it => terminal-session(
    theme: theme,
    shell: if it.lang != none { it.lang } else { "bash" },
    command: it.text,
  )
  body
}
