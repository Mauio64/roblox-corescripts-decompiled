local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local Toolkit = require(RecycledInlineLayout.Toolkit)

local TextLeaf = Toolkit.TextLeaf

local defineLeaf, definition = Toolkit.defineLeaf({
	name = "Text",
	view = TextLeaf.View,
	pool = TextLeaf.View,
	props = {
		Text = { layout = "split", delivery = "binding" },
		fontStyle = { layout = "measure", delivery = "binding" },
		SplitBy = { layout = "measure", delivery = "binding" },
		EngineTags = { layout = "measure", delivery = "binding", equals = Toolkit.Utils.deepEqual },
		textStyle = { layout = "none", delivery = "binding" },
		strokeStyle = { layout = "none", delivery = "binding" },
		strokeThickness = { layout = "none", delivery = "binding" }
	},
	measure = TextLeaf.measureFoundationText,
	split = TextLeaf.split,
	canForceSplit = true,
	trimStart = TextLeaf.trimStart,
	trimEnd = TextLeaf.trimEnd,
	merge = TextLeaf.createMerge(TextLeaf.label)
})

return { Text = defineLeaf, definition = definition }
