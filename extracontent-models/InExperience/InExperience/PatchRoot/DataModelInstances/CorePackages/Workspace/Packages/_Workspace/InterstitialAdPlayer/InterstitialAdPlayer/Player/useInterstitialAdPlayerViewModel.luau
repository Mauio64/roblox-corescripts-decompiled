local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local VideoPlayer = require(parent.VideoPlayer)
local React = require(parent.React)

local AdSession = require(InterstitialAdPlayer.AdSession)
require(InterstitialAdPlayer.Environment)
require(InterstitialAdPlayer.Player.InterstitialAdPlayerView)
require(InterstitialAdPlayer.types)
local useIconFontLoaded = require(InterstitialAdPlayer.Components.useIconFontLoaded)

local function fieldsOf(p)
	return p
end

local function sameView(items, items2): boolean
	for k, item in items do
		if items2[k] ~= item then
			return false
		end
	end

	for k, item in items2 do
		if items[k] ~= item then
			return false
		end
	end

	return true
end

local function useInterstitialAdPlayerViewModel(p)
	local host = p.host
	local environment = p.environment
	local config = host.config

	local ref = React.useRef(nil)

	if ref.current == nil then
		ref.current = AdSession.new(config)
	end

	local current = ref.current
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(Vector2.zero)
	local ref4 = React.useRef(Vector2.zero)

	local state, setState = React.useState(function()
		return current:view()
	end)

	local progress, v = React.useBinding(0)
	local enterFade, v2 = React.useBinding(0)
	local state2, setState2 = React.useState(16 / 9)
	local state3, setState3 = React.useState(nil)

	local v3 = React.useCallback(function(items)
		for _, item in items do
			if item.kind == "Measure" then
				local success, result = pcall(function()
					environment.sink(item.event, config, host.experience)
				end)

				if not success then
					warn(`InterstitialAdPlayer: couldn't send {item.event.name}: {result}`)
				end
			elseif item.kind == "Result" then
				host.reportResult(item.result, item.watchedSeconds)
			elseif item.kind == "ReadyToEnter" then
				host.reportReadyToEnter()
			elseif item.kind == "CloseBrowser" then
				environment.closeBrowser()
			end
		end

		v(current:progress())
		v2(current:enterFadeProgress())
		local view = current:view()
		setState(function(p2)
			return if sameView(p2, view) then p2 else view
		end)
	end, {
		current,
		config,
		host.experience,
		environment.sink,
		environment.closeBrowser,
		host.reportResult,
		host.reportReadyToEnter
	})

	React.useEffect(function()
		local v4 = {
			environment.heartbeat:Connect(function(dt: number)
				local current2 = ref2.current
				local v4

				if current2 then
					v4 = current2()
				end

				v3(current:advance({
					dt = dt,
					position = not v4 and 0 or v4.playbackPositionMs / 1000,
					length = not (v4 and v4.videoLengthMs) and 0 or v4.videoLengthMs / 1000,
					audioLevel = not v4 and 0 or v4.audioLevel,
					nowMs = environment.nowMs(),
					screenSize = ref4.current,
					adSize = ref3.current
				}))
			end),
			environment.inputBegan:Connect(function(p2, flag: boolean)
				if p2.KeyCode == Enum.KeyCode.Escape then
					if not flag or current.overlay ~= "ReportAd" then
						v3(current:back("Device"))
					end
				elseif p2.KeyCode == Enum.KeyCode.ButtonB then
					if not environment.isTypingText() then
						v3(current:back("Device"))
					end
				elseif p2.KeyCode == Enum.KeyCode.Space and not flag then
					v3(current:togglePause())
				end
			end),
			environment.leaveRequested:Connect(function()
				v3(current:back("Device"))
			end)
		}

		local v5 = host.subscribeVisibility(function(flag: boolean)
			v3(current:setVisible(flag, environment.nowMs()))
		end)
		return function()
			v5()

			for _, connection in v4 do
				connection:Disconnect()
			end
		end
	end, {
		v3,
		current,
		environment.heartbeat,
		environment.nowMs,
		environment.inputBegan,
		environment.isTypingText,
		environment.leaveRequested,
		host.subscribeVisibility
	})

	local controlsVisible = useIconFontLoaded(environment.preloadFonts)

	local v4 = state.overlay == "ReportAd"
	local illegalContentReportingUrl = React.useMemo(function()
		return environment.illegalContentReportingUrl(config.creativeAssetId, host.userId)
	end, { environment.illegalContentReportingUrl, config.creativeAssetId, host.userId, v4 })

	return {
		view = state,
		progress = progress,
		enterFade = enterFade,
		videoAspect = state2,
		videoSize = state3,
		controlsVisible = controlsVisible,
		advertiserLogo = config.advertiserLogo,
		ctaButtonType = config.ctaButtonType,
		advertiserName = config.advertiserName or "",
		payerName = config.payerName or "",
		learnMoreUrl = environment.learnMoreUrl,
		reportAbuse = function(p2: string, p3: string)
			return environment.reportAd(config, host.userId, p2, p3)
		end,
		illegalContentReportingUrl = illegalContentReportingUrl,
		video = {
			Component = environment.VideoDisplay,
			content = config.video,
			shouldPlay = state.isActive and not state.isHeld,
			muted = state.muted,
			playbackStateRef = ref2,
			onLoadingStateChanged = function(p2)
				if p2 == VideoPlayer.VideoLoadingState.Loaded then
					v3(current:videoLoaded())
				elseif p2 == VideoPlayer.VideoLoadingState.Failed then
					v3(current:videoFailed())
				end
			end,
			onVideoEnded = function()
				v3(current:videoEnded())
			end,
			onAspectRatioChanged = function(p2: number)
				setState2(p2)

				if current:isActive() then
					host.requestScreenOrientation(p2 > 1 and "Landscape" or "Portrait")
				end
			end
		},
		onScreenSize = function(p2)
			ref4.current = p2.AbsoluteSize
		end,
		onVideoSize = function(p2)
			ref3.current = p2.AbsoluteSize
			setState3(p2.AbsoluteSize)
		end,
		onTogglePause = function()
			v3(current:togglePause())
		end,
		onToggleMute = function()
			v3(current:toggleMute())
		end,
		onToggleMenu = function()
			local v5

			if current.overlay == "Menu" then
				v5 = current:closeOverlay()
			else
				v5 = current:openOverlay("Menu")
			end

			v3(v5)
		end,
		onOpenOverlay = function(p2)
			v3(current:openOverlay(p2))
		end,
		onClickOut = function()
			if not current:canOpenOverlay("Browser") then
				return
			end

			if environment.openBrowser(config.clickThroughUrl, function()
				if current.overlay == "Browser" then
					v3(current:closeOverlay())
				end
			end) then
				v3(current:openOverlay("Browser"))
			end
		end,
		onCloseOverlay = function()
			v3(current:closeOverlay())
		end,
		onSkip = function()
			v3(current:skip())
		end,
		onBack = function()
			v3(current:back("Button"))
		end,
		onOpenExternally = environment.openExternally
	}
end

return useInterstitialAdPlayerViewModel
