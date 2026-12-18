// typst/api-endpoint/sample.typ
#import "preset.typ": api-endpoint

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt)

#let endpoint-params = (
  (name: "tenant_id", type: "uuid", required: true, desc: "Target tenant identifier."),
  (name: "dry_run", type: "bool", required: false, desc: "Validate without persisting changes."),
)

#stack(
  spacing: 10pt,
  api-endpoint(
    theme: "light",
    method: "POST",
    path: "/v1/documents/render",
    summary: "Compiles a Typst preset with custom tokens into a PDF artifact.",
    params: endpoint-params,
  ),
  api-endpoint(
    theme: "dark",
    method: "DELETE",
    path: "/v1/documents/cache",
    summary: "Purges rendered artifacts for the specified tenant.",
    params: endpoint-params,
  ),
)
