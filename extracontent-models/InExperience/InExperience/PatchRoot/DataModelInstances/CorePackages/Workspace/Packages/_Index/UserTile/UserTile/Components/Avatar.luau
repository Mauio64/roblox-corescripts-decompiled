local UserTile = script:FindFirstAncestor("UserTile")
local parent = UserTile.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local UserLib = require(parent.UserLib)
local useTokens = Foundation.Hooks.useTokens
local UserPresence = Foundation.Enums.UserPresence
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local Icon = Foundation.Icon
local Image = Foundation.Image
local View = Foundation.View

local getStandardSizeAvatarHeadShotRbxthumb = UserLib.Utils.getStandardSizeAvatarHeadShotRbxthumb
local FFlagUserTileShowShimmerWhenLoading = require(UserTile.Flags.FFlagUserTileShowShimmerWhenLoading)

local function Avatar(props)
	local includeProfileFrame = props.includeProfileFrame ~= false
	local image

	if FFlagUserTileShowShimmerWhenLoading and props.avatarThumbnailUrl then
		image = props.avatarThumbnailUrl
	else
		image = getStandardSizeAvatarHeadShotRbxthumb(props.userId, includeProfileFrame)
	end

	local v = useTokens()
	local backgroundStyle

	if props.hover then
		backgroundStyle = v.Color.Shift.Shift_400
	else
		backgroundStyle = v.Color.Shift.Shift_300
	end

	local createElement = React.createElement
	local v2 = {
		tag = "aspect-1-1 position-center-center anchor-center-center size-full-full",
		ZIndex = props.ZIndex,
		LayoutOrder = props.layoutOrder
	}
	local backplate

	if props.backplateStyle then
		backplate = React.createElement(View, {
			backgroundStyle = props.backplateStyle,
			tag = "position-center-center anchor-center-center radius-circle",
			Size = UDim2.new(1, 14, 1, 14),
			ZIndex = 0
		})
	end

	local createElement2 = React.createElement

	local v3 = {
		AvatarImage = React.createElement(Image, {
			LayoutOrder = 1,
			backgroundStyle = backgroundStyle,
			tag = "size-full aspect-1-1 radius-circle align-x-center align-y-center row position-center-center anchor-center-center",
			Image = image,
			ZIndex = 3
		}),
		GradientOverlay = 0
	}
	local gradientOverlay

	if props.overlayIcon then
		gradientOverlay = React.createElement(
			View,
			{
				backgroundStyle = v.Color.Surface.Surface_0,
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
					View,
					{
						tag = "position-bottom-center anchor-bottom-center auto-xy padding-bottom-medium",
						ZIndex = 5
					},
					{
						OverlayIcon = React.createElement(Icon, {
							name = props.overlayIcon,
							variant = IconVariant.Filled,
							size = IconSize.Medium,
							style = v.Color.Content.Emphasis,
							ZIndex = 5
						})
					}
				)
			}
		)
	end

	v3.GradientOverlay = gradientOverlay
	local v4 = {
		Backplate = backplate,
		AvatarThumbnail = createElement2(View, {
			tag = "size-full position-center-center anchor-center-center"
		}, v3),
		Icon = 0
	}
	local icon

	if props.userPresenceType == UserPresence.Active or props.userPresenceType == UserPresence.InExperience then
		icon = React.createElement(Image, {
			tag = "bg-surface-100 radius-circle auto-xy position-absolute",
			Image = "component_assets/circle_16",
			Size = UDim2.new(0.125, 4, 0.125, 4),
			Position = UDim2.new(0.8536, v.Stroke.Thicker, 0.8536, v.Stroke.Thicker),
			AnchorPoint = Vector2.new(0.5, 0.5),
			ZIndex = 5,
			stroke = { Thickness = v.Stroke.Thicker, Color = v.Color.Surface.Surface_100.Color3 },
			imageStyle = v.Color.System.Success
		})
	end

	v4.Icon = icon
	return createElement(View, v2, v4)
end

return Avatar
