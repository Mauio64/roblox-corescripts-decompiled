local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Signals = require(parent.Signals)

local Toolkit = require(RecycledInlineLayout.Toolkit)

local TextLeaf = Toolkit.TextLeaf

local function clearSelection(current) -- 1 equivalent call inferred from this helper
	if current == nil then
		return
	end

	if current:IsFocused() then
		current:ReleaseFocus()
	end

	current.SelectionStart = -1
	current.CursorPosition = -1
end

local function SelectableTextView(p)
	local ref = React.useRef(nil)

	local v = Toolkit.Utils.useRecyclingAssignment()
	React.useLayoutEffect(function()
		local v2 = nil
		return Signals.createEffect(function(p2)
			local v3 = v(p2)
			local key

			if v3 then
				key = v3.key
			end

			if key == nil or v2 ~= nil and key ~= v2 then
				clearSelection(ref.current) -- inferred equivalent call
			end

			v2 = key or v2
		end)
	end, { v })

	Toolkit.Utils.useTestId(p.testId, { ref })

	local styleProps = TextLeaf.styleProps(p, Foundation.Hooks.useTokens())
	styleProps.BackgroundTransparency = 1
	styleProps.BorderSizePixel = 0
	styleProps.Size = UDim2.fromScale(1, 1)
	styleProps.Text = p.Text
	styleProps.TextEditable = false
	styleProps.ClearTextOnFocus = false
	styleProps.TextWrapped = false
	styleProps.RichText = false
	styleProps.ref = ref
	return React.createElement("TextBox", styleProps)
end

local defineLeaf, definition = Toolkit.defineLeaf({
	name = "SelectableText",
	view = React.memo(SelectableTextView),
	props = {
		Text = { layout = "split", delivery = "binding" },
		fontStyle = { layout = "measure", delivery = "binding" },
		SplitBy = { layout = "measure", delivery = "binding" },
		textStyle = { layout = "none", delivery = "binding" }
	},
	measure = TextLeaf.measure,
	split = TextLeaf.split,
	canForceSplit = true,
	trimStart = TextLeaf.trimStart,
	trimEnd = TextLeaf.trimEnd
})

return { SelectableText = defineLeaf, definition = definition }
