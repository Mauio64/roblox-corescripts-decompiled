local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Foundation")
local getTestId = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/RoactUtils").getTestId
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Responsive")
require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local VideoUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/VideoUtils")

local SduiGameVideoThumbnail = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/SduiGameVideoThumbnail")
local getSduiFullBleedHeroFades = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/getSduiFullBleedHeroFades")

local getInputModeStore = Responsive.GetInputModeStore
local useTokens = Foundation.Hooks.useTokens
local videoEndReason = VideoUtils.AnalyticsEnums.VideoEndReason

local function getMediaHeight(p2)
	return (math.ceil(p2 / (16 / 9)))
end

local function SduiFullBleedHero(props)
	local v5 = useTokens()
	local universeId = props.universeId or ""
	local placeId = props.placeId or ""

	local ref = React.useRef(nil)

	local v6, v7 = React.useBinding({
		heroWidth = 0,
		heroHeight = 0,
		leftBleed = 0,
		rightBleed = 0,
		topBleed = 0
	})
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)

	local v8 = React.useCallback(function()
		local current = ref.current

		if current == nil then
			return
		end

		local current2 = if props.verticalScrollingFrameRef then props.verticalScrollingFrameRef.current else nil

		local v9 = {
			heroWidth = current.AbsoluteSize.X,
			heroHeight = current.AbsoluteSize.Y,
			leftBleed = 0,
			rightBleed = 0,
			topBleed = 0
		}

		if current2 then
			local absolutePosition = current.AbsolutePosition
			local absolutePosition2 = current2.AbsolutePosition
			local x = current2.AbsoluteWindowSize.X
			local v10 = absolutePosition.Y - absolutePosition2.Y + current2.CanvasPosition.Y
			v9.leftBleed = math.max(0, absolutePosition.X - absolutePosition2.X)
			v9.rightBleed = math.max(
				0,
				absolutePosition2.X + x - (absolutePosition.X + current.AbsoluteSize.X)
			)
			v9.topBleed = math.max(0, v10)
		end

		v7(v9)
	end, { v7, props.verticalScrollingFrameRef })

	React.useEffect(function()
		v8()
		local current = if props.verticalScrollingFrameRef then props.verticalScrollingFrameRef.current else nil

		if current == nil then
			return nil
		end

		local absoluteWindowSizeChangedConnection = current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(v8)
		return function()
			absoluteWindowSizeChangedConnection:Disconnect()
		end
	end, { v8, props.verticalScrollingFrameRef })

	local onActivated = props.onActivated
	local v9 = React.useCallback(function()
		local videoPlaybackContext = props.sduiContext.videoPlaybackContext

		if videoPlaybackContext then
			videoPlaybackContext.videoPlaybackCoordinator:reset(
				videoEndReason.TileClicked,
				nil,
				universeId,
				nil
			)
		end

		if onActivated then
			onActivated()
		end
	end, { onActivated, props.sduiContext, universeId })

	local v10 = React.useCallback(function()
		if getInputModeStore(false).getPreferredInputType(false) == Responsive.Input.Pointer then
			setState(true)
		end
	end, {})
	local v11 = React.useCallback(function()
		setState(false)
	end, {})

	local v12 = React.useCallback(function()
		setState2(true)
	end, {})
	local v13 = React.useCallback(function()
		setState2(false)
	end, {})

	local color3 = v5.Color.Surface.Surface_0.Color3
	local v14 = React.useMemo(function()
		return getSduiFullBleedHeroFades(props.bottomFadeEasingExponent, props.cornerScrimEasingExponent)
	end, { props.bottomFadeEasingExponent, props.cornerScrimEasingExponent })
	local backgroundBottomBleed = props.backgroundBottomBleed or 0
	local bottomFadeHeight = props.bottomFadeHeight or 0
	local v15 = React.useMemo(function()
		return {
			fadePosition = v6:map(function(data)
				local v16 = data.heroHeight + data.topBleed + backgroundBottomBleed
				local v17 = math.ceil(math.ceil(data.heroWidth + data.leftBleed + data.rightBleed) / (16 / 9))
				return UDim2.new(0, 0, 1, -math.max(v16 - v17, 0))
			end),
			mediaSize = v6:map(function(data)
				local v16 = math.ceil(data.heroWidth + data.leftBleed + data.rightBleed)
				return UDim2.fromOffset(v16, (math.ceil(v16 / (16 / 9))))
			end),
			backgroundPosition = v6:map(function(p2)
				return UDim2.fromOffset(-p2.leftBleed, -p2.topBleed)
			end),
			backgroundSize = v6:map(function(data)
				return UDim2.new(
					1,
					data.leftBleed + data.rightBleed,
					1,
					data.topBleed + backgroundBottomBleed
				)
			end)
		}
	end, { v6, backgroundBottomBleed })
	local v16

	if not (props.backgroundImage == nil or props.backgroundImage == "") then
		v16 = React.createElement("ImageLabel", {
			Size = v15.mediaSize,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = props.backgroundImage,
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = 1
		})
	end

	local element = React.createElement("Frame", {
		BackgroundColor3 = color3,
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 1,
		Position = v15.backgroundPosition,
		Size = v15.backgroundSize
	}, {
		Image = v16,
		MediaCover = React.createElement(
			"Frame",
			{
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = v15.mediaSize,
				ZIndex = 2
			},
			{
				Media = React.createElement(SduiGameVideoThumbnail, {
					sduiContext = props.sduiContext,
					analyticsContext = props.analyticsContext,
					videoPlayer = props.videoPlayer,
					universeId = universeId,
					placeId = placeId,
					cornerRadius = 0,
					isHovered = state,
					isSelected = state2,
					playbackCandidateRef = ref,
					isUserIntentModeAutoplayCandidate = props.isUserIntentModeAutoplayCandidate ~= false
				})
			}
		),
		CornerScrim = React.createElement(
			"Frame",
			{
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = color3,
				BorderSizePixel = 0,
				ZIndex = 3
			},
			{
				Gradient = React.createElement("UIGradient", {
					Rotation = props.cornerScrimRotation or -70,
					Transparency = v14.cornerScrimTransparency
				})
			}
		),
		BottomFade = React.createElement("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = v15.fadePosition,
			Size = UDim2.new(1, 0, 0, bottomFadeHeight),
			BackgroundColor3 = color3,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ZIndex = 4
		}, {
			Gradient = React.createElement("UIGradient", {
				Rotation = 90,
				Transparency = v14.bottomFadeTransparency
			})
		})
	})

	return React.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = props.layoutOrder,
		ref = ref,
		[React.Change.AbsoluteSize] = v8,
		[React.Event.MouseEnter] = v10,
		[React.Event.MouseLeave] = v11,
		[React.Tag] = getTestId(props.testId or "sdui-full-bleed-hero")
	}, {
		Background = element,
		TapTarget = React.createElement("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
			Selectable = true,
			SelectionImageObject = props.sduiContext.dependencies.cursors.tileCursor,
			ZIndex = 2,
			[React.Event.Activated] = v9,
			[React.Event.SelectionGained] = v12,
			[React.Event.SelectionLost] = v13
		}),
		Content = React.createElement("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 3
		}, { ContentComponent = props.contentComponent })
	})
end

return SduiFullBleedHero
