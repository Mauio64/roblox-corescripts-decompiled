local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens

local TileShape = require(AvatarWorkshop.Constants.TileShape)

local function SkinColorSwatch(props)
	local v = useTokens()

	return React.createElement(Foundation.View, {
		tag = "radius-circle",
		Size = UDim2.new(1, 0, 0, TileShape.MAX_THUMBNAIL_HEIGHT),
		aspectRatio = {
			AspectRatio = 1,
			AspectType = Enum.AspectType.FitWithinMaxSize,
			DominantAxis = Enum.DominantAxis.Width
		}
	}, {
		Color = React.createElement(Foundation.View, {
			tag = "size-full radius-circle",
			backgroundStyle = { Color3 = props.color, Transparency = 0 },
			stroke = props.isSelected and {
				Color = v.Color.Extended.White.White_100.Color3,
				Thickness = 4,
				BorderStrokePosition = Enum.BorderStrokePosition.Inner
			} or nil,
			stateLayer = { affordance = StateLayerAffordance.None },
			onActivated = props.onActivated
		})
	})
end

return SkinColorSwatch
