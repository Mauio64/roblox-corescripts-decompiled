local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local useLibraryAudioScrubInput = require(script.Parent.useLibraryAudioScrubInput)

local View = Foundation.View

local function LibraryAudioScrubInput(props)
	local ref, v = useLibraryAudioScrubInput({
		onScrubStarted = props.onScrubStarted,
		onScrub = props.onScrub,
		onScrubEnded = props.onScrubEnded
	})

	local createElement = React.createElement
	local v2 = { LayoutOrder = props.LayoutOrder, tag = "size-full-0 auto-y" }

	local v3 = { Slider = props.children, ScrubInput = 0 }
	local scrubInput

	if not props.isDisabled then
		scrubInput = React.createElement("TextButton", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Position = UDim2.fromScale(0.5, 0.5),
			Selectable = false,
			Size = UDim2.new(1, 0, 1, 24),
			Text = "",
			ZIndex = 2,
			ref = ref,
			[React.Event.InputBegan] = v
		})
	end

	v3.ScrubInput = scrubInput
	return createElement(View, v2, v3)
end

return LibraryAudioScrubInput
