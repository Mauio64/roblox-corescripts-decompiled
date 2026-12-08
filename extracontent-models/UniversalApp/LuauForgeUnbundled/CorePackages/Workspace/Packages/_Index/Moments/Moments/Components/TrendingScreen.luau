local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local AppNavBar = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/AppNavBar")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RobloxAppEnums").AppPage
local RobloxAppEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RobloxAppEvents")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RoactNavigation")
local useNavigationFocus = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Navigation").useNavigationFocus

local view = Foundation.View
local FFlagMomentsSearchInterface = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsSearchInterface")
local useMomentsSearchSession = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/useMomentsSearchSession")

local fn = not FFlagMomentsSearchInterface and function()
	return {
		isOpen = false,
		onSearch = nil,
		onClose = function() end,
		provider = nil
	}
end or useMomentsSearchSession

local TopBar = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/TopBar")
local MomentsFeedSurface = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentsFeedSurface")
local module10 = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed")

local creationFlowScreen = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCreation").CreationFlowScreen
local FTUXEducationScreen = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FTUXEducationScreen")
local useMomentsHost = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/MomentsHostContext").useMomentsHost
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Constants")
local useScreenBottomInset = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useScreenBottomInset")
local useFeedPlaybackActive = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useFeedPlaybackActive")
local useMomentsTabIsVisible = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useMomentsTabIsVisible")
local GetMomentsPreferencesStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsPreferencesStore")
local NavigationDestinationType = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Enums/NavigationDestinationType")
local FFlagMomentsNavigationEvent = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsNavigationEvent")
local FFlagMomentsEngagementToasts = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsEngagementToasts")

local v5 = if FFlagMomentsEngagementToasts then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Engagement/useEngagementToastSurface") else nil

local FFlagMomentsFixRecommendationImpressionLifecycle = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsFixRecommendationImpressionLifecycle")
local FFlagMomentsFlushDwellBeforeNavigation = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsFlushDwellBeforeNavigation")

local FFlagMomentsPersonalizedRecommendationsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsPersonalizedRecommendationsEntryPoint")
local useCreationEntry = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useCreationEntry")
local useUploadHost = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useUploadHost")
local logCreateIntent = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/logCreateIntent")
local GetUploadStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetUploadStore")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")
local MomentOverlayInsetContext = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/MomentOverlayInsetContext")
local FFlagMomentsFeedAboveNavBar = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsFeedAboveNavBar")
local FFlagMomentsHideNavBarOnScroll = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsHideNavBarOnScroll")
local FIntMomentsNavBarHideAfterSwipes = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FIntMomentsNavBarHideAfterSwipes")
local FFlagMomentsFixFeedForDeviceSafeInsets = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsFixFeedForDeviceSafeInsets")
local shouldUseDeviceSafeInsets = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Display").shouldUseDeviceSafeInsets
local v6 = FFlagMomentsFixFeedForDeviceSafeInsets and shouldUseDeviceSafeInsets
local GetImmersiveChromeStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetImmersiveChromeStore")
local MomentsLocalStorage = require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsCommon/MomentsLocalStorage")
local MomentsLocalStorageKeys = require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsCommon/MomentsLocalStorageKeys")
local useMomentsSession = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/MomentsSessionContext").useMomentsSession
local createMomentsFeedSource = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/createMomentsFeedSource")
local MomentsFeedType = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Enums/MomentsFeedType")
local FFlagMomentsFollowingFeed = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsFollowingFeed")
local FFlagMomentsRecommendationFeedType = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsRecommendationFeedType")
local v7 = if FFlagMomentsFollowingFeed then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useFeedSelection") else nil
local v8 = if FFlagMomentsFollowingFeed then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedSwitchFade") else nil

local createSignalTracker = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/SignalTracker").createSignalTracker

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
local fFlagMomentsCreateAvatarPosts = SharedFlags.FFlagMomentsCreateAvatarPosts
local fFlagEnableArgus = SharedFlags.FFlagEnableArgus
local fFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local fFlagMomentsPostFeedback = SharedFlags.FFlagMomentsPostFeedback
local FFlagMomentsPostFeedbackIxpEnabled = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsPostFeedbackIxpEnabled")
local isStudio = require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsCommon/isStudio")
local reportModalCovering = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon").Media.reportModalCovering
local accountSettingsCovering = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/accountSettingsCovering")
local GetFFlagArgusStudioMockFeed = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/GetFFlagArgusStudioMockFeed")
local createMockFeedSource = module10.createMockFeedSource

