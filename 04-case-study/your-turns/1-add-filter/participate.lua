Div = function(el)
  if not el.classes:includes("participate") then
    return nil
  end

  local results = pandoc.Blocks({})
  results:extend(el.content)
  results:insert(pandoc.Para(pandoc.Str("Answer in our Discord!")))
  return results
end