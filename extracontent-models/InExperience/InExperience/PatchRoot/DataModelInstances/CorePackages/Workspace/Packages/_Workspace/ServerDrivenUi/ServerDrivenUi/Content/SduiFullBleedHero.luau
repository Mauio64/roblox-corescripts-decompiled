local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local parent = ServerDrivenUi.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local RoactUtils = require(parent.RoactUtils)
local getTestId = RoactUtils.getTestId
local Responsive = require(parent.Responsive)
require(parent.SduiCoreSystem)
local VideoUtils = require(parent.VideoUtils)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppSduiFullBleedHeroThemeBackground = SharedFlags.FFlagLuaAppSduiFullBleedHeroThemeBackground
local ThemeBackground

if FFlagLuaAppSduiFullBleedHeroThemeBackground then
	ThemeBackground = require(parent.ThemeBackground)
else
	ThemeBackground = nil
end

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
	local v10

	if FFlagLuaAppSduiFullBleedHeroThemeBackground then
		v10 = ThemeBackground.useThemeBackground() ~= nil
	end

	local useMemo = React.useMemo
	local function fn()
		local bottomFadeEasingExponent = props.bottomFadeEasingExponent
		local cornerScrimEasingExponent = props.cornerScrimEasingExponent
		local v11

		if FFlagLuaAppSduiFullBleedHeroThemeBackground then
			v11 = props.themeFadeEasingExponent
		end

		return getSduiFullBleedHeroFades(bottomFadeEasingExponent, cornerScrimEasingExponent, v11)
	end

	local bottomFadeEasingExponent = props.bottomFadeEasingExponent
	local cornerScrimEasingExponent = props.cornerScrimEasingExponent
	local v11

	if FFlagLuaAppSduiFullBleedHeroThemeBackground then
		v11 = props.themeFadeEasingExponent
	end

	local v12 = useMemo(fn, { bottomFadeEasingExponent, cornerScrimEasingExponent, v11 })

	local backgroundBottomBleed = props.backgroundBottomBleed or 0
	local bottomFadeHeight = props.bottomFadeHeight or 0

	local themeFadeHeight = FFlagLuaAppSduiFullBleedHeroThemeBackground and (v10 and props.themeFadeHeight or 0) or nil

	local useMemo2 = React.useMemo
	local function fn2()
		local v13 = {
			fadePosition = v2:map(function(data)
				local v13 = data.heroHeight + data.topBleed + backgroundBottomBleed
				return UDim2.new(
					0,
					0,
					1,
					-math.max(v13 - getMediaHeight(math.ceil(data.heroWidth + data.leftBleed + data.rightBleed)), 0) -- inferred equivalent call
				)
			end),
			mediaSize = v2:map(function(data)
				local v13 = math.ceil(data.heroWidth + data.leftBleed + data.rightBleed)
				return UDim2.fromOffset(v13, getMediaHeight(v13)) -- inferred equivalent call
			end),
			backgroundPosition = v2:map(function(p)
				return UDim2.fromOffset(-p.leftBleed, -p.topBleed)
			end),
			backgroundSize = v2:map(function(data)
				return UDim2.new(1, data.leftBleed + data.rightBleed, 1, data.topBleed + backgroundBottomBleed)
			end),
			themeFadePosition = 0,
			themeFadeSize = 0
		}
		local themeFadePosition

		if FFlagLuaAppSduiFullBleedHeroThemeBackground and themeFadeHeight ~= nil and themeFadeHeight > 0 then
			themeFadePosition = v2:map(function(p)
				return UDim2.new(0, -p.leftBleed, 1, backgroundBottomBleed)
			end)
		end

		v13.themeFadePosition = themeFadePosition
		local themeFadeSize

		if FFlagLuaAppSduiFullBleedHeroThemeBackground and themeFadeHeight ~= nil and themeFadeHeight > 0 then
			themeFadeSize = v2:map(function(p)
				return UDim2.new(1, p.leftBleed + p.rightBleed, 0, themeFadeHeight)
			end)
		end

		v13.themeFadeSize = themeFadeSize
		return v13
	end

	local v13

	if FFlagLuaAppSduiFullBleedHeroThemeBackground then
		v13 = themeFadeHeight
	end

	local v14 = useMemo2(fn2, { v2, backgroundBottomBleed, v13 })
	local image

	if not (props.backgroundImage == nil or props.backgroundImage == "") then
		image = React.createElement("ImageLabel", {
			Size = v14.mediaSize,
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
		Position = v14.backgroundPosition,
		Size = v14.backgroundSize
	}, {
		Image = image,
		MediaCover = React.createElement(
			"Frame",
			{ BackgroundTransparency = 1, BorderSizePixel = 0, Size = v14.mediaSize, ZIndex = 2 },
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
					Transparency = v12.cornerScrimTransparency
				})
			}
		),
		BottomFade = React.createElement("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = v14.fadePosition,
			Size = UDim2.new(1, 0, 0, bottomFadeHeight),
			BackgroundColor3 = color3,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ZIndex = 4
		}, {
			Gradient = React.createElement("UIGradient", {
				Rotation = 90,
				Transparency = v12.bottomFadeTransparency
			})
		})
	})

	local createElement = React.createElement
	local v15 = {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = props.layoutOrder,
		ref = ref,
		[React.Change.AbsoluteSize] = v4,
		[React.Event.MouseEnter] = v6,
		[React.Event.MouseLeave] = v7,
		[React.Tag] = getTestId(props.testId or "sdui-full-bleed-hero")
	}
	local themeFade

	if
		FFlagLuaAppSduiFullBleedHeroThemeBackground
		and themeFadeHeight ~= nil
		and themeFadeHeight > 0
		and v12.themeFadeTransparency
	then
		themeFade = React.createElement("Frame", {
			Position = v14.themeFadePosition,
			Size = v14.themeFadeSize,
			BackgroundColor3 = color3,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ZIndex = 1
		}, {
			Gradient = React.createElement("UIGradient", {
				Rotation = 90,
				Transparency = v12.themeFadeTransparency
			})
		})
	end

	return createElement("Frame", v15, {
		Background = element,
		ThemeFade = themeFade,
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