local v9 = if fFlagEnableArgus then createSignalTracker() else nil
local module45 = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentUnavailableDialog")

local createRecommendationTelemetry = module10.createRecommendationTelemetry

local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local analytics = MomentsCommon.Analytics
local eventNames = analytics.EventNames
local sessionManager = analytics.SessionManager
local funnelEventNames = analytics.FunnelEventNames
local fireAnalyticsEvent = analytics.fireAnalyticsEvent
local fireFunnelAnalyticsEvent = analytics.fireFunnelAnalyticsEvent
local useMomentsGating = MomentsCommon.Hooks.useMomentsGating

local uploadLogger = nil
local function getUploadLogger()
	if uploadLogger == nil then
		uploadLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Loggers").Logger:new("Moments.Upload")
	end

	return uploadLogger
end

local function useTabFeedToastSurface(p2, p3)
	local v10 = useNavigationFocus()
	local v11 = useMomentsTabIsVisible()
	p2 = v10 and v11 or p2

	if v5 ~= nil then
		v5(p2, p3)
	end
end

local function TrendingScreen(p2)
	local state, setState = React.useState(function(): boolean
		return not MomentsLocalStorage.getField(MomentsLocalStorageKeys.CreateTooltipSeen)
	end)

	local state2, setState2 = React.useState(false)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local v10 = useScreenBottomInset()

	local v11 = fn()

	local v12 = useFeedPlaybackActive()
	local v13, v14

	if FFlagMomentsNavigationEvent then
		v13 = useMomentsTabIsVisible()

		v14 = SignalsReact.useSignalState(GetMomentsPreferencesStore(false).getIsTeleporting)
	else
		v14 = false
		v13 = true
	end

	local v15 = useMomentsSession()

	local v16 = useMomentsHost()
	local openOwnMoments = v16.openOwnMoments

	local openAvatarMomentsCreation = if fFlagMomentsCreateAvatarPosts then v16.openAvatarMomentsCreation else nil

	local v17 = useMomentsGating()
	local platformIntegrationEnabled = v17.isFlyoutEntryEnabled and v17.platformIntegrationEnabled
	local v18 = not (v17 == nil) and v17.isCreationEnabled

	local v19 = useCreationEntry()

	local v20 = useUploadHost({
		onExit = v19.onExitCreation,
		captureSource = v19.captureSource,
		postFeedback = fFlagMomentsPostFeedback and true or nil,
		logsPostFeedbackExposure = FFlagMomentsPostFeedbackIxpEnabled and true or nil
	})

	React.useEffect(function()
		local v21 = sessionManager.getSessionId(funnelEventNames.FunnelTypes.AppNavigation)
			or sessionManager.startSession(funnelEventNames.FunnelTypes.AppNavigation)
		fireFunnelAnalyticsEvent(
			funnelEventNames.FunnelTypes.AppNavigation,
			funnelEventNames.AppNavigationSteps.TrendingScreenView,
			v21
		)
	end, {})

	local v21 = React.useCallback(function()
		setState2(true)
	end, {})

	local v22 = React.useMemo(function()
		if isStudio() and GetFFlagArgusStudioMockFeed() then
			return createMockFeedSource()
		end

		return createMomentsFeedSource(v15.getMomentsSessionId, {
			signalTracker = v9,
			onDeepLinkedMomentUnavailable = v21
		})
	end, { v15, v21 })

	local v23 = React.useMemo(function()
		if not fFlagEnableArgus then
			return nil
		end

		local v25 = {
			getMomentsSessionId = v15.getMomentsSessionId,
			signalTracker = v9,
			feedType = 0
		}

		local v26 = if FFlagMomentsRecommendationFeedType then MomentsFeedType.Trending else nil
		v25.feedType = v26
		return createRecommendationTelemetry(v25)
	end, { v15 })
	local v24

	if FFlagMomentsRecommendationFeedType and FFlagMomentsFollowingFeed then
		v24 = React.useMemo(function()
			if fFlagEnableArgus then
				return createRecommendationTelemetry({
					getMomentsSessionId = v15.getMomentsSessionId,
					signalTracker = v9,
					feedType = MomentsFeedType.Following
				})
			end

			return nil
		end, { v15 })
	end

	local v25

	if FFlagMomentsHideNavBarOnScroll then
		v25 = MomentsCommon.Hooks.useFormFactor() == MomentsCommon.Enums.FormFactor.MobilePortrait
	else
		v25 = false
	end

	local v26 = if FFlagMomentsHideNavBarOnScroll and AppNavBar.getScrollAwayEnabled() and v10 > 0 and v25 then FIntMomentsNavBarHideAfterSwipes else nil

	local v27 = not (v26 == nil) and v26 > 0

	local v28 = SignalsReact.useSignalState(GetImmersiveChromeStore(false).getOverlayCovering)

	local v29 = SignalsReact.useSignalState(reportModalCovering.getCovering)

	local v30 = if FFlagMomentsPersonalizedRecommendationsEntryPoint then SignalsReact.useSignalState(accountSettingsCovering.getCovering) else false

	local v31 = not (v19.isCreating or v28 or state2 or v29 or v30)

	if FFlagMomentsFixRecommendationImpressionLifecycle then
		v31 = v31 and v12
	end

	if FFlagMomentsEngagementToasts then
		local v32 = not (v31 and v12) or v19.showFtux
		local v33 = useNavigationFocus()
		local v34 = useMomentsTabIsVisible()
		local v35 = if v33 then v34 or v28 else v28

		if v5 ~= nil then
			v5(v35, v32)
		end
	end

	local v32 = v12 and not (v19.isCreating or state2) and not (v29 or v30)

	if v11.isOpen then
		v31 = false
		v32 = false
	end

	local v33

	if FFlagMomentsNavigationEvent then
		if v14 then
			v33 = NavigationDestinationType.ExperienceJoin
		elseif v19.isCreating then
			v33 = NavigationDestinationType.Create
		elseif v29 then
			v33 = NavigationDestinationType.Report
		elseif not v13 then
			v33 = NavigationDestinationType.Exit
		end
	end

	local v34 = React.useCallback(function(p3)
		local current = ref.current

		if current ~= nil then
			current.refresh(p3)
		end
	end, {})

	local v35 = React.useCallback(function(p3)
		local current = ref.current

		if current ~= nil then
			current.flushView(p3)
		end
	end, {})
	local v36

	if fFlagMomentsCreateAvatarPosts then
		v36 = React.useCallback(function()
			logCreateIntent(funnelEventNames.CreationIntentSource.TopBar)

			if FFlagMomentsNavigationEvent then
				v35(NavigationDestinationType.Create)
			end

			if openAvatarMomentsCreation ~= nil then
				openAvatarMomentsCreation()
			end
		end, { v35, openAvatarMomentsCreation })
	else
		v36 = nil
	end

	if not fFlagMomentsCreateAvatarPosts or openAvatarMomentsCreation == nil then
		v36 = nil
	end

	local v37

	if v7 == nil then
		v37 = nil
	else
		if not FFlagMomentsRecommendationFeedType then
			v24 = nil
		end

		v37 = v7({
			trendingSource = v22,
			trendingTelemetry = v23,
			followingTelemetry = v24,
			refreshFeed = v34,
			flushView = v35
		})
	end

	if v37 ~= nil then
		v22 = v37.source
	end

	if v37 ~= nil then
		v23 = v37.telemetry
	end

	React.useEffect(function()
		if not FFlagMomentsFlushDwellBeforeNavigation or p2.navigation.addListener == nil then
			return nil
		end

		local v38 = p2.navigation.addListener(RoactNavigation.Events.WillBlur, function()
			v35()
		end)
		return function()
			v38.remove()
		end
	end, { p2.navigation, v35 })

	React.useEffect(function()
		local reloadPageConnection = RobloxAppEvents.ReloadPage:connect(function(p3)
			if p3 == appPage.Moments then
				v11.onClose()

				if v37 == nil or v37.getSelected() ~= MomentsFeedType.Following then
					v34()
				else
					v37.select(MomentsFeedType.Trending)
				end
			end
		end)

		return function()
			reloadPageConnection:disconnect()
		end
	end, { v34, v37, v11.onClose })

	local v38 = GetUploadStore(false)
	local v39 = SignalsReact.useSignalState(v38.getState)
	local v40 = SignalsReact.useSignalState(v38.getUploadedMoment)
	React.useEffect(function()
		if v39 ~= "Success" then
			ref2.current = v39
		elseif ref2.current ~= "Success" then
			ref2.current = v39

			if v37 == nil or v37.getSelected() ~= MomentsFeedType.Following then
				v11.onClose()
				local current = ref.current

				if type(v40) == "table" and v40.momentId ~= nil and current ~= nil then
					if uploadLogger == nil then
						uploadLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Loggers").Logger:new("Moments.Upload")
					end

					uploadLogger:debug(
						"event=feed_prepend_uploaded momentId={} assetId={}",
						v40.momentId,
						(tostring(v40.assetId))
					)

					current.prependMoment(v40)
				else
					if uploadLogger == nil then
						uploadLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Loggers").Logger:new("Moments.Upload")
					end

					uploadLogger:debug(
						"event=feed_refresh_after_upload uploadedMoment={} hasController={}",
						tostring(v40),
						(tostring(current ~= nil))
					)

					v34()
				end
			else
				if uploadLogger == nil then
					uploadLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Loggers").Logger:new("Moments.Upload")
				end

				uploadLogger:debug("event=feed_upload_skipped_on_following")
			end
		end
	end, { v39, v40, v34, v37, v11.onClose })

	local v41 = React.useCallback(function()
		setState(false)
		MomentsLocalStorage.setField(MomentsLocalStorageKeys.CreateTooltipSeen, true)
	end, {})

	local v42 = React.useCallback(function()
		logCreateIntent(funnelEventNames.CreationIntentSource.TopBar)
		v19.onCreatePressed()
	end, { v19.onCreatePressed })

	local v43 = React.useCallback(function()
		fireAnalyticsEvent(eventNames.FeedHomeButtonPressed)

		if v37 ~= nil then
			v37.select(MomentsFeedType.Trending)
			return
		end

		local v45 = if FFlagMomentsNavigationEvent then NavigationDestinationType.Trending else nil
		v34(v45)
	end, { v34, v37 })

	local v44 = React.useCallback(function()
		fireAnalyticsEvent(eventNames.MyCreationButtonPressed)

		if openOwnMoments ~= nil then
			if FFlagMomentsFlushDwellBeforeNavigation then
				local v46 = if FFlagMomentsNavigationEvent then NavigationDestinationType.MyMoments else nil
				v35(v46)
			end

			openOwnMoments()
		end
	end, { openOwnMoments, v35 })

	local v45 = React.useCallback(function(p3)
		if p3 == MomentsFeedType.Trending then
			v43()
		elseif v37 ~= nil then
			v37.select(p3)
		end
	end, { v43, v37 })

	local function fn2()
		local createElement = React.createElement
		local v47 = {
			isBaseScreen = true,
			onSearch = v11.onSearch,
			showTopScrim = true,
			showFtuxTooltip = state and v12 and v18 and not v11.isOpen,
			showHamburger = platformIntegrationEnabled,
			onFtuxTooltipDismissed = v41,
			onCreatePressed = if v18 then v42 else nil,
			onCreateAvatarMomentPressed = if fFlagMomentsCreateAvatarPosts then v36 else nil,
			onNavigateToTrending = v43,
			onNavigateToMyMoments = v44,
			selectedFeedType = 0,
			onFeedTypeSelected = 0
		}

		local v50 = if v37 ~= nil then v37.selected else nil
		v47.selectedFeedType = v50
		local v51 = if v37 ~= nil then v45 else nil
		v47.onFeedTypeSelected = v51
		return createElement(TopBar, v47)
	end

	local v48 = React.useMemo(fn2, {
		state,
		v12,
		v18,
		platformIntegrationEnabled,
		v41,
		v42,
		if fFlagMomentsCreateAvatarPosts then v36 else nil,
		v43,
		v44,
		v45,
		v37,
		v11.onSearch,
		v11.isOpen
	})
	local v49

	if FFlagMomentsFixFeedForDeviceSafeInsets then
		local v50 = MomentsCommon.Hooks.useDeviceInsets()
		v49 = not shouldUseDeviceSafeInsets and 0 or v50.top
	else
		v49 = 0
	end

	local v50 = React.useCallback(function(p3)
		local v51 = React.createElement(MomentOverlayInsetContext.Context.Provider, { value = v10 }, {
			Feed = p3
		})

		local ratioContext = MomentOverlayInsetContext.RatioContext

		if v27 and ratioContext ~= nil then
			v51 = React.createElement(
				ratioContext.Provider,
				{
					value = AppNavBar.VisibilityControl.getFooterBinding()
				},
				{ Feed = v51 }
			)
		end

		local v52 = FFlagMomentsFeedAboveNavBar and not v27 and { bottom = UDim.new(0, v10) } or nil

		local createElement = React.createElement
		local v54 = {
			backgroundStyle = fFlagMomentsRenderAvatarPostsInFeed and {
				Transparency = 1
			} or nil,
			tag = {
				["size-full"] = not v6
			},
			Position = 0,
			Size = 0,
			testId = "--moments-feed-container-full-bleed",
			padding = 0,
			ZIndex = 0
		}
		local v55 = if v6 then UDim2.fromOffset(0, -v49) else nil
		v54.Position = v55
		local v56 = if v6 then UDim2.new(1, 0, 1, v49) else nil
		v54.Size = v56

		v54.padding = v52
		v54.ZIndex = Constants.DisplayOrder.Feed

		local v58 = if v8 ~= nil and v37 ~= nil then React.createElement(v8, {
			feedKey = v37.selected,
			ZIndex = 2
		}) else nil
		return createElement(view, v54, { Feed = v51, SwitchFade = v58 })
	end, { v10, v49, v37, v27 })

	local createElement = React.createElement

	local createElement2 = React.createElement
	local v55 = {
		source = v22,
		active = v31,
		playbackActive = v32,
		telemetry = v23,
		inactiveDestination = v33,
		controllerRef = ref,
		trackSurfaceLoad = true,
		header = v48,
		renderFeedContainer = v50,
		emptyState = 0,
		caughtUpState = 0,
		appNavBarHideAfterSwipes = 0
	}

	local v56 = if v37 ~= nil then v37.emptyState else nil
	v55.emptyState = v56
	local v57 = if v37 ~= nil then v37.caughtUpState else nil
	v55.caughtUpState = v57
	v55.appNavBarHideAfterSwipes = v26
	local v53 = {
		Surface = createElement2(MomentsFeedSurface, v55),
		Search = 0,
		MomentUnavailableDialog = 0,
		CreationFlowOverlay = 0,
		FtuxOverlay = 0
	}

	local v58 = if v11.isOpen and v11.provider ~= nil then React.createElement(view, {
		tag = "size-full",
		ZIndex = Constants.DisplayOrder.Modals,
		padding = { bottom = UDim.new(0, v10) }
	}, {
		Screen = React.createElement(require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchContainer"), {
			provider = v11.provider,
			onBack = v11.onClose,
			playbackActive = v12 and not v29 and not (v19.isCreating or v28) and not (state2 or v30),
			bottomInset = v10
		})
	}) else nil
	v53.Search = v58
	local v59

	if v12 and state2 then
		v59 = React.createElement(module45, {
			onDismiss = function()
				setState2(false)
			end
		})
	end

	v53.MomentUnavailableDialog = v59

	local v60 = if v19.isCreating then React.createElement(
		view,
		{ tag = "size-full", ZIndex = Constants.DisplayOrder.Modals },
		{
			Screen = React.createElement(creationFlowScreen, { host = v20 })
		}
	) else nil
	v53.CreationFlowOverlay = v60

	local v61 = if v19.showFtux then React.createElement(
		view,
		{ tag = "size-full", ZIndex = Constants.DisplayOrder.Modals },
		{
			Screen = React.createElement(FTUXEducationScreen, { onClose = v19.onExitFtux })
		}
	) else nil
	v53.FtuxOverlay = v61
	return createElement(view, {
		backgroundStyle = fFlagMomentsRenderAvatarPostsInFeed and { Transparency = 1 } or nil,
		tag = {
			["size-full"] = fFlagMomentsRenderAvatarPostsInFeed,
			["size-full bg-surface-0"] = not fFlagMomentsRenderAvatarPostsInFeed
		}
	}, v53)
end

return TrendingScreen
