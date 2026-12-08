local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local AppNavBar = require(parent.AppNavBar)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local RobloxAppEvents = require(parent.RobloxAppEvents)
local RoactNavigation = require(parent.RoactNavigation)
local Navigation = require(parent.Navigation)
local useNavigationFocus = Navigation.useNavigationFocus

local View = Foundation.View
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local useMomentsSearchSession = require(Moments.Components.MomentSearch.useMomentsSearchSession)

local fn = not FFlagMomentsSearchInterface and function()
	return {
		isOpen = false,
		onSearch = nil,
		onClose = function() end,
		provider = nil
	}
end or useMomentsSearchSession

local TopBar = require(Moments.Components.TopBar)
local MomentsFeedSurface = require(Moments.Components.MomentsFeedSurface)
local Feed = require(Moments.Components.Feed)

local MomentsCreation = require(parent.MomentsCreation)
local CreationFlowScreen = MomentsCreation.CreationFlowScreen
local FTUXEducationScreen = require(Moments.Components.FTUXEducationScreen)
local MomentsHostContext = require(Moments.MomentsHostContext)
local useMomentsHost = MomentsHostContext.useMomentsHost
local Constants = require(Moments.Constants)
local useScreenBottomInset = require(Moments.Hooks.useScreenBottomInset)
local useFeedPlaybackActive = require(Moments.Hooks.useFeedPlaybackActive)
local useMomentsTabIsVisible = require(Moments.Hooks.useMomentsTabIsVisible)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local NavigationDestinationType = require(Moments.Enums.NavigationDestinationType)
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local useEngagementToastSurface

if FFlagMomentsEngagementToasts then
	useEngagementToastSurface = require(Moments.Engagement.useEngagementToastSurface)
else
	useEngagementToastSurface = nil
end

local FFlagMomentsFixRecommendationImpressionLifecycle = require(Moments.Flags.FFlagMomentsFixRecommendationImpressionLifecycle)
local FFlagMomentsFlushDwellBeforeNavigation = require(Moments.Flags.FFlagMomentsFlushDwellBeforeNavigation)

local FFlagMomentsPersonalizedRecommendationsEntryPoint = require(Moments.Flags.FFlagMomentsPersonalizedRecommendationsEntryPoint)
local useCreationEntry = require(Moments.Hooks.useCreationEntry)
local useUploadHost = require(Moments.Hooks.useUploadHost)
local logCreateIntent = require(Moments.Analytics.logCreateIntent)
local GetUploadStore = require(Moments.Stores.GetUploadStore)
local SignalsReact = require(parent.SignalsReact)
local MomentOverlayInsetContext = require(Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext)
local FFlagMomentsFeedAboveNavBar = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local FIntMomentsNavBarHideAfterSwipes = require(Moments.Flags.FIntMomentsNavBarHideAfterSwipes)
local FFlagMomentsFixFeedForDeviceSafeInsets = require(Moments.Flags.FFlagMomentsFixFeedForDeviceSafeInsets)
local Display = require(parent.Display)
local shouldUseDeviceSafeInsets = Display.shouldUseDeviceSafeInsets
local v = FFlagMomentsFixFeedForDeviceSafeInsets and shouldUseDeviceSafeInsets
local GetImmersiveChromeStore = require(Moments.Stores.GetImmersiveChromeStore)
local MomentsLocalStorage = require(parent.MomentsCommon.MomentsLocalStorage)
local MomentsLocalStorageKeys = require(parent.MomentsCommon.MomentsLocalStorageKeys)
local MomentsSessionContext = require(Moments.Stores.GetMomentsStore.MomentsSessionContext)
local useMomentsSession = MomentsSessionContext.useMomentsSession
local createMomentsFeedSource = require(Moments.Stores.GetMomentsStore.createMomentsFeedSource)
local MomentsFeedType = require(Moments.Enums.MomentsFeedType)
local FFlagMomentsFollowingFeed = require(Moments.Flags.FFlagMomentsFollowingFeed)
local FFlagMomentsRecommendationFeedType = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local useFeedSelection

