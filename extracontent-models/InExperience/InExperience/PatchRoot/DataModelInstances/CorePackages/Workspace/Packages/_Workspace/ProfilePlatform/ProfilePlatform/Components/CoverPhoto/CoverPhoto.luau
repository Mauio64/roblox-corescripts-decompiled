local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useScreenSize = RobloxAppHooks.useScreenSize

local View = Foundation.View

local UIBlox = require(parent.UIBlox)
local LoadableImage = UIBlox.App.Loading.LoadableImage

local Enums = require(ProfilePlatform.Common.Enums)
local useProfileCardWidth = require(ProfilePlatform.Hooks.useProfileCardWidth)

local FFlagProfilePlatformCoverPhotoAspectRatio = require(ProfilePlatform.Flags.FFlagProfilePlatformCoverPhotoAspectRatio)

local function interpolateHeight(p: number, p2: number, p3: number)
	return p + (p2 - p) * p3
end

local function useMeasuredWidth(p: number)
	local state, setState = React.useState(p)
	return state, (React.useCallback(function(p2)
		setState(p2.AbsoluteSize.X)
	end, {}))
end

local function CoverPhoto(props)
	local v = props.profileFormFactorInfo.formFactor == Enums.ProfileFormFactor.Wide
	local v2 = props.profileFormFactorInfo.formFactor == Enums.ProfileFormFactor.PeekView
	local isFullView = props.profileFormFactorInfo.isFullView

	local v3 = useScreenSize()
	local v4, onAbsoluteSizeChanged

	if FFlagProfilePlatformCoverPhotoAspectRatio then
		v4, onAbsoluteSizeChanged = useMeasuredWidth(useProfileCardWidth(v))

		if isFullView then
			v4 = v3.X
		end
	else
		v4 = 0
	end

	local useMemo = React.useMemo
	local function fn()
		if FFlagProfilePlatformCoverPhotoAspectRatio then
			return (math.min(v4 / 3, v2 and not isFullView and 356 or 456))
		end

		return if v2 then 393 else 456
	end

	local peekViewOpenPercent = props.peekViewOpenPercent
	local v5

	if FFlagProfilePlatformCoverPhotoAspectRatio then
		v5 = v4
	end

	local v6 = useMemo(fn, { v2, isFullView, peekViewOpenPercent, v5 })

	local v7 = React.useMemo(function()
		if FFlagProfilePlatformCoverPhotoAspectRatio then
			return v6
		end

		if v2 and not isFullView then
			return props.peekViewOpenPercent * 98 + 295
		end

		return v6
	end, { v2, isFullView, props.peekViewOpenPercent, v6 })

	local v8 = not FFlagProfilePlatformCoverPhotoAspectRatio and 100 or math.floor(v7 * 100 / 456)

	local v9 = v7 - v8
	local v10 = v7 - props.parallaxOffset
	local v11 = v9 - props.parallaxOffset
	local v12

	if isFullView then
		v12 = UDim.new(0, v3.X)
	else
		v12 = UDim.new(1, 0)
	end

	return React.createElement(
		View,
		{
			LayoutOrder = props.layoutOrder,
			Size = UDim2.new(v12, UDim.new(0, v9)),
			ZIndex = -1,
			onAbsoluteSizeChanged = onAbsoluteSizeChanged
		},
		{
			ParallaxWrapper = React.createElement(
				View,
				{
					Size = UDim2.new(1, 0, 0, v11),
					Position = UDim2.new(0, 0, 0, props.parallaxOffset)
				},
				{
					CoverPhotoWrapper = React.createElement(
						View,
						{ Size = UDim2.new(1, 0, 0, v10), ClipsDescendants = true },
						{
							CoverPhoto = React.createElement(LoadableImage, {
								AnchorPoint = Vector2.new(0.5, 0.5),
								BackgroundTransparency = 1,
								Image = props.coverPhotoThumbnail,
								Position = UDim2.fromScale(0.5, 0.5),
								ScaleType = Enum.ScaleType.Crop,
								Size = UDim2.new(1, 0, 0, v6),
								useShimmerAnimationWhileLoading = true
							})
						}
					),
					GradientWrapper = React.createElement(View, {
						Size = UDim2.new(1, 0, 0, v8),
						Position = UDim2.new(0, 0, 0, v11),
						tag = (v or isFullView) and "bg-surface-0" or "bg-surface-100"
					}, {
						Gradient = React.createElement("UIGradient", {
							Rotation = 270,
							Transparency = NumberSequence.new({
								NumberSequenceKeypoint.new(0, 0),
								NumberSequenceKeypoint.new(0.25, 0),
								NumberSequenceKeypoint.new(0.5, 0.1),
								NumberSequenceKeypoint.new(0.75, 0.5),
								NumberSequenceKeypoint.new(1, 1)
							})
						})
					})
				}
			)
		}
	)
end

return CoverPhoto
