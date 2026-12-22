-- writes each paragraph as the space filter leaves it: characters, ␣ for a space, ~ for a no-break penalty
local function show(head)
  local t = {}
  for n in node.traverse(head) do
    if n.id == node.id("glyph") then t[#t+1] = utf8.char(n.char)
    elseif n.id == node.id("glue") and (n.subtype == 13 or n.subtype == 14 or n.subtype == 0) and n.width > 0 then t[#t+1] = "␣"
    elseif n.id == node.id("penalty") and n.penalty >= 10000 then t[#t+1] = "~"
    elseif n.id == node.id("math") then t[#t+1] = "$" end
  end
  local f = io.open(tex.jobname .. ".nodes.txt", "a"); f:write(table.concat(t) .. "\n"); f:close()
  return true
end
luatexbase.add_to_callback("pre_linebreak_filter", show, "test.show")
for _, d in ipairs(luatexbase.callback_descriptions("pre_linebreak_filter")) do
  if d == "olp.cjk-space" then luatexbase.declare_callback_rule("pre_linebreak_filter", "test.show", "after", d)
  elseif not (d == "test.show") then luatexbase.declare_callback_rule("pre_linebreak_filter", "test.show", "before", d) end
end
local f = io.open(tex.jobname .. ".nodes.txt", "a"); f:write("ORDER " .. table.concat(luatexbase.callback_descriptions("pre_linebreak_filter"), " | ") .. "\n"); f:close()
