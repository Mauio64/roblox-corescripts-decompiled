local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

require(RecycledInlineLayout.Types)

local function defineDecoration(p)
	return table.freeze({ type = "DecorationDefinition", name = p.name, view = p.view })
end

return defineDecoration
