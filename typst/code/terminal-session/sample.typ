// typst/code/terminal-session/sample.typ
#import "preset.typ": terminal-session

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#stack(
  spacing: 10pt,
  terminal-session(
    theme: "light",
    shell: "zsh",
    command: "typst compile thesis.typ thesis.pdf",
    output: "Compiled thesis.typ -> thesis.pdf in 142ms (0 warnings)",
    exit-code: 0,
  ),
  terminal-session(
    theme: "dark",
    shell: "bash",
    command: "pytest tests/integration/ -q",
    output: "1 failed, 24 passed in 3.18s",
    exit-code: 1,
  ),
)
