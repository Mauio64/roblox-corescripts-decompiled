local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local Reactive = require(RecycledInlineLayout.Utils.Reactive)
require(RecycledInlineLayout.Types)
local flatten = require(RecycledInlineLayout.Layout.flatten)
local layout = require(RecycledInlineLayout.Layout.layout)
local measureText = require(RecycledInlineLayout.Measure.measureText)

local function measureNaturalWidth(p, p2)
	local v = flatten(p, Reactive.peek)
	return (math.ceil(layout(v, 1e999, {}, p2 or { measureText = measureText, tokens = nil }).naturalWidth))
end

return measureNaturalWidth
