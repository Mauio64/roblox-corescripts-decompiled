local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Foundation")
local useScreenSize = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks").useScreenSize

local view = Foundation.View

local loadableImage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UIBlox").App.Loading.LoadableImage

local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local useProfileCardWidth = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfileCardWidth")

local FFlagProfilePlatformCoverPhotoAspectRatio = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformCoverPhotoAspectRatio")

local function interpolateHeight(p2, p3, p4)
	return p2 + (p3 - p2) * p4
end

local function useMeasuredWidth(p2)
	local state, setState = React.useState(p2)
	return state, (React.useCallback(function(p3)
		setState(p3.AbsoluteSize.X)
	end, {}))
end

local function CoverPhoto(props)
	local v5 = props.profileFormFactorInfo.formFactor == Enums.ProfileFormFactor.Wide
	local v6 = props.profileFormFactorInfo.formFactor == Enums.ProfileFormFactor.PeekView
	local isFullView = props.profileFormFactorInfo.isFullView

	local v7 = useScreenSize()
	local v8, v9

	if FFlagProfilePlatformCoverPhotoAspectRatio then
		v8, v9 = useMeasuredWidth(useProfileCardWidth(v5))

		if isFullView then
			v8 = v7.X
		end
	else
		v8 = 0
	end

	local function fn()
		if FFlagProfilePlatformCoverPhotoAspectRatio then
			return (math.min(v8 / 3, v6 and not isFullView and 356 or 456))
		end

		if v6 then
			return 393
		end

		return 456
	end

	local v12 = React.useMemo(fn, {
		v6,
		isFullView,
		props.peekViewOpenPercent,
		if FFlagProfilePlatformCoverPhotoAspectRatio then v8 else nil
	})

	local v13 = React.useMemo(function()
		if FFlagProfilePlatformCoverPhotoAspectRatio then
			return v12
		end

		if v6 and not isFullView then
			return 295 + 98 * props.peekViewOpenPercent
		end

		return v12
	end, { v6, isFullView, props.peekViewOpenPercent, v12 })

	local v14 = not FFlagProfilePlatformCoverPhotoAspectRatio and 100 or math.floor(v13 * 100 / 456)

	local v15 = v13 - v14
	local v16 = v13 - props.parallaxOffset
	local v17 = v15 - props.parallaxOffset

	local v18 = if isFullView then UDim.new(0, v7.X) else UDim.new(1, 0)
	return React.createElement(
		view,
		{
			LayoutOrder = props.layoutOrder,
			Size = UDim2.new(v18, UDim.new(0, v15)),
			ZIndex = -1,
			onAbsoluteSizeChanged = v9
		},
		{
			ParallaxWrapper = React.createElement(
				view,
				{
					Size = UDim2.new(1, 0, 0, v17),
					Position = UDim2.new(0, 0, 0, props.parallaxOffset)
				},
				{
					CoverPhotoWrapper = React.createElement(
						view,
						{ Size = UDim2.new(1, 0, 0, v16), ClipsDescendants = true },
						{
							CoverPhoto = React.createElement(loadableImage, {
								AnchorPoint = Vector2.new(0.5, 0.5),
								BackgroundTransparency = 1,
								Image = props.coverPhotoThumbnail,
								Position = UDim2.fromScale(0.5, 0.5),
								ScaleType = Enum.ScaleType.Crop,
								Size = UDim2.new(1, 0, 0, v12),
								useShimmerAnimationWhileLoading = true
							})
						}
					),
					GradientWrapper = React.createElement(view, {
						Size = UDim2.new(1, 0, 0, v14),
						Position = UDim2.new(0, 0, 0, v17),
						tag = (v5 or isFullView) and "bg-surface-0" or "bg-surface-100"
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
