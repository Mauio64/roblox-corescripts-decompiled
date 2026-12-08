local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Foundation")
local getTestId = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/RoactUtils").getTestId
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Responsive")
require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local VideoUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/VideoUtils")

local fFlagLuaAppSduiFullBleedHeroThemeBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppSduiFullBleedHeroThemeBackground

local v5 = if fFlagLuaAppSduiFullBleedHeroThemeBackground then require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ThemeBackground") else nil

local SduiGameVideoThumbnail = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/SduiGameVideoThumbnail")
local getSduiFullBleedHeroFades = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/getSduiFullBleedHeroFades")

local getInputModeStore = Responsive.GetInputModeStore
local useTokens = Foundation.Hooks.useTokens
local videoEndReason = VideoUtils.AnalyticsEnums.VideoEndReason

local function getMediaHeight(p2)
	return (math.ceil(p2 / (16 / 9)))
end

local function SduiFullBleedHero(props)
	local v6 = useTokens()
	local universeId = props.universeId or ""
	local placeId = props.placeId or ""

	local ref = React.useRef(nil)

	local v7, v8 = React.useBinding({
		heroWidth = 0,
		heroHeight = 0,
		leftBleed = 0,
		rightBleed = 0,
		topBleed = 0
	})
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)

	local v9 = React.useCallback(function()
		local current = ref.current

		if current == nil then
			return
		end

		local current2 = if props.verticalScrollingFrameRef then props.verticalScrollingFrameRef.current else nil

		local v10 = {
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
			local v11 = absolutePosition.Y - absolutePosition2.Y + current2.CanvasPosition.Y
			v10.leftBleed = math.max(0, absolutePosition.X - absolutePosition2.X)
			v10.rightBleed = math.max(
				0,
				absolutePosition2.X + x - (absolutePosition.X + current.AbsoluteSize.X)
			)
			v10.topBleed = math.max(0, v11)
		end

		v8(v10)
	end, { v8, props.verticalScrollingFrameRef })

	React.useEffect(function()
		v9()
		local current = if props.verticalScrollingFrameRef then props.verticalScrollingFrameRef.current else nil

		if current == nil then
			return nil
		end

		local absoluteWindowSizeChangedConnection = current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(v9)
		return function()
			absoluteWindowSizeChangedConnection:Disconnect()
		end
	end, { v9, props.verticalScrollingFrameRef })

	local onActivated = props.onActivated
	local v10 = React.useCallback(function()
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

	local v11 = React.useCallback(function()
		if getInputModeStore(false).getPreferredInputType(false) == Responsive.Input.Pointer then
			setState(true)
		end
	end, {})
	local v12 = React.useCallback(function()
		setState(false)
	end, {})

	local v13 = React.useCallback(function()
		setState2(true)
	end, {})
	local v14 = React.useCallback(function()
		setState2(false)
	end, {})

	local color3 = v6.Color.Surface.Surface_0.Color3
	local v15

	if fFlagLuaAppSduiFullBleedHeroThemeBackground then
		v15 = v5.useThemeBackground() ~= nil
	end

	local useMemo = React.useMemo
	local function fn()
		local bottomFadeEasingExponent = props.bottomFadeEasingExponent
		local cornerScrimEasingExponent = props.cornerScrimEasingExponent
		local v17 = if fFlagLuaAppSduiFullBleedHeroThemeBackground then props.themeFadeEasingExponent else nil
		return getSduiFullBleedHeroFades(bottomFadeEasingExponent, cornerScrimEasingExponent, v17)
	end

	local bottomFadeEasingExponent = props.bottomFadeEasingExponent
	local cornerScrimEasingExponent = props.cornerScrimEasingExponent
	local v17 = if fFlagLuaAppSduiFullBleedHeroThemeBackground then props.themeFadeEasingExponent else nil
	local v18 = useMemo(fn, { bottomFadeEasingExponent, cornerScrimEasingExponent, v17 })

	local backgroundBottomBleed = props.backgroundBottomBleed or 0
	local bottomFadeHeight = props.bottomFadeHeight or 0

	local themeFadeHeight = fFlagLuaAppSduiFullBleedHeroThemeBackground
		and (v15 and props.themeFadeHeight or 0)
		or nil

	local function fn2()
		local v19 = {
			fadePosition = v7:map(function(data)
				local v20 = data.heroHeight + data.topBleed + backgroundBottomBleed
				local v21 = math.ceil(math.ceil(data.heroWidth + data.leftBleed + data.rightBleed) / (16 / 9))
				return UDim2.new(0, 0, 1, -math.max(v20 - v21, 0))
			end),
			mediaSize = v7:map(function(data)
				local v20 = math.ceil(data.heroWidth + data.leftBleed + data.rightBleed)
				return UDim2.fromOffset(v20, (math.ceil(v20 / (16 / 9))))
			end),
			backgroundPosition = v7:map(function(p2)
				return UDim2.fromOffset(-p2.leftBleed, -p2.topBleed)
			end),
			backgroundSize = v7:map(function(data)
				return UDim2.new(
					1,
					data.leftBleed + data.rightBleed,
					1,
					data.topBleed + backgroundBottomBleed
				)
			end),
			themeFadePosition = 0,
			themeFadeSize = 0
		}
		local v20

		if
			fFlagLuaAppSduiFullBleedHeroThemeBackground
			and themeFadeHeight ~= nil
			and themeFadeHeight > 0
		then
			v20 = v7:map(function(p2)
				return UDim2.new(0, -p2.leftBleed, 1, backgroundBottomBleed)
			end)
		end

		v19.themeFadePosition = v20
		local v21

		if
			fFlagLuaAppSduiFullBleedHeroThemeBackground
			and themeFadeHeight ~= nil
			and themeFadeHeight > 0
		then
			v21 = v7:map(function(p2)
				return UDim2.new(1, p2.leftBleed + p2.rightBleed, 0, themeFadeHeight)
			end)
		end

		v19.themeFadeSize = v21
		return v19
	end

	local v21 = React.useMemo(fn2, {
		v7,
		backgroundBottomBleed,
		if fFlagLuaAppSduiFullBleedHeroThemeBackground then themeFadeHeight else nil
	})
	local v22

	if not (props.backgroundImage == nil or props.backgroundImage == "") then
		v22 = React.createElement("ImageLabel", {
			Size = v21.mediaSize,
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
		Position = v21.backgroundPosition,
		Size = v21.backgroundSize
	}, {
		Image = v22,
		MediaCover = React.createElement(
			"Frame",
			{
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = v21.mediaSize,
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
					Transparency = v18.cornerScrimTransparency
				})
			}
		),
		BottomFade = React.createElement("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = v21.fadePosition,
			Size = UDim2.new(1, 0, 0, bottomFadeHeight),
			BackgroundColor3 = color3,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ZIndex = 4
		}, {
			Gradient = React.createElement("UIGradient", {
				Rotation = 90,
				Transparency = v18.bottomFadeTransparency
			})
		})
	})

	local createElement = React.createElement
	local v24 = {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = props.layoutOrder,
		ref = ref,
		[React.Change.AbsoluteSize] = v9,
		[React.Event.MouseEnter] = v11,
		[React.Event.MouseLeave] = v12,
		[React.Tag] = getTestId(props.testId or "sdui-full-bleed-hero")
	}

	local v25 = if fFlagLuaAppSduiFullBleedHeroThemeBackground and themeFadeHeight ~= nil and themeFadeHeight > 0 and v18.themeFadeTransparency then React.createElement("Frame", {
		Position = v21.themeFadePosition,
		Size = v21.themeFadeSize,
		BackgroundColor3 = color3,
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		ZIndex = 1
	}, {
		Gradient = React.createElement("UIGradient", {
			Rotation = 90,
			Transparency = v18.themeFadeTransparency
		})
	}) else nil
	return createElement("Frame", v24, {
		Background = element,
		ThemeFade = v25,
		TapTarget = React.createElement("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
			Selectable = true,
			SelectionImageObject = props.sduiContext.dependencies.cursors.tileCursor,
			ZIndex = 2,
			[React.Event.Activated] = v10,
			[React.Event.SelectionGained] = v13,
			[React.Event.SelectionLost] = v14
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
