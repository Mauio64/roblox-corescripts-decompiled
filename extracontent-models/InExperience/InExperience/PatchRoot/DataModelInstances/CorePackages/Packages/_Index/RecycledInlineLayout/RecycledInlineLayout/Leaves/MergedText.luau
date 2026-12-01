local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local TextBase = require(RecycledInlineLayout.Leaves.TextBase)
local TextView = require(RecycledInlineLayout.Leaves.TextView)
require(RecycledInlineLayout.Types)
local defineLeaf = require(RecycledInlineLayout.Definitions.defineLeaf)
local getFontFace = require(RecycledInlineLayout.Utils.getFontFace)

local _, definition = defineLeaf({
	name = "MergedText",
	view = TextView,
	pool = TextView,
	props = {
		Markup = { layout = "none", delivery = "binding" },
		fontStyle = { layout = "none", delivery = "binding" },
		textStyle = { layout = "none", delivery = "binding" },
		strokeStyle = { layout = "none", delivery = "binding" },
		strokeThickness = { layout = "none", delivery = "binding" }
	},
	measure = function(p, p2)
		local v = not (p.fontStyle and p.fontStyle.FontSize) and 16 or p.fontStyle.FontSize
		return TextBase.withFoundationPadding(
			p2.measureText(p.Markup or "", getFontFace(p.fontStyle), v, true),
			p.fontStyle,
			p2
		)
	end
})

return { definition = definition }
