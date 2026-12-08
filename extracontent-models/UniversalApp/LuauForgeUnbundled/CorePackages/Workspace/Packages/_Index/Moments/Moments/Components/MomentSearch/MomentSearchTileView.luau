local BuilderIcons = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/BuilderIcons")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local view = Foundation.View
local text = Foundation.Text
local icon = Foundation.Icon
local useTokens = Foundation.Hooks.useTokens
local gradientBackdrop = MomentsCommon.Components.GradientBackdrop

local function MomentSearchTileView(props)
	local v5 = useTokens()
	local white_100 = v5.Color.Extended.White.White_100
	local v6 = props.reactionText ~= nil

	local createElement = React.createElement
	local v8 = {
		LayoutOrder = props.LayoutOrder,
		onActivated = props.onActivated,
		tag = "size-full radius-small clip",
		testId = `--moments-search-tile-{props.id}`
	}
	local v9 = {
		Media = React.createElement(MomentsCommon.Media.MomentMediaTile, {
			mediaItem = props.mediaItem,
			isActive = false
		}),
		BottomGradient = 0,
		Reactions = 0
	}

	local v10 = if v6 then React.createElement(gradientBackdrop, {
		anchorPoint = Vector2.new(0, 1),
		color3 = v5.Color.Common.Scrim.Color3,
		position = UDim2.fromScale(0, 1),
		rotation = -90,
		size = UDim2.fromScale(1, 0.5),
		startingTransparency = 0,
		zIndex = 2
	}) else nil
	v9.BottomGradient = v10

	local v11 = if v6 then React.createElement(
		view,
		{
			tag = "row align-y-center gap-xxsmall position-bottom-right anchor-bottom-right auto-xy padding-small",
			ZIndex = 3
		},
		{
			Icon = React.createElement(icon, {
				LayoutOrder = 1,
				name = BuilderIcons.Icon.ThumbUp,
				variant = BuilderIcons.IconVariant.Filled,
				size = Foundation.Enums.IconSize.XSmall,
				style = white_100
			}),
			Count = React.createElement(text, {
				LayoutOrder = 2,
				Text = props.reactionText,
				textStyle = white_100,
				tag = "auto-xy text-body-small"
			})
		}
	) else nil
	v9.Reactions = v11
	return createElement(view, v8, v9)
end

return MomentSearchTileView