if FFlagMomentsFollowingFeed then
	useFeedSelection = require(Moments.Hooks.useFeedSelection)
else
	useFeedSelection = nil
end

local FeedSwitchFade

if FFlagMomentsFollowingFeed then
	FeedSwitchFade = require(Moments.Components.FeedSwitchFade)
else
	FeedSwitchFade = nil
end

local SignalTracker = require(Moments.SignalTracker)
local createSignalTracker = SignalTracker.createSignalTracker

local SharedFlags = require(parent.SharedFlags)
local FFlagMomentsCreateAvatarPosts = SharedFlags.FFlagMomentsCreateAvatarPosts
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsPostFeedback = SharedFlags.FFlagMomentsPostFeedback
local FFlagMomentsPostFeedbackIxpEnabled = require(Moments.Flags.FFlagMomentsPostFeedbackIxpEnabled)
local isStudio = require(parent.MomentsCommon.isStudio)
local MomentsCommon = require(parent.MomentsCommon)
local reportModalCovering = MomentsCommon.Media.reportModalCovering
local accountSettingsCovering = require(Moments.Components.Feed.accountSettingsCovering)
local GetFFlagArgusStudioMockFeed = require(Moments.Flags.GetFFlagArgusStudioMockFeed)
local createMockFeedSource = Feed.createMockFeedSource
local signalTracker

if FFlagEnableArgus then
	signalTracker = createSignalTracker()
else
	signalTracker = nil
end

local MomentUnavailableDialog = require(Moments.Components.MomentUnavailableDialog)

local createRecommendationTelemetry = Feed.createRecommendationTelemetry

local MomentsCommon2 = require(parent.MomentsCommon)
local Analytics = MomentsCommon2.Analytics
local EventNames = Analytics.EventNames
local SessionManager = Analytics.SessionManager
local FunnelEventNames = Analytics.FunnelEventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local fireFunnelAnalyticsEvent = Analytics.fireFunnelAnalyticsEvent
local useMomentsGating = MomentsCommon2.Hooks.useMomentsGating

local uploadLogger = nil
local function getUploadLogger() -- 3 equivalent calls inferred from this helper
	if uploadLogger == nil then
		local Loggers = require(parent.Loggers)
		uploadLogger = Loggers.Logger:new("Moments.Upload")
	end

	return uploadLogger
end

local function useTabFeedToastSurface(flag: boolean, flag2: boolean)
	local v2 = useNavigationFocus()
	local v3 = useMomentsTabIsVisible()
	flag = v2 and v3 or flag

	if useEngagementToastSurface ~= nil then
		useEngagementToastSurface(flag, flag2)
	end
end

