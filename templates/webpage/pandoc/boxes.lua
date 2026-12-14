local labels = {
  intuition = "Intuition",
  example = "Example",
  exercise = "Exercise",
}

function Div(div)
  for _, class in ipairs(div.classes) do
    local label = labels[class]
    if label then
      local title = div.attributes.title
      if title and title ~= "" then
        label = label .. " — " .. title
      end
      div.attributes.title = nil
      table.insert(div.classes, "content-box")
      local heading = pandoc.Div(
        { pandoc.Para({ pandoc.Str(label) }) },
        pandoc.Attr("", { "box-title" })
      )
      local body = pandoc.Div(div.content, pandoc.Attr("", { "box-body" }))
      return pandoc.Div({ heading, body }, div.attr)
    end
  end
end
