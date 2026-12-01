local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local HardBreak = require(RecycledInlineLayout.Definitions.HardBreak)

local function isElement(list): boolean
	if list == HardBreak then
		return true
	end

	if not (typeof(list) == "table" and table.isfrozen(list)) then
		return false
	end

	return (list.type == "Leaf" or list.type == "Span") and typeof(list.definition) == "table"
end

return isElement
