Span = function(el)
  if not el.classes:includes("says") then
    return nil
  end

  local results = pandoc.Inlines({})
  results:insert(pandoc.Str('Simon says '))
  results:insert(pandoc.Space())
  results:insert(pandoc.Quoted('DoubleQuote', el.content))
  return results

end