local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local AppNavBar = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/AppNavBar")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RobloxAppEnums").AppPage
local RobloxAppEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RobloxAppEvents")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RoactNavigation")
local useNavigationFocus = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Navigation").useNavigationFocus

local view = Foundation.View

local TopBar = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/TopBar")
local MomentsFeedSurface = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentsFeedSurface")
local module8 = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed")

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
local createMockFeedSource = module8.createMockFeedSource

local v9 = if fFlagEnableArgus then createSignalTracker() else nil
local module43 = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentUnavailableDialog")

local createRecommendationTelemetry = module8.createRecommendationTelemetry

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

	local v11 = useFeedPlaybackActive()
	local v12, v13

	if FFlagMomentsNavigationEvent then
		v12 = useMomentsTabIsVisible()

		v13 = SignalsReact.useSignalState(GetMomentsPreferencesStore(false).getIsTeleporting)
	else
		v13 = false
		v12 = true
	end

	local v14 = useMomentsSession()

	local v15 = useMomentsHost()
	local openOwnMoments = v15.openOwnMoments

	local openAvatarMomentsCreation = if fFlagMomentsCreateAvatarPosts then v15.openAvatarMomentsCreation else nil

	local v16 = useMomentsGating()
	local platformIntegrationEnabled = v16.isFlyoutEntryEnabled and v16.platformIntegrationEnabled
	local v17 = not (v16 == nil) and v16.isCreationEnabled

	local v18 = useCreationEntry()

	local v19 = useUploadHost({
		onExit = v18.onExitCreation,
		captureSource = v18.captureSource,
		postFeedback = fFlagMomentsPostFeedback and true or nil,
		logsPostFeedbackExposure = FFlagMomentsPostFeedbackIxpEnabled and true or nil
	})

	React.useEffect(function()
		local v20 = sessionManager.getSessionId(funnelEventNames.FunnelTypes.AppNavigation)
			or sessionManager.startSession(funnelEventNames.FunnelTypes.AppNavigation)
		fireFunnelAnalyticsEvent(
			funnelEventNames.FunnelTypes.AppNavigation,
			funnelEventNames.AppNavigationSteps.TrendingScreenView,
			v20
		)
	end, {})

	local v20 = React.useCallback(function()
		setState2(true)
	end, {})

	local v21 = React.useMemo(function()
		if isStudio() and GetFFlagArgusStudioMockFeed() then
			return createMockFeedSource()
		end

		return createMomentsFeedSource(v14.getMomentsSessionId, {
			signalTracker = v9,
			onDeepLinkedMomentUnavailable = v20
		})
	end, { v14, v20 })

	local v22 = React.useMemo(function()
		if not fFlagEnableArgus then
			return nil
		end

		local v24 = {
			getMomentsSessionId = v14.getMomentsSessionId,
			signalTracker = v9,
			feedType = 0
		}

		local v25 = if FFlagMomentsRecommendationFeedType then MomentsFeedType.Trending else nil
		v24.feedType = v25
		return createRecommendationTelemetry(v24)
	end, { v14 })
	local v23

	if FFlagMomentsRecommendationFeedType and FFlagMomentsFollowingFeed then
		v23 = React.useMemo(function()
			if fFlagEnableArgus then
				return createRecommendationTelemetry({
					getMomentsSessionId = v14.getMomentsSessionId,
					signalTracker = v9,
					feedType = MomentsFeedType.Following
				})
			end

			return nil
		end, { v14 })
	end

	local v24

	if FFlagMomentsHideNavBarOnScroll then
		v24 = MomentsCommon.Hooks.useFormFactor() == MomentsCommon.Enums.FormFactor.MobilePortrait
	else
		v24 = false
	end

	local v25 = if FFlagMomentsHideNavBarOnScroll and AppNavBar.getScrollAwayEnabled() and v10 > 0 and v24 then FIntMomentsNavBarHideAfterSwipes else nil

	local v26 = not (v25 == nil) and v25 > 0

	local v27 = SignalsReact.useSignalState(GetImmersiveChromeStore(false).getOverlayCovering)

	local v28 = SignalsReact.useSignalState(reportModalCovering.getCovering)

	local v29 = if FFlagMomentsPersonalizedRecommendationsEntryPoint then SignalsReact.useSignalState(accountSettingsCovering.getCovering) else false

	local v30 = not (v18.isCreating or v27 or state2 or v28 or v29)

	if FFlagMomentsFixRecommendationImpressionLifecycle then
		v30 = v30 and v11
	end

	if FFlagMomentsEngagementToasts then
		local v31 = not (v30 and v11) or v18.showFtux
		local v32 = useNavigationFocus()
		local v33 = useMomentsTabIsVisible()
		v27 = v32 and v33 or v27

		if v5 ~= nil then
			v5(v27, v31)
		end
	end

	local v31 = v11 and not (v18.isCreating or state2) and not (v28 or v29)
	local v32

	if FFlagMomentsNavigationEvent then
		if v13 then
			v32 = NavigationDestinationType.ExperienceJoin
		elseif v18.isCreating then
			v32 = NavigationDestinationType.Create
		elseif v28 then
			v32 = NavigationDestinationType.Report
		elseif not v12 then
			v32 = NavigationDestinationType.Exit
		end
	end

	local v33 = React.useCallback(function(p3)
		local current = ref.current

		if current ~= nil then
			current.refresh(p3)
		end
	end, {})

	local v34 = React.useCallback(function(p3)
		local current = ref.current

		if current ~= nil then
			current.flushView(p3)
		end
	end, {})
	local v35

	if fFlagMomentsCreateAvatarPosts then
		v35 = React.useCallback(function()
			logCreateIntent(funnelEventNames.CreationIntentSource.TopBar)

			if FFlagMomentsNavigationEvent then
				v34(NavigationDestinationType.Create)
			end

			if openAvatarMomentsCreation ~= nil then
				openAvatarMomentsCreation()
			end
		end, { v34, openAvatarMomentsCreation })
	else
		v35 = nil
	end

	if not fFlagMomentsCreateAvatarPosts or openAvatarMomentsCreation == nil then
		v35 = nil
	end

	local v36

	if v7 == nil then
		v36 = nil
	else
		if not FFlagMomentsRecommendationFeedType then
			v23 = nil
		end

		v36 = v7({
			trendingSource = v21,
			trendingTelemetry = v22,
			followingTelemetry = v23,
			refreshFeed = v33,
			flushView = v34
		})
	end

	if v36 ~= nil then
		v21 = v36.source
	end

	if v36 ~= nil then
		v22 = v36.telemetry
	end

	React.useEffect(function()
		if not FFlagMomentsFlushDwellBeforeNavigation or p2.navigation.addListener == nil then
			return nil
		end

		local v37 = p2.navigation.addListener(RoactNavigation.Events.WillBlur, function()
			v34()
		end)
		return function()
			v37.remove()
		end
	end, { p2.navigation, v34 })

	React.useEffect(function()
		local reloadPageConnection = RobloxAppEvents.ReloadPage:connect(function(p3)
			if p3 == appPage.Moments then
				if v36 == nil or v36.getSelected() ~= MomentsFeedType.Following then
					v33()
				else
					v36.select(MomentsFeedType.Trending)
				end
			end
		end)

		return function()
			reloadPageConnection:disconnect()
		end
	end, { v33, v36 })

	local v37 = GetUploadStore(false)
	local v38 = SignalsReact.useSignalState(v37.getState)
	local v39 = SignalsReact.useSignalState(v37.getUploadedMoment)
	React.useEffect(function()
		if v38 ~= "Success" then
			ref2.current = v38
		elseif ref2.current ~= "Success" then
			ref2.current = v38

			if v36 == nil or v36.getSelected() ~= MomentsFeedType.Following then
				local current = ref.current

				if type(v39) == "table" and v39.momentId ~= nil and current ~= nil then
					if uploadLogger == nil then
						uploadLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Loggers").Logger:new("Moments.Upload")
					end

					uploadLogger:debug(
						"event=feed_prepend_uploaded momentId={} assetId={}",
						v39.momentId,
						(tostring(v39.assetId))
					)

					current.prependMoment(v39)
				else
					if uploadLogger == nil then
						uploadLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Loggers").Logger:new("Moments.Upload")
					end

					uploadLogger:debug(
						"event=feed_refresh_after_upload uploadedMoment={} hasController={}",
						tostring(v39),
						(tostring(current ~= nil))
					)

					v33()
				end
			else
				if uploadLogger == nil then
					uploadLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Loggers").Logger:new("Moments.Upload")
				end

				uploadLogger:debug("event=feed_upload_skipped_on_following")
			end
		end
	end, { v38, v39, v33, v36 })

	local v40 = React.useCallback(function()
		setState(false)
		MomentsLocalStorage.setField(MomentsLocalStorageKeys.CreateTooltipSeen, true)
	end, {})

	local v41 = React.useCallback(function()
		logCreateIntent(funnelEventNames.CreationIntentSource.TopBar)
		v18.onCreatePressed()
	end, { v18.onCreatePressed })

	local v42 = React.useCallback(function()
		fireAnalyticsEvent(eventNames.FeedHomeButtonPressed)

		if v36 ~= nil then
			v36.select(MomentsFeedType.Trending)
			return
		end

		local v44 = if FFlagMomentsNavigationEvent then NavigationDestinationType.Trending else nil
		v33(v44)
	end, { v33, v36 })

	local v43 = React.useCallback(function()
		fireAnalyticsEvent(eventNames.MyCreationButtonPressed)

		if openOwnMoments ~= nil then
			if FFlagMomentsFlushDwellBeforeNavigation then
				local v45 = if FFlagMomentsNavigationEvent then NavigationDestinationType.MyMoments else nil
				v34(v45)
			end

			openOwnMoments()
		end
	end, { openOwnMoments, v34 })

	local v44 = React.useCallback(function(p3)
		if p3 == MomentsFeedType.Trending then
			v42()
		elseif v36 ~= nil then
			v36.select(p3)
		end
	end, { v42, v36 })

	local function fn()
		local createElement = React.createElement
		local v46 = {
			isBaseScreen = true,
			showTopScrim = true,
			showFtuxTooltip = state and v11 and v17,
			showHamburger = platformIntegrationEnabled,
			onFtuxTooltipDismissed = v40,
			onCreatePressed = if v17 then v41 else nil,
			onCreateAvatarMomentPressed = if fFlagMomentsCreateAvatarPosts then v35 else nil,
			onNavigateToTrending = v42,
			onNavigateToMyMoments = v43,
			selectedFeedType = 0,
			onFeedTypeSelected = 0
		}

		local v49 = if v36 ~= nil then v36.selected else nil
		v46.selectedFeedType = v49
		local v50 = if v36 ~= nil then v44 else nil
		v46.onFeedTypeSelected = v50
		return createElement(TopBar, v46)
	end

	local v47 = React.useMemo(fn, {
		state,
		v11,
		v17,
		platformIntegrationEnabled,
		v40,
		v41,
		if fFlagMomentsCreateAvatarPosts then v35 else nil,
		v42,
		v43,
		v44,
		v36
	})
	local v48

	if FFlagMomentsFixFeedForDeviceSafeInsets then
		local v49 = MomentsCommon.Hooks.useDeviceInsets()
		v48 = not shouldUseDeviceSafeInsets and 0 or v49.top
	else
		v48 = 0
	end

	local v49 = React.useCallback(function(p3)
		local v50 = React.createElement(MomentOverlayInsetContext.Context.Provider, { value = v10 }, {
			Feed = p3
		})

		local ratioContext = MomentOverlayInsetContext.RatioContext

		if v26 and ratioContext ~= nil then
			v50 = React.createElement(
				ratioContext.Provider,
				{
					value = AppNavBar.VisibilityControl.getFooterBinding()
				},
				{ Feed = v50 }
			)
		end

		local v51 = FFlagMomentsFeedAboveNavBar and not v26 and { bottom = UDim.new(0, v10) } or nil

		local createElement = React.createElement
		local v53 = {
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
		local v54 = if v6 then UDim2.fromOffset(0, -v48) else nil
		v53.Position = v54
		local v55 = if v6 then UDim2.new(1, 0, 1, v48) else nil
		v53.Size = v55

		v53.padding = v51
		v53.ZIndex = Constants.DisplayOrder.Feed

		local v57 = if v8 ~= nil and v36 ~= nil then React.createElement(v8, {
			feedKey = v36.selected,
			ZIndex = 2
		}) else nil
		return createElement(view, v53, { Feed = v50, SwitchFade = v57 })
	end, { v10, v48, v36, v26 })

	local createElement = React.createElement

	local createElement2 = React.createElement
	local v54 = {
		source = v21,
		active = v30,
		playbackActive = v31,
		telemetry = v22,
		inactiveDestination = v32,
		controllerRef = ref,
		trackSurfaceLoad = true,
		header = v47,
		renderFeedContainer = v49,
		emptyState = 0,
		caughtUpState = 0,
		appNavBarHideAfterSwipes = 0
	}

	local v55 = if v36 ~= nil then v36.emptyState else nil
	v54.emptyState = v55
	local v56 = if v36 ~= nil then v36.caughtUpState else nil
	v54.caughtUpState = v56
	v54.appNavBarHideAfterSwipes = v25
	local v52 = {
		Surface = createElement2(MomentsFeedSurface, v54),
		MomentUnavailableDialog = 0,
		CreationFlowOverlay = 0,
		FtuxOverlay = 0
	}
	local v57

	if v11 and state2 then
		v57 = React.createElement(module43, {
			onDismiss = function()
				setState2(false)
			end
		})
	end

	v52.MomentUnavailableDialog = v57

	local v58 = if v18.isCreating then React.createElement(
		view,
		{ tag = "size-full", ZIndex = Constants.DisplayOrder.Modals },
		{
			Screen = React.createElement(creationFlowScreen, { host = v19 })
		}
	) else nil
	v52.CreationFlowOverlay = v58

	local v59 = if v18.showFtux then React.createElement(
		view,
		{ tag = "size-full", ZIndex = Constants.DisplayOrder.Modals },
		{
			Screen = React.createElement(FTUXEducationScreen, { onClose = v18.onExitFtux })
		}
	) else nil
	v52.FtuxOverlay = v59
	return createElement(view, {
		backgroundStyle = fFlagMomentsRenderAvatarPostsInFeed and { Transparency = 1 } or nil,
		tag = {
			["size-full"] = fFlagMomentsRenderAvatarPostsInFeed,
			["size-full bg-surface-0"] = not fFlagMomentsRenderAvatarPostsInFeed
		}
	}, v52)
end

return TrendingScreen
