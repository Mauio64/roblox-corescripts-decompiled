local parent = script:FindFirstAncestor("Moments").Parent
local BuilderIcons = require(parent.BuilderIcons)
local Foundation = require(parent.Foundation)
local MomentsCommon = require(parent.MomentsCommon)
local React = require(parent.React)

local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local useTokens = Foundation.Hooks.useTokens
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop

local function MomentSearchTileView(props)
	local v = useTokens()
	local white_100 = v.Color.Extended.White.White_100
	local v2 = props.reactionText ~= nil

	local createElement = React.createElement
	local v3 = {
		LayoutOrder = props.LayoutOrder,
		onActivated = props.onActivated,
		tag = "size-full radius-small clip",
		testId = `--moments-search-tile-{props.id}`
	}
	local v4 = {
		Media = React.createElement(MomentsCommon.Media.MomentMediaTile, {
			mediaItem = props.mediaItem,
			isActive = false
		}),
		BottomGradient = 0,
		Reactions = 0
	}
	local bottomGradient

	if v2 then
		bottomGradient = React.createElement(GradientBackdrop, {
			anchorPoint = Vector2.new(0, 1),
			color3 = v.Color.Common.Scrim.Color3,
			position = UDim2.fromScale(0, 1),
			rotation = -90,
			size = UDim2.fromScale(1, 0.5),
			startingTransparency = 0,
			zIndex = 2
		})
	end

	v4.BottomGradient = bottomGradient
	local reactions

	if v2 then
		reactions = React.createElement(
			View,
			{
				tag = "row align-y-center gap-xxsmall position-bottom-right anchor-bottom-right auto-xy padding-small",
				ZIndex = 3
			},
			{
				Icon = React.createElement(Icon, {
					LayoutOrder = 1,
					name = BuilderIcons.Icon.ThumbUp,
					variant = BuilderIcons.IconVariant.Filled,
					size = Foundation.Enums.IconSize.XSmall,
					style = white_100
				}),
				Count = React.createElement(Text, {
					LayoutOrder = 2,
					Text = props.reactionText,
					textStyle = white_100,
					tag = "auto-xy text-body-small"
				})
			}
		)
	end

	v4.Reactions = reactions
	return createElement(View, v3, v4)
end

return MomentSearchTileView
