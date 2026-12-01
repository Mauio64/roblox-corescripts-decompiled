local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local parent = ServerDrivenUi.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local RoactUtils = require(parent.RoactUtils)
local getTestId = RoactUtils.getTestId
local Responsive = require(parent.Responsive)
require(parent.SduiCoreSystem)
local VideoUtils = require(parent.VideoUtils)

local SduiGameVideoThumbnail = require(ServerDrivenUi.Content.SduiGameVideoThumbnail)
local getSduiFullBleedHeroFades = require(ServerDrivenUi.Content.getSduiFullBleedHeroFades)

local GetInputModeStore = Responsive.GetInputModeStore
local useTokens = Foundation.Hooks.useTokens
local VideoEndReason = VideoUtils.AnalyticsEnums.VideoEndReason

local function getMediaHeight(p: number) -- 2 equivalent calls inferred from this helper
	return (math.ceil(p / (16 / 9)))
end

local function SduiFullBleedHero(props)
	local v = useTokens()
	local universeId = props.universeId or ""
	local placeId = props.placeId or ""

	local ref = React.useRef(nil)

	local v2, v3 = React.useBinding({
		heroWidth = 0,
		heroHeight = 0,
		leftBleed = 0,
		rightBleed = 0,
		topBleed = 0
	})
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)

	local v4 = React.useCallback(function()
		local current = ref.current

		if current == nil then
			return
		end

		local current2

		if props.verticalScrollingFrameRef then
			current2 = props.verticalScrollingFrameRef.current
		end

		local v4 = {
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
			local v5 = absolutePosition.Y - absolutePosition2.Y + current2.CanvasPosition.Y
			v4.leftBleed = math.max(0, absolutePosition.X - absolutePosition2.X)
			v4.rightBleed = math.max(0, absolutePosition2.X + x - (absolutePosition.X + current.AbsoluteSize.X))
			v4.topBleed = math.max(0, v5)
		end

		v3(v4)
	end, { v3, props.verticalScrollingFrameRef })

	React.useEffect(function()
		v4()
		local current

		if props.verticalScrollingFrameRef then
			current = props.verticalScrollingFrameRef.current
		end

		if current == nil then
			return nil
		end

		local absoluteWindowSizeChangedConnection = current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(v4)
		return function()
			absoluteWindowSizeChangedConnection:Disconnect()
		end
	end, { v4, props.verticalScrollingFrameRef })

	local onActivated = props.onActivated
	local v5 = React.useCallback(function()
		local videoPlaybackContext = props.sduiContext.videoPlaybackContext

		if videoPlaybackContext then
			videoPlaybackContext.videoPlaybackCoordinator:reset(VideoEndReason.TileClicked, nil, universeId, nil)
		end

		if onActivated then
			onActivated()
		end
	end, { onActivated, props.sduiContext, universeId })

	local v6 = React.useCallback(function()
		if GetInputModeStore(false).getPreferredInputType(false) == Responsive.Input.Pointer then
			setState(true)
		end
	end, {})
	local v7 = React.useCallback(function()
		setState(false)
	end, {})

	local v8 = React.useCallback(function()
		setState2(true)
	end, {})
	local v9 = React.useCallback(function()
		setState2(false)
	end, {})

	local color3 = v.Color.Surface.Surface_0.Color3
	local v10 = React.useMemo(function()
		return getSduiFullBleedHeroFades(props.bottomFadeEasingExponent, props.cornerScrimEasingExponent)
	end, { props.bottomFadeEasingExponent, props.cornerScrimEasingExponent })
	local backgroundBottomBleed = props.backgroundBottomBleed or 0
	local bottomFadeHeight = props.bottomFadeHeight or 0
	local v11 = React.useMemo(function()
		return {
			fadePosition = v2:map(function(data)
				local v11 = data.heroHeight + data.topBleed + backgroundBottomBleed
				return UDim2.new(
					0,
					0,
					1,
					-math.max(v11 - getMediaHeight(math.ceil(data.heroWidth + data.leftBleed + data.rightBleed)), 0) -- inferred equivalent call
				)
			end),
			mediaSize = v2:map(function(data)
				local v11 = math.ceil(data.heroWidth + data.leftBleed + data.rightBleed)
				return UDim2.fromOffset(v11, getMediaHeight(v11)) -- inferred equivalent call
			end),
			backgroundPosition = v2:map(function(p)
				return UDim2.fromOffset(-p.leftBleed, -p.topBleed)
			end),
			backgroundSize = v2:map(function(data)
				return UDim2.new(1, data.leftBleed + data.rightBleed, 1, data.topBleed + backgroundBottomBleed)
			end)
		}
	end, { v2, backgroundBottomBleed })
	local image

	if not (props.backgroundImage == nil or props.backgroundImage == "") then
		image = React.createElement("ImageLabel", {
			Size = v11.mediaSize,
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
		Position = v11.backgroundPosition,
		Size = v11.backgroundSize
	}, {
		Image = image,
		MediaCover = React.createElement(
			"Frame",
			{ BackgroundTransparency = 1, BorderSizePixel = 0, Size = v11.mediaSize, ZIndex = 2 },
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
					Transparency = v10.cornerScrimTransparency
				})
			}
		),
		BottomFade = React.createElement("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = v11.fadePosition,
			Size = UDim2.new(1, 0, 0, bottomFadeHeight),
			BackgroundColor3 = color3,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ZIndex = 4
		}, {
			Gradient = React.createElement("UIGradient", {
				Rotation = 90,
				Transparency = v10.bottomFadeTransparency
			})
		})
	})

	return React.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = props.layoutOrder,
		ref = ref,
		[React.Change.AbsoluteSize] = v4,
		[React.Event.MouseEnter] = v6,
		[React.Event.MouseLeave] = v7,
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
			[React.Event.Activated] = v5,
			[React.Event.SelectionGained] = v8,
			[React.Event.SelectionLost] = v9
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