local function TrendingScreen(p)
	local state, setState = React.useState(function(): boolean
		return not MomentsLocalStorage.getField(MomentsLocalStorageKeys.CreateTooltipSeen)
	end)

	local state2, setState2 = React.useState(false)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local bottomInset = useScreenBottomInset()

	local v2 = fn()

	local v3 = useFeedPlaybackActive()
	local v4, v5

	if FFlagMomentsNavigationEvent then
		v4 = useMomentsTabIsVisible()

		v5 = SignalsReact.useSignalState(GetMomentsPreferencesStore(false).getIsTeleporting)
	else
		v5 = false
		v4 = true
	end

	local v6 = useMomentsSession()

	local v7 = useMomentsHost()
	local openOwnMoments = v7.openOwnMoments
	local openAvatarMomentsCreation

	if FFlagMomentsCreateAvatarPosts then
		openAvatarMomentsCreation = v7.openAvatarMomentsCreation
	else
		openAvatarMomentsCreation = nil
	end

	local v8 = useMomentsGating()
	local platformIntegrationEnabled = v8.isFlyoutEntryEnabled and v8.platformIntegrationEnabled
	local v9

	if v8 == nil then
		v9 = false
	else
		v9 = v8.isCreationEnabled
	end

	local v10 = useCreationEntry()

	local host = useUploadHost({
		onExit = v10.onExitCreation,
		captureSource = v10.captureSource,
		postFeedback = FFlagMomentsPostFeedback and true or nil,
		logsPostFeedbackExposure = FFlagMomentsPostFeedbackIxpEnabled and true or nil
	})

	React.useEffect(function()
		local v11 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.AppNavigation)
			or SessionManager.startSession(FunnelEventNames.FunnelTypes.AppNavigation)
		fireFunnelAnalyticsEvent(
			FunnelEventNames.FunnelTypes.AppNavigation,
			FunnelEventNames.AppNavigationSteps.TrendingScreenView,
			v11
		)
	end, {})

	local onDeepLinkedMomentUnavailable = React.useCallback(function()
		setState2(true)
	end, {})

	local v11 = React.useMemo(function()
		if isStudio() and GetFFlagArgusStudioMockFeed() then
			return createMockFeedSource()
		end

		return createMomentsFeedSource(v6.getMomentsSessionId, {
			signalTracker = signalTracker,
			onDeepLinkedMomentUnavailable = onDeepLinkedMomentUnavailable
		})
	end, { v6, onDeepLinkedMomentUnavailable })

	local v12 = React.useMemo(function()
		if not FFlagEnableArgus then
			return nil
		end

		local v12 = {
			getMomentsSessionId = v6.getMomentsSessionId,
			signalTracker = signalTracker,
			feedType = 0
		}
		local feedType

		if FFlagMomentsRecommendationFeedType then
			feedType = MomentsFeedType.Trending
		end

		v12.feedType = feedType
		return createRecommendationTelemetry(v12)
	end, { v6 })
	local followingTelemetry

	if FFlagMomentsRecommendationFeedType and FFlagMomentsFollowingFeed then
		followingTelemetry = React.useMemo(function()
			if FFlagEnableArgus then
				return createRecommendationTelemetry({
					getMomentsSessionId = v6.getMomentsSessionId,
					signalTracker = signalTracker,
					feedType = MomentsFeedType.Following
				})
			end

			return nil
		end, { v6 })
	end

	local v13

	if FFlagMomentsHideNavBarOnScroll then
		v13 = MomentsCommon2.Hooks.useFormFactor() == MomentsCommon2.Enums.FormFactor.MobilePortrait
	else
		v13 = false
	end

	local appNavBarHideAfterSwipes

	if FFlagMomentsHideNavBarOnScroll and AppNavBar.getScrollAwayEnabled() and bottomInset > 0 and v13 then
		appNavBarHideAfterSwipes = FIntMomentsNavBarHideAfterSwipes
	end

	local v14

	if appNavBarHideAfterSwipes == nil then
		v14 = false
	else
		v14 = appNavBarHideAfterSwipes > 0
	end

	local v15 = SignalsReact.useSignalState(GetImmersiveChromeStore(false).getOverlayCovering)

	local v16 = SignalsReact.useSignalState(reportModalCovering.getCovering)
	local v17

	if FFlagMomentsPersonalizedRecommendationsEntryPoint then
		v17 = SignalsReact.useSignalState(accountSettingsCovering.getCovering)
	else
		v17 = false
	end

	local active = not (v10.isCreating or v15 or state2 or v16 or v17)

	if FFlagMomentsFixRecommendationImpressionLifecycle then
		active = active and v3
	end

	if FFlagMomentsEngagementToasts then
		local v18 = not (active and v3) or v10.showFtux
		local v19 = useNavigationFocus()
		local v20 = useMomentsTabIsVisible()
		local v21

		if v19 then
			v21 = v20 or v15
		else
			v21 = v15
		end

		if useEngagementToastSurface ~= nil then
			useEngagementToastSurface(v21, v18)
		end
	end

	local playbackActive = v3 and not (v10.isCreating or state2) and not (v16 or v17)

	if v2.isOpen then
		active = false
		playbackActive = false
	end

	local inactiveDestination

	if FFlagMomentsNavigationEvent then
		if v5 then
			inactiveDestination = NavigationDestinationType.ExperienceJoin
		elseif v10.isCreating then
			inactiveDestination = NavigationDestinationType.Create
		elseif v16 then
			inactiveDestination = NavigationDestinationType.Report
		elseif not v4 then
			inactiveDestination = NavigationDestinationType.Exit
		end
	end

	local refreshFeed = React.useCallback(function(p2)
		local current = ref.current

		if current ~= nil then
			current.refresh(p2)
		end
	end, {})

	local flushView = React.useCallback(function(p2)
		local current = ref.current

		if current ~= nil then
			current.flushView(p2)
		end
	end, {})
	local v18

	if FFlagMomentsCreateAvatarPosts then
		v18 = React.useCallback(function()
			logCreateIntent(FunnelEventNames.CreationIntentSource.TopBar)

			if FFlagMomentsNavigationEvent then
				flushView(NavigationDestinationType.Create)
			end

			if openAvatarMomentsCreation ~= nil then
				openAvatarMomentsCreation()
			end
		end, { flushView, openAvatarMomentsCreation })
	else
		v18 = nil
	end

	if not FFlagMomentsCreateAvatarPosts or openAvatarMomentsCreation == nil then
		v18 = nil
	end

	local v19

	if useFeedSelection == nil then
		v19 = nil
	else
		if not FFlagMomentsRecommendationFeedType then
			followingTelemetry = nil
		end

		v19 = useFeedSelection({
			trendingSource = v11,
			trendingTelemetry = v12,
			followingTelemetry = followingTelemetry,
			refreshFeed = refreshFeed,
			flushView = flushView
		})
	end

	if v19 ~= nil then
		v11 = v19.source
	end

	if v19 ~= nil then
		v12 = v19.telemetry
	end

	React.useEffect(function()
		if not FFlagMomentsFlushDwellBeforeNavigation or p.navigation.addListener == nil then
			return nil
		end

		local v20 = p.navigation.addListener(RoactNavigation.Events.WillBlur, function()
			flushView()
		end)
		return function()
			v20.remove()
		end
	end, { p.navigation, flushView })

	React.useEffect(function()
		local reloadPageConnection = RobloxAppEvents.ReloadPage:connect(function(p2)
			if p2 == AppPage.Moments then
				v2.onClose()

				if v19 == nil or v19.getSelected() ~= MomentsFeedType.Following then
					refreshFeed()
				else
					v19.select(MomentsFeedType.Trending)
				end
			end
		end)

		return function()
			reloadPageConnection:disconnect()
		end
	end, { refreshFeed, v19, v2.onClose })

	local uploadStore = GetUploadStore(false)
	local current2 = SignalsReact.useSignalState(uploadStore.getState)
	local v20 = SignalsReact.useSignalState(uploadStore.getUploadedMoment)
	React.useEffect(function()
		if current2 ~= "Success" then
			ref2.current = current2
		elseif ref2.current ~= "Success" then
			ref2.current = current2

			if v19 == nil or v19.getSelected() ~= MomentsFeedType.Following then
				v2.onClose()
				local current = ref.current

				if type(v20) == "table" and v20.momentId ~= nil and current ~= nil then
					getUploadLogger():debug( -- inferred equivalent call
						"event=feed_prepend_uploaded momentId={} assetId={}",
						v20.momentId,
						(tostring(v20.assetId))
					)

					current.prependMoment(v20)
				else
					getUploadLogger():debug( -- inferred equivalent call
						"event=feed_refresh_after_upload uploadedMoment={} hasController={}",
						tostring(v20),
						(tostring(current ~= nil))
					)

					refreshFeed()
				end
			else
				getUploadLogger():debug("event=feed_upload_skipped_on_following") -- inferred equivalent call
			end
		end
	end, { current2, v20, refreshFeed, v19, v2.onClose })

	local onFtuxTooltipDismissed = React.useCallback(function()
		setState(false)
		MomentsLocalStorage.setField(MomentsLocalStorageKeys.CreateTooltipSeen, true)
	end, {})

	local v21 = React.useCallback(function()
		logCreateIntent(FunnelEventNames.CreationIntentSource.TopBar)
		v10.onCreatePressed()
	end, { v10.onCreatePressed })

	local onNavigateToTrending = React.useCallback(function()
		fireAnalyticsEvent(EventNames.FeedHomeButtonPressed)

		if v19 ~= nil then
			v19.select(MomentsFeedType.Trending)
			return
		end

		local v22

		if FFlagMomentsNavigationEvent then
			v22 = NavigationDestinationType.Trending
		end

		refreshFeed(v22)
	end, { refreshFeed, v19 })

	local onNavigateToMyMoments = React.useCallback(function()
		fireAnalyticsEvent(EventNames.MyCreationButtonPressed)

		if openOwnMoments ~= nil then
			if FFlagMomentsFlushDwellBeforeNavigation then
				local v22

				if FFlagMomentsNavigationEvent then
					v22 = NavigationDestinationType.MyMoments
				end

				flushView(v22)
			end

			openOwnMoments()
		end
	end, { openOwnMoments, flushView })

	local v22 = React.useCallback(function(p2)
		if p2 == MomentsFeedType.Trending then
			onNavigateToTrending()
		elseif v19 ~= nil then
			v19.select(p2)
		end
	end, { onNavigateToTrending, v19 })

	local useMemo = React.useMemo
	local function fn2()
		local createElement = React.createElement
		local v23 = {
			isBaseScreen = true,
			onSearch = v2.onSearch,
			showTopScrim = true,
			showFtuxTooltip = state and v3 and v9 and not v2.isOpen,
			showHamburger = platformIntegrationEnabled,
			onFtuxTooltipDismissed = onFtuxTooltipDismissed,
			onCreatePressed = 0,
			onCreateAvatarMomentPressed = 0,
			onNavigateToTrending = 0,
			onNavigateToMyMoments = 0,
			selectedFeedType = 0,
			onFeedTypeSelected = 0
		}
		local onCreatePressed

		if v9 then
			onCreatePressed = v21
		end

		v23.onCreatePressed = onCreatePressed
		local onCreateAvatarMomentPressed

		if FFlagMomentsCreateAvatarPosts then
			onCreateAvatarMomentPressed = v18
		end

		v23.onCreateAvatarMomentPressed = onCreateAvatarMomentPressed

		v23.onNavigateToTrending = onNavigateToTrending
		v23.onNavigateToMyMoments = onNavigateToMyMoments
		local selectedFeedType

		if v19 ~= nil then
			selectedFeedType = v19.selected
		end

		v23.selectedFeedType = selectedFeedType
		local onFeedTypeSelected

		if v19 ~= nil then
			onFeedTypeSelected = v22
		end

		v23.onFeedTypeSelected = onFeedTypeSelected
		return createElement(TopBar, v23)
	end

	local v23

	if FFlagMomentsCreateAvatarPosts then
		v23 = v18
	end

	local header = useMemo(fn2, {
		state,
		v3,
		v9,
		platformIntegrationEnabled,
		onFtuxTooltipDismissed,
		v21,
		v23,
		onNavigateToTrending,
		onNavigateToMyMoments,
		v22,
		v19,
		v2.onSearch,
		v2.isOpen
	})
	local v24

	if FFlagMomentsFixFeedForDeviceSafeInsets then
		local v25 = MomentsCommon2.Hooks.useDeviceInsets()
		v24 = not shouldUseDeviceSafeInsets and 0 or v25.top
	else
		v24 = 0
	end

	local renderFeedContainer = React.useCallback(function(feed)
		local feed2 = React.createElement(MomentOverlayInsetContext.Context.Provider, {
			value = bottomInset
		}, {
			Feed = feed
		})

		local ratioContext = MomentOverlayInsetContext.RatioContext

		if v14 and ratioContext ~= nil then
			feed2 = React.createElement(
				ratioContext.Provider,
				{
					value = AppNavBar.VisibilityControl.getFooterBinding()
				},
				{ Feed = feed2 }
			)
		end

		local padding = FFlagMomentsFeedAboveNavBar and not v14 and {
			bottom = UDim.new(0, bottomInset)
		} or nil

		local createElement = React.createElement
		local v25 = {
			backgroundStyle = FFlagMomentsRenderAvatarPostsInFeed and { Transparency = 1 } or nil,
			tag = {
				["size-full"] = not v
			},
			Position = 0,
			Size = 0,
			testId = "--moments-feed-container-full-bleed",
			padding = 0,
			ZIndex = 0
		}
		local position

		if v then
			position = UDim2.fromOffset(0, -v24)
		end

		v25.Position = position
		local size

		if v then
			size = UDim2.new(1, 0, 1, v24)
		end

		v25.Size = size

		v25.padding = padding
		v25.ZIndex = Constants.DisplayOrder.Feed
		local switchFade

		if not (FeedSwitchFade == nil or v19 == nil) then
			switchFade = React.createElement(FeedSwitchFade, { feedKey = v19.selected, ZIndex = 2 })
		end

		return createElement(View, v25, { Feed = feed2, SwitchFade = switchFade })
	end, { bottomInset, v24, v19, v14 })

	local createElement = React.createElement

	local createElement2 = React.createElement
	local v25 = {
		source = v11,
		active = active,
		playbackActive = playbackActive,
		telemetry = v12,
		inactiveDestination = inactiveDestination,
		controllerRef = ref,
		trackSurfaceLoad = true,
		header = header,
		renderFeedContainer = renderFeedContainer,
		emptyState = 0,
		caughtUpState = 0,
		appNavBarHideAfterSwipes = 0
	}
	local emptyState

	if v19 ~= nil then
		emptyState = v19.emptyState
	end

	v25.emptyState = emptyState
	local caughtUpState

	if v19 ~= nil then
		caughtUpState = v19.caughtUpState
	end

	v25.caughtUpState = caughtUpState
	v25.appNavBarHideAfterSwipes = appNavBarHideAfterSwipes
	local v26 = {
		Surface = createElement2(MomentsFeedSurface, v25),
		Search = 0,
		MomentUnavailableDialog = 0,
		CreationFlowOverlay = 0,
		FtuxOverlay = 0
	}
	local search

	if v2.isOpen and v2.provider ~= nil then
		local createElement3 = React.createElement
		local v27 = {
			tag = "size-full",
			ZIndex = Constants.DisplayOrder.Modals,
			padding = { bottom = UDim.new(0, bottomInset) }
		}

		local createElement4 = React.createElement
		local MomentSearchContainer = require(Moments.Components.MomentSearch.MomentSearchContainer)
		search = createElement3(View, v27, {
			Screen = createElement4(MomentSearchContainer, {
				provider = v2.provider,
				onBack = v2.onClose,
				playbackActive = v3 and not v16 and not (v10.isCreating or v15) and not (state2 or v17),
				bottomInset = bottomInset
			})
		})
	end

	v26.Search = search
	local momentUnavailableDialog

	if v3 and state2 then
		momentUnavailableDialog = React.createElement(MomentUnavailableDialog, {
			onDismiss = function()
				setState2(false)
			end
		})
	end

	v26.MomentUnavailableDialog = momentUnavailableDialog
	local creationFlowOverlay

	if v10.isCreating then
		creationFlowOverlay = React.createElement(View, {
			tag = "size-full",
			ZIndex = Constants.DisplayOrder.Modals
		}, {
			Screen = React.createElement(CreationFlowScreen, { host = host })
		})
	end

	v26.CreationFlowOverlay = creationFlowOverlay
	local ftuxOverlay

	if v10.showFtux then
		ftuxOverlay = React.createElement(View, {
			tag = "size-full",
			ZIndex = Constants.DisplayOrder.Modals
		}, {
			Screen = React.createElement(FTUXEducationScreen, { onClose = v10.onExitFtux })
		})
	end

	v26.FtuxOverlay = ftuxOverlay
	return createElement(View, {
		backgroundStyle = FFlagMomentsRenderAvatarPostsInFeed and { Transparency = 1 } or nil,
		tag = {
			["size-full"] = FFlagMomentsRenderAvatarPostsInFeed,
			["size-full bg-surface-0"] = not FFlagMomentsRenderAvatarPostsInFeed
		}
	}, v26)
end

return TrendingScreen
