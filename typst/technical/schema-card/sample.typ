// typst/technical/schema-card/sample.typ
#import "preset.typ": schema-card

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let cols = (
  (name: "id", type: "uuid", tag: "PK", desc: "Immutable record identifier."),
  (name: "tenant_id", type: "uuid", tag: "FK", desc: "Owning organization reference."),
  (name: "email", type: "varchar", tag: "UQ", desc: "Normalized lowercase address."),
)

#stack(
  spacing: 10pt,
  schema-card(theme: "light", entity: "public.accounts", fields: cols),
  schema-card(theme: "dark", entity: "public.accounts", fields: cols),
)
