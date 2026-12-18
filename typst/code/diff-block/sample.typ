// typst/code/diff-block/sample.typ
#import "preset.typ": diff-block

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let patch = (
  ("ctx", "cache:"),
  ("del", "  ttl_seconds: 60"),
  ("add", "  ttl_seconds: 300"),
  ("add", "  stale_while_revalidate: true"),
  ("ctx", "  max_entries: 10000"),
)

#stack(
  spacing: 10pt,
  diff-block(theme: "light", file-path: "deploy/cache.yaml", lines: patch),
  diff-block(theme: "dark", file-path: "deploy/cache.yaml", lines: patch),
)
