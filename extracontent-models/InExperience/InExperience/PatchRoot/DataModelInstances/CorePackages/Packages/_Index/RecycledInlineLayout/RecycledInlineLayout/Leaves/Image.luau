local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local React = require(parent.React)

local Toolkit = require(RecycledInlineLayout.Toolkit)

local function withDefault(object, p) -- 6 equivalent calls inferred from this helper
	return object:map(function(p2)
		return if p2 == nil then p else p2
	end)
end

local function ImageView(props)
	local ref = React.useRef(nil)
	Toolkit.Utils.useTestId(props.testId, { ref })
	return React.createElement("ImageLabel", {
		ref = ref,
		Size = UDim2.fromScale(1, 1),
		Image = props.Image,
		ImageColor3 = withDefault(props.ImageColor3, Color3.new(1, 1, 1)), -- inferred equivalent call
		ImageTransparency = withDefault(props.ImageTransparency, 0), -- inferred equivalent call
		BackgroundColor3 = withDefault(props.BackgroundColor3, Color3.new(1, 1, 1)), -- inferred equivalent call
		BackgroundTransparency = withDefault(props.BackgroundTransparency, 1), -- inferred equivalent call
		BorderSizePixel = 0,
		ScaleType = withDefault(props.ScaleType, Enum.ScaleType.Stretch), -- inferred equivalent call
		ResampleMode = withDefault(props.ResampleMode, Enum.ResamplerMode.Default) -- inferred equivalent call
	})
end

local defineLeaf, definition = Toolkit.defineLeaf({
	name = "Image",
	view = React.memo(ImageView),
	props = {
		Width = { layout = "measure", delivery = "binding" },
		Height = { layout = "measure", delivery = "binding" },
		Image = { layout = "none", delivery = "binding" },
		ImageColor3 = { layout = "none", delivery = "binding" },
		ImageTransparency = { layout = "none", delivery = "binding" },
		BackgroundColor3 = { layout = "none", delivery = "binding" },
		BackgroundTransparency = { layout = "none", delivery = "binding" },
		ScaleType = { layout = "none", delivery = "binding" },
		ResampleMode = { layout = "none", delivery = "binding" }
	},
	measure = function(p)
		return Vector2.new(p.Width or 0, p.Height or 0)
	end
})

return { Image = defineLeaf, definition = definition }
