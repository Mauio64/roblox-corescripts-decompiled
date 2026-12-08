local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local VideoPlayer = require(parent.VideoPlayer)
local React = require(parent.React)

local AdSession = require(InterstitialAdPlayer.AdSession)
require(InterstitialAdPlayer.Environment)
require(InterstitialAdPlayer.Player.InterstitialAdPlayerView)
require(InterstitialAdPlayer.PlusUpsell)
require(InterstitialAdPlayer.types)
local useIconFontLoaded = require(InterstitialAdPlayer.Components.useIconFontLoaded)

local FFlagLuaAppInterstitialAdEndCard = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdPlayerR1 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlusUpsell = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local FFlagLuaAppStudioPrerollAdSimulation = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)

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

local function useGameName(gameName, placeId: number)
	local state, setState = React.useState(nil)
	React.useEffect(function()
		local v = gameName

		if v == nil then
			return nil
		end

		local flag = true
		task.spawn(function()
			local v2 = v(placeId)

			if flag then
				setState(v2)
			end
		end)
		return function()
			flag = false
		end
	end, { gameName, placeId })
	return state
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
	local endCardTime, v3

	if FFlagLuaAppInterstitialAdEndCard then
		endCardTime, v3 = React.useBinding(0)
	else
		v3 = nil
	end

	local state2, setState2 = React.useState(16 / 9)
	local state3, setState3 = React.useState(nil)
	local ref5

	if FFlagLuaAppInterstitialAdPlusUpsell then
		ref5 = React.useRef(nil)
	else
		ref5 = nil
	end

	local ref6

	if FFlagLuaAppInterstitialAdPlusUpsell then
		ref6 = React.useRef(false)
	else
		ref6 = nil
	end

	local v4 = React.useCallback(function(items)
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
			elseif FFlagLuaAppInterstitialAdPlusUpsell and item.kind == "ClosePlusUpsell" then
				local v4 = ref5
				local current2 = v4.current
				v4.current = nil

				if current2 then
					current2()
				end
			end
		end

		v(current:progress())
		v2(current:enterFadeProgress())

		if FFlagLuaAppInterstitialAdEndCard then
			v3(current:endCardTime())
		end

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
		local v5 = {
			environment.heartbeat:Connect(function(dt: number)
				local current2 = ref2.current
				local v5

				if current2 then
					v5 = current2()
				end

				v4(current:advance({
					dt = dt,
					position = not v5 and 0 or v5.playbackPositionMs / 1000,
					length = not (v5 and v5.videoLengthMs) and 0 or v5.videoLengthMs / 1000,
					audioLevel = not v5 and 0 or v5.audioLevel,
					nowMs = environment.nowMs(),
					screenSize = ref4.current,
					adSize = ref3.current
				}))
			end),
			environment.inputBegan:Connect(function(p2, flag: boolean)
				if p2.KeyCode == Enum.KeyCode.Escape then
					if not flag or current.overlay ~= "ReportAd" then
						v4(current:back("Device"))
					end
				elseif p2.KeyCode == Enum.KeyCode.ButtonB then
					if not environment.isTypingText() then
						v4(current:back("Device"))
					end
				elseif p2.KeyCode == Enum.KeyCode.Space and not flag then
					v4(current:togglePause())
				end
			end),
			environment.leaveRequested:Connect(function()
				v4(current:back("Device"))
			end)
		}

		local v6 = host.subscribeVisibility(function(flag: boolean)
			v4(current:setVisible(flag, environment.nowMs()))
		end)
		return function()
			v6()

			for _, connection in v5 do
				connection:Disconnect()
			end
		end
	end, {
		v4,
		current,
		environment.heartbeat,
		environment.nowMs,
		environment.inputBegan,
		environment.isTypingText,
		environment.leaveRequested,
		host.subscribeVisibility
	})

	if FFlagLuaAppInterstitialAdPlusUpsell then
		React.useEffect(function()
			local offersPlusUpsell = environment.offersPlusUpsell

			if offersPlusUpsell == nil or config.shouldShowSubscriptionUpsell ~= true then
				return nil
			end

			local flag = true
			task.spawn(function()
				local v5 = offersPlusUpsell(host.userId)

				if flag then
					v4(current:setOffersPlusUpsell(v5))
				end
			end)
			return function()
				flag = false
			end
		end, {
			v4,
			current,
			environment.offersPlusUpsell,
			host.userId,
			config.shouldShowSubscriptionUpsell
		})

		React.useEffect(function()
			return function()
				local v5 = ref5
				local current2 = v5.current
				v5.current = nil

				if current2 then
					current2()
				end
			end
		end, {})
	end

	local controlsVisible = useIconFontLoaded(environment.preloadFonts)
	local gameName

	if FFlagLuaAppInterstitialAdEndCard and not FFlagLuaAppInterstitialAdPlayerR1 then
		gameName = useGameName(environment.gameName, host.experience.placeId)
	end

	local v5 = state.overlay == "ReportAd"
	local illegalContentReportingUrl = React.useMemo(function()
		return environment.illegalContentReportingUrl(config.creativeAssetId, host.userId)
	end, { environment.illegalContentReportingUrl, config.creativeAssetId, host.userId, v5 })

	local v6 = {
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
		reportAnalytics = 0,
		illegalContentReportingUrl = 0,
		video = 0,
		onScreenSize = 0,
		onVideoSize = 0,
		onTogglePause = 0,
		onToggleMute = 0,
		onToggleMenu = 0,
		onOpenOverlay = 0,
		onClickOut = 0,
		onCloseOverlay = 0,
		onSkip = 0,
		onBack = 0,
		onOpenPlusUpsell = 0,
		onPlusUpsellChipShown = 0,
		onEndCardPlay = 0,
		gameName = 0,
		universeId = 0,
		endCardTime = 0,
		onOpenExternally = 0
	}
	local reportAnalytics

	if FFlagLuaAppStudioPrerollAdSimulation then
		reportAnalytics = environment.reportAdAnalytics
	end

	v6.reportAnalytics = reportAnalytics
	v6.illegalContentReportingUrl = illegalContentReportingUrl
	v6.video = {
		Component = environment.VideoDisplay,
		content = config.video,
		shouldPlay = state.isActive and not state.isHeld,
		muted = state.muted,
		playbackStateRef = ref2,
		onLoadingStateChanged = function(p2)
			if p2 == VideoPlayer.VideoLoadingState.Loaded then
				v4(current:videoLoaded())
			elseif p2 == VideoPlayer.VideoLoadingState.Failed then
				v4(current:videoFailed())
			end
		end,
		onVideoEnded = function()
			v4(current:videoEnded())
		end,
		onAspectRatioChanged = function(p2: number)
			setState2(p2)

			if current:isActive() then
				host.requestScreenOrientation(p2 > 1 and "Landscape" or "Portrait")
			end
		end
	}

	function v6.onScreenSize(p2)
		ref4.current = p2.AbsoluteSize
	end
	function v6.onVideoSize(p2)
		ref3.current = p2.AbsoluteSize
		setState3(p2.AbsoluteSize)
	end
	function v6.onTogglePause()
		v4(current:togglePause())
	end
	function v6.onToggleMute()
		v4(current:toggleMute())
	end
	function v6.onToggleMenu()
		local v7

		if current.overlay == "Menu" then
			v7 = current:closeOverlay()
		else
			v7 = current:openOverlay("Menu")
		end

		v4(v7)
	end
	function v6.onOpenOverlay(p2)
		v4(current:openOverlay(p2))
	end
	function v6.onClickOut()
		if not current:canOpenOverlay("Browser") then
			return
		end

		if environment.openBrowser(config.clickThroughUrl, function()
			if current.overlay == "Browser" then
				v4(current:closeOverlay())
			end
		end) then
			v4(current:openOverlay("Browser"))
		end
	end
	function v6.onCloseOverlay()
		v4(current:closeOverlay())
	end
	function v6.onSkip()
		v4(current:skip())
	end
	function v6.onBack()
		v4(current:back("Button"))
	end
	v6.onOpenPlusUpsell = FFlagLuaAppInterstitialAdPlusUpsell and function(p2)
		local openPlusUpsell = environment.openPlusUpsell
		local v7 = ref5

		if environment.countPlusUpsell then
			environment.countPlusUpsell(p2 == "chip" and "chip_tapped" or "menu_tapped")
		end

		if openPlusUpsell == nil or not current:canOpenOverlay("PlusUpsell") then
			return
		end

		v4(current:openOverlay("PlusUpsell"))
		local current2 = openPlusUpsell(host.experience.universeId, p2, {
			onClosed = function(flag: boolean)
				v7.current = nil

				if flag then
					v4(current:setOffersPlusUpsell(false))
				end

				if current.overlay == "PlusUpsell" then
					v4(current:closeOverlay())
				end
			end,
			onSubscribed = function()
				v7.current = nil

				if current:isActive() then
					v4(current:subscribedToPlus())
				end
			end
		})

		if current2 then
			v7.current = current2
		else
			v4(current:closeOverlay())
		end
	end or nil

	v6.onPlusUpsellChipShown = FFlagLuaAppInterstitialAdPlusUpsell and function()
		local v7 = ref6

		if not v7.current and environment.countPlusUpsell then
			v7.current = true
			environment.countPlusUpsell("chip_shown")
		end
	end or nil

	v6.onEndCardPlay = FFlagLuaAppInterstitialAdEndCard and function()
		v4(current:playFromEndCard())
	end or nil

	if not FFlagLuaAppInterstitialAdEndCard then
		gameName = nil
	end

	v6.gameName = gameName
	local universeId

	if FFlagLuaAppInterstitialAdEndCard then
		universeId = host.experience.universeId
	end

	v6.universeId = universeId

	if not FFlagLuaAppInterstitialAdEndCard then
		endCardTime = nil
	end

	v6.endCardTime = endCardTime
	v6.onOpenExternally = environment.openExternally
	return v6
end

return useInterstitialAdPlayerViewModel
