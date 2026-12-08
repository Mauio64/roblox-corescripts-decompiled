local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iMv")

local view = module2.View
local image = module2.Image

local numberSequence = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.25, 0),
	NumberSequenceKeypoint.new(0.5, 0.1),
	NumberSequenceKeypoint.new(0.75, 0.5),
	NumberSequenceKeypoint.new(1, 1)
})

local function GroupHeaderCover(props)
	local v5 = math.min(math.floor(props.width * 456 / 1440), 456)
	local v6 = math.floor(v5 * 100 / 456)
	local v7 = v5 - v6

	return module.createElement(
		view,
		{ Size = UDim2.new(1, 0, 0, v7), ZIndex = -1, LayoutOrder = props.layoutOrder },
		{
			Photo = module.createElement(image, {
				Image = `rbxthumb://type=Asset&id={props.coverPhotoId}&w={1440}&h={456}`,
				Size = UDim2.new(1, 0, 0, v5),
				ScaleType = Enum.ScaleType.Crop,
				tag = "bg-surface-100",
				testId = "GroupHeader.Cover"
			}),
			Fade = module.createElement(
				view,
				{
					Size = UDim2.new(1, 0, 0, v6),
					Position = UDim2.fromOffset(0, v7),
					ZIndex = 2,
					tag = "bg-surface-0"
				},
				{
					Gradient = module.createElement("UIGradient", {
						Rotation = 270,
						Transparency = numberSequence
					})
				}
			)
		}
	)
end

return GroupHeaderCover
