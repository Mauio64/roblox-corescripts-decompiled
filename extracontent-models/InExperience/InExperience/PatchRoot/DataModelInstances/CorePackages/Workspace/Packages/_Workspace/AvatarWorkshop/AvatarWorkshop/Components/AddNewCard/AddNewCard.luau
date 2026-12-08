local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local TileShape = require(AvatarWorkshop.Constants.TileShape)

local function AddNewCard(props)
	local createElement = React.createElement
	local view = Foundation.View
	local v = { tag = "size-full", LayoutOrder = props.LayoutOrder }

	local createElement2 = React.createElement
	local view2 = Foundation.View
	local v2 = {
		tag = "col gap-small size-full-0 auto-y",
		onActivated = props.onActivated,
		stateLayer = { affordance = StateLayerAffordance.None },
		testId = "avatar-workshop-add-new-card"
	}

	local createElement3 = React.createElement
	local image = Foundation.Image
	local v3 = {
		tag = "radius-medium clip bg-shift-200",
		Size = UDim2.new(1, 0, 0, TileShape.MAX_THUMBNAIL_HEIGHT),
		aspectRatio = 0,
		ScaleType = 0,
		LayoutOrder = 1,
		Image = ""
	}
	local aspectRatio

	if props.tileShape == "Tall" then
		aspectRatio = TileShape.TALL_ASPECT
	else
		aspectRatio = TileShape.SQUARE_ASPECT
	end

	v3.aspectRatio = {
		AspectRatio = aspectRatio,
		AspectType = Enum.AspectType.FitWithinMaxSize,
		DominantAxis = Enum.DominantAxis.Width
	}

	v3.ScaleType = Enum.ScaleType.Crop
	return createElement(view, v, {
		Card = createElement2(view2, v2, { Thumbnail = createElement3(image, v3) }),
		Icon = React.createElement(Foundation.Icon, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			name = IconName.PlusLarge,
			size = IconSize.Large,
			ZIndex = 2
		})
	})
end

return AddNewCard
