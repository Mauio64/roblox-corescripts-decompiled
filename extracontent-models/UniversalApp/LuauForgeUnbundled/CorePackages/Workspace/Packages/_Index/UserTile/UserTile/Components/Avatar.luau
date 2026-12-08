local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/Foundation")
local UserLib = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/UserLib")
local useTokens = Foundation.Hooks.useTokens
local userPresence = Foundation.Enums.UserPresence
local iconSize = Foundation.Enums.IconSize
local iconVariant = Foundation.Enums.IconVariant
local icon = Foundation.Icon
local image = Foundation.Image
local view = Foundation.View

local getStandardSizeAvatarHeadShotRbxthumb = UserLib.Utils.getStandardSizeAvatarHeadShotRbxthumb
local FFlagUserTileShowShimmerWhenLoading = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Flags/FFlagUserTileShowShimmerWhenLoading")

local function Avatar(props)
	local includeProfileFrame = props.includeProfileFrame ~= false
	local v5

	if FFlagUserTileShowShimmerWhenLoading and props.avatarThumbnailUrl then
		v5 = props.avatarThumbnailUrl
	else
		v5 = getStandardSizeAvatarHeadShotRbxthumb(props.userId, includeProfileFrame)
	end

	local v6 = useTokens()

	local v7 = if props.hover then v6.Color.Shift.Shift_400 else v6.Color.Shift.Shift_300

	local createElement = React.createElement
	local v9 = {
		tag = "aspect-1-1 position-center-center anchor-center-center size-full-full",
		ZIndex = props.ZIndex,
		LayoutOrder = props.layoutOrder
	}

	local v11 = if props.backplateStyle then React.createElement(view, {
		backgroundStyle = props.backplateStyle,
		tag = "position-center-center anchor-center-center radius-circle",
		Size = UDim2.new(1, 14, 1, 14),
		ZIndex = 0
	}) else nil

	local createElement2 = React.createElement

	local v14 = {
		AvatarImage = React.createElement(image, {
			LayoutOrder = 1,
			backgroundStyle = v7,
			tag = "size-full aspect-1-1 radius-circle align-x-center align-y-center row position-center-center anchor-center-center",
			Image = v5,
			ZIndex = 3
		}),
		GradientOverlay = 0
	}

	local v15 = if props.overlayIcon then React.createElement(
		view,
		{
			backgroundStyle = v6.Color.Surface.Surface_0,
			tag = "position-center-center anchor-center-center size-full aspect-1-1 radius-circle",
			ZIndex = 4
		},
		{
			Gradient = React.createElement("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.6027, 1),
					NumberSequenceKeypoint.new(0.7682, 0.53),
					NumberSequenceKeypoint.new(1, 0)
				})
			}),
			OverlayIconContainer = React.createElement(
				view,
				{
					tag = "position-bottom-center anchor-bottom-center auto-xy padding-bottom-medium",
					ZIndex = 5
				},
				{
					OverlayIcon = React.createElement(icon, {
						name = props.overlayIcon,
						variant = iconVariant.Filled,
						size = iconSize.Medium,
						style = v6.Color.Content.Emphasis,
						ZIndex = 5
					})
				}
			)
		}
	) else nil
	v14.GradientOverlay = v15
	local v10 = {
		Backplate = v11,
		AvatarThumbnail = createElement2(
			view,
			{ tag = "size-full position-center-center anchor-center-center" },
			v14
		),
		Icon = 0
	}

	local v16 = if props.userPresenceType == userPresence.Active or props.userPresenceType == userPresence.InExperience then React.createElement(image, {
		tag = "bg-surface-100 radius-circle auto-xy position-absolute",
		Image = "component_assets/circle_16",
		Size = UDim2.new(0.125, 4, 0.125, 4),
		Position = UDim2.new(0.8536, v6.Stroke.Thicker, 0.8536, v6.Stroke.Thicker),
		AnchorPoint = Vector2.new(0.5, 0.5),
		ZIndex = 5,
		stroke = {
			Thickness = v6.Stroke.Thicker,
			Color = v6.Color.Surface.Surface_100.Color3
		},
		imageStyle = v6.Color.System.Success
	}) else nil
	v10.Icon = v16
	return createElement(view, v9, v10)
end

return Avatar
