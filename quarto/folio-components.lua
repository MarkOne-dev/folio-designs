local function has_class(element, class)
  return element.classes:includes(class)
end

local function attribute(element, name, fallback)
  return element.attributes[name] or fallback
end

function Div(element)
  if has_class(element, "callout") then
    local kind = attribute(element, "kind", "note")
    local title = attribute(element, "title", kind:gsub("^%l", string.upper))
    return pandoc.Div({
      pandoc.Div({pandoc.Str(title)}, {class = "folio-callout-title"}),
      pandoc.Div(element.content, {class = "folio-callout-content"})
    }, {class = "folio-callout folio-callout-" .. kind})
  end

  if has_class(element, "code-block") then
    return pandoc.Div(element.content, {class = "folio-code-block", attributes = element.attributes})
  end

  if has_class(element, "quote") then
    return pandoc.Div(element.content, {class = "folio-quote"})
  end

  if has_class(element, "section") then
    return pandoc.Div(element.content, {class = "folio-section", attributes = element.attributes})
  end

  return element
end

function Header(element)
  if element.level == 1 then
    element.classes:insert("folio-section-heading")
  end
  return element
end

function Image(element)
  if element.caption and #element.caption > 0 then
    return pandoc.Figure(element, element.caption, element.attributes)
  end
  return element
end

return {
  {Div = Div},
  {Header = Header},
  {Image = Image}
}
