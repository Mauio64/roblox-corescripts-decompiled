local CorePackages = game:GetService("CorePackages")
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local NotificationService = game:GetService("NotificationService")
local LocalizationService = game:GetService("LocalizationService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SessionService = game:GetService("SessionService")
local EventIngestService = game:GetService("EventIngestService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local AppUpdateService = game:GetService("AppUpdateService")
local IXPService = game:GetService("IXPService")
local AvatarEditorService = game:GetService("AvatarEditorService")
local ContentProvider = game:GetService("ContentProvider")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local StartupMessageService = game:GetService("StartupMessageService")
local GamepadService = game:GetService("GamepadService")

require("@luauforge/bundled/o")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")

local success, result = pcall(function()
	return game:GetEngineFeature("PinShortcutServiceEnabled") and game:GetService("PinShortcutService")
		or nil
end)

local v5 = success and result or nil

local module2 = require("@luauforge/bundled/wA")

local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local module3 = require("@luauforge/bundled/wM")
local v6, v7, v8, v9, chatEntryPointNames

if module3 then
	v6 = require("@luauforge/bundled/wO")

	v7 = require("@luauforge/bundled/EY")
	v8 = require("@luauforge/bundled/EZ")
	v9 = require("@luauforge/bundled/HY")
	chatEntryPointNames = require("@luauforge/bundled/abd").Enums.ChatEntryPointNames
else
	v8 = nil
	v9 = nil
	chatEntryPointNames = nil
	v7 = nil
	v6 = nil
end

require("@luauforge/bundled/abe")
local RoactNavigation = require(CorePackages.Packages.RoactNavigation)

local systemInfoProtocol = require("@luauforge/bundled/ciG").SystemInfoProtocol
local linkingProtocol = require("@luauforge/bundled/ciH").LinkingProtocol
local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol")
local gameProtocol = require("@luauforge/bundled/ciJ").GameProtocol
local permissionsProtocol = require("@luauforge/bundled/ciK").PermissionsProtocol
local prefetchProtocol = require("@luauforge/bundled/ciL").PrefetchProtocol
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")

local externalContentSharingProtocol = require("@luauforge/bundled/ciS").ExternalContentSharingProtocol

local selfViewVisibilityUpdatedSignal = require("@game/CoreGui/RobloxGui/Modules/SelfView/selfViewVisibilityUpdatedSignal")
local module7 = require("@luauforge/bundled/ciV")
local module8 = require("@luauforge/bundled/ciX")
local useUserAgreements = require("@luauforge/bundled/gMM").useUserAgreements
local isPioneerLaunch = require("@luauforge/bundled/gxv").isPioneerLaunch
local fFlagEnablePioneerPostAuthGameJoin = SharedFlags.FFlagEnablePioneerPostAuthGameJoin
local localization = require("@game/CorePackages/Workspace/Packages/RobloxAppLocales").Localization
local module9 = require("@luauforge/bundled/ipd")
local module10 = require("@luauforge/bundled/iyj")
local module11 = require("@luauforge/bundled/iys")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local providerContainer = RoactUtils.Components.ProviderContainer
local reactProfiler = RoactUtils.Profiling.ReactProfiler
local reactProfilerContext = RoactUtils.Profiling.ReactProfilerContext
local module13 = require("@luauforge/bundled/iwD")
local module14 = require("@luauforge/bundled/iyt")
local module15 = require("@luauforge/bundled/abf")
local module16 = require("@luauforge/bundled/iyu")
local module17 = require("@luauforge/bundled/izD")
local module18 = require("@luauforge/bundled/izE")
local module19 = require("@luauforge/bundled/izG")
local module20 = require("@luauforge/bundled/izK")
local module21 = require("@luauforge/bundled/izL")
local module22 = require("@luauforge/bundled/izM")
local module23 = require("@luauforge/bundled/B")
local module24 = require("@luauforge/bundled/izN")
local module25 = require("@luauforge/bundled/izP")
local module26 = require("@luauforge/bundled/izQ")
local UIBlox = require(CorePackages.Packages.UIBlox)
local module27 = require("@luauforge/bundled/dPk")
local module28 = require("@luauforge/bundled/izU")
local module29 = require("@luauforge/bundled/izZ")
local inAppAchievementManager = require("@luauforge/bundled/dLM").InAppAchievementManager

local provider = require("@luauforge/bundled/eAm").FocusNavigableSurfaceRegistry.Provider
local appReadyHandler = require("@luauforge/bundled/dPt").AppReadyHandler
local rnBypassAdapter = require("@luauforge/bundled/dPt").RnBypassAdapter
local resolveNavigationTarget = require("@luauforge/bundled/dPr").resolveNavigationTarget
local fFlagImportVirtualCursorToUA = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagImportVirtualCursorToUA

local fFlagVirtualCursorModularization = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagVirtualCursorModularization

if fFlagImportVirtualCursorToUA then
	if fFlagVirtualCursorModularization then
		require("@luauforge/bundled/iAa")
	else
		require("@luauforge/bundled/iAy")
	end
end

local LocalizationProvider = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/Localization/LocalizationProvider")
local designTokenProvider = require("@game/CorePackages/Workspace/Packages/Style").DesignTokenProvider
local module31 = require("@luauforge/bundled/iAL")
local module32 = require("@luauforge/bundled/iBa")
local selectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local cursorProvider = UIBlox.App.SelectionCursor.CursorProvider

local module33 = require("@luauforge/bundled/iBc")
local module34 = require("@luauforge/bundled/ilQ")

local ApolloClient = require(CorePackages.Packages.ApolloClient)
local apolloProvider = ApolloClient.ApolloProvider

local squadExternalContractProvider = require("@luauforge/bundled/iBg").SquadExternalContractProvider
local squadLocationEnum = require("@luauforge/bundled/cIu").SquadLocationEnum
local module35 = require("@luauforge/bundled/iBh")

local module36 = require("@luauforge/bundled/iEN")

local module37 = require("@luauforge/bundled/iEO")
local module38 = require("@luauforge/bundled/iEP")
local module39 = require("@luauforge/bundled/iEV")

local module40 = require("@luauforge/bundled/iFb")

local module41 = require("@luauforge/bundled/iFd")
local getFFlagEnableUnifiedWebViews = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableUnifiedWebViews
local fFlagSignalsNavP2NavigationPrimitives = SharedFlags.FFlagSignalsNavP2NavigationPrimitives
local fFlagUseSignalsForSquadExperienceInvite = SharedFlags.FFlagUseSignalsForSquadExperienceInvite

local roactServices = require("@game/CorePackages/Workspace/Packages/RoactServices").RoactServices
local module42 = require("@luauforge/bundled/euf")
local module43 = require("@luauforge/bundled/ezz")
local module44 = require("@luauforge/bundled/eyY")
local appBrowserService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppBrowserService
local appNotificationService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppNotificationService
local appGuiService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppGuiService
local appPinShortcutService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppPinShortcutService
local appSystemInfo = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppSystemInfo

local appAppLifecycleObserverService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppAppLifecycleObserverService
local appLinking = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppLinking
local appLogging = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppLogging
local appGame = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppGame
local appPermissions = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppPermissions
local appPrefetch = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppPrefetch
local appRunService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppRunService
local appContentProvider = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppContentProvider
local appUserInputService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppUserInputService
local appSessionService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppSessionService
local module45 = require("@luauforge/bundled/iFe")
local module46 = require("@luauforge/bundled/eug")
local module47 = require("@luauforge/bundled/iFf")
local appUserGameSettings = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppUserGameSettings
local appUpdateService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppUpdateService
local eventIngest = require("@luauforge/bundled/ciW").AnalyticsReporters.EventIngest
local module48 = require("@luauforge/bundled/fOT")
local module49 = require("@luauforge/bundled/hqq")
local appUpdateServiceWrapper = require("@luauforge/bundled/iqZ").AppUpdateServiceWrapper
local module50 = require("@luauforge/bundled/iFs")
local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local requestInternalWrapper = require("@game/CorePackages/Workspace/Packages/Http").NetworkLayers.requestInternalWrapper
local module51 = require("@luauforge/bundled/iFt")
local module52 = require("@luauforge/bundled/iFu")
local module53 = require("@luauforge/bundled/iFv")
local module54 = require("@luauforge/bundled/iFw")

local roactAnalyticsCommonGameEvents = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").RoactAnalyticsCommonGameEvents
local module55 = require("@luauforge/bundled/iFx")
local appStartupSequenceTag = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppStartupSequenceTag
local createPerformFetchMiddleware = require("@game/CorePackages/Workspace/Packages/Http").createPerformFetchMiddleware
local appStartupMessageService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppStartupMessageService

local roactAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").RoactAppPolicy
local appFeaturePolicies = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").AppFeaturePolicies
local chatPolicies = require("@luauforge/bundled/iFH").ChatPolicies
local avatarPolicies = require("@luauforge/bundled/iFI").AvatarPolicies
local sharePolicies = require("@luauforge/bundled/iFH").SharePolicies
local shareTargetGamePolicies = require("@luauforge/bundled/iFH").ShareTargetGamePolicies

local fVariable = tonumber(settings():GetFVariable("LuaAnalyticsReleasePeriod"))
local module56 = require("@luauforge/bundled/iFJ")

local module57 = require("@luauforge/bundled/iFK")

local module58 = require("@luauforge/bundled/dZU")
local homePageLoadTracker = require("@luauforge/bundled/ikK").HomePageLoadTracker
local module59 = require("@luauforge/bundled/dJR")
local module60 = require("@luauforge/bundled/iFL")

local getLegacyRouteFromRoactNavigationState = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux").Utils.getLegacyRouteFromRoactNavigationState
local startupMessageContainer = require("@luauforge/bundled/cIy").StartupMessageContainer
local socialGraphSyncManager = require("@luauforge/bundled/iFM").SocialGraphSyncManager

local feedbackManagerInjectionContextProvider = require("@luauforge/bundled/hbo").FeedbackManagerInjectionContextProvider

local appInteractionFeedbackProvider = require("@luauforge/bundled/iGd").AppInteractionFeedbackProvider

local discoveryAppLaunchTracker = require("@luauforge/bundled/ikd").DiscoveryAppLaunchTracker
local bugReporterEventReceiver = require("@luauforge/bundled/ita").BugReporterEventReceiver

local module61 = require("@luauforge/bundled/iGe")

local appGamepadDisconnectHandler = require("@luauforge/bundled/iGg").AppGamepadDisconnectHandler

if require("@luauforge/bundled/iGq")() then
	local success2, result2 = pcall(function()
		return require("@luauforge/bundled/iGr")
	end)

	if success2 then
		result2.runBootcamp()
	else
		warn("Failed to require Bootcamp modules.")
	end
end

local v10 = {
	FIntLuaAppBatchFetchingStatusDelayMs = require("@game/CorePackages/Workspace/Packages/SharedFlags").FIntLuaAppBatchFetchingStatusDelayMs,
	GetFFlagInjectAnalyticsService = require("@luauforge/bundled/ilh"),
	GetFFlagIsSquadEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagIsSquadEnabled,
	FFlagUseSessionServiceWrapper = require("@luauforge/bundled/iHM"),
	FFlagLuaAppLaunchTrackThunks = require("@luauforge/bundled/ikd").Flags.FFlagLuaAppLaunchTrackThunks,
	GetFFlagEnableAndroidWidgetsLuaIXP = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableAndroidWidgetsLuaIXP,
	GetFFlagEnableIOSUIRefactorLuaIXP = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableIOSUIRefactorLuaIXP,
	GetFFlagEnableInAppBugReporting = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableInAppBugReporting,
	FFlagShareTargetGameCleanup = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagShareTargetGameCleanup,
	FFlagEnableReadAloudInUA = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableReadAloudInUA(),
	FFlagLuaAppUseAppHttpStore = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppUseAppHttpStore,
	GetFFlagEnableIosAuthServiceLuaIXP = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableIosAuthServiceLuaIXP,
	FFlagLuaAppHomePageLoadTracker = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppHomePageLoadTracker,
	FFlagLuaAppDesignFoundationsBridge = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppDesignFoundationsBridge,
	FFlagLuaAppReactTreeUnmountCounter = game:DefineFastFlag("LuaAppReactTreeUnmountCounter", false),
	FFlagLuaAppRootUnmountQuitTiming = require("@luauforge/bundled/iHN"),
	FFlagDebugEnablePopLatencyOverlayForAdmins = game:DefineFastFlag(
		"DebugEnablePopLatencyOverlayForAdmins",
		false
	),
	trackStart = require("@luauforge/bundled/fRF").TimeToInteractiveTracker.trackStart,
	FFlagLuaAppEnableRoRumRouteTracker = require("@luauforge/bundled/iHO"),
	FFlagFocusNavigationRefocusSuppression = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagFocusNavigationRefocusSuppression,
	FFlagLuaAppNavTTIMeasurementV2 = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppNavTTIMeasurementV2,
	markNavigationCommitted = require("@luauforge/bundled/iHP").markCommitted
}
local v11, v12

if v10.FFlagLuaAppUseAppHttpStore then
	v11 = require("@luauforge/bundled/iHQ")
	v12 = require("@luauforge/bundled/gvx")
else
	v11 = nil
	v12 = nil
end

local v13 = if v10.FFlagLuaAppReactTreeUnmountCounter then require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/CoreScriptsErrorBoundary/ReactTreeCrashedConfig") else nil

local v14 = {
	AvatarSceneInteractionProvider = require("@luauforge/bundled/iHS"),
	BodyDataProvider = require("@luauforge/bundled/iHV"),
	AdjustmentDataProvider = require("@luauforge/bundled/iHX"),
	AppliedDescriptionProvider = require("@luauforge/bundled/iHZ"),
	AvatarSaveContextProvider = require("@luauforge/bundled/hbv").Context.AvatarSaveContextProvider
}

local module62 = require("@luauforge/bundled/iIb")
local module63 = require("@game/CoreGui/RobloxGui/Modules/ApolloClient/ApolloClient")
local module64 = require("@luauforge/bundled/dPs")
local module65 = require("@luauforge/bundled/iJB")
local v15 = if SharedFlags.FFlagSignalsNavPendingLock then require("@luauforge/bundled/inX") else nil

local module66 = require("@luauforge/bundled/hap")
local module67 = require("@luauforge/bundled/iJC")
local Navigation = require("@game/CorePackages/Workspace/Packages/Navigation")
local v16 = if SharedFlags.FFlagUseSignalsNavigation then require("@luauforge/bundled/dPq") else nil

local v17 = if SharedFlags.FFlagEnableSplitPaneSessionL3 then require("@luauforge/bundled/dYt") else nil

local function createAppContainer(module69)
	local extended = Roact.PureComponent:extend("NavigationAppContainer")
	extended.router = module69.router
	function extended.render(p2)
		return p2.props.children
	end

	if SharedFlags.FFlagSignalsNavPendingLock then
		function extended:didMount()
			if self.props.connectActionEvents then
				self._disconnectActionEvents = self.props.connectActionEvents(self.props.navigation)
			end

			self._disconnectAppHide = v15.connect(game:GetService("AppLifecycleObserverService"))
		end
		function extended:willUnmount()
			if self._disconnectActionEvents then
				self._disconnectActionEvents()
				self._disconnectActionEvents = nil
			end

			self._disconnectAppHide()
			self._disconnectAppHide = nil
		end
	end

	return RoactNavigation.createAppContainer(extended)
end

local function UserAgreementsManager(): nil
	useUserAgreements()
	return nil
end

local v18

if SharedFlags.FFlagUseSignalsRoduxStore then
	v18 = require("@luauforge/bundled/dJo").createStore
else
	v18 = Rodux.Store.new
end

local extended = Roact.Component:extend("UniversalApp")

if not v10.GetFFlagInjectAnalyticsService() then
	RbxAnalyticsService = nil
end

local v20 = if v10.GetFFlagInjectAnalyticsService() then IXPService else nil
extended.defaultProps = {
	httpService = HttpService,
	rbxAnalyticsService = RbxAnalyticsService,
	ixpService = v20
}

function extended:init()
	LoggingProtocol.default:logEventOnce("universal_app_init_begin")

	self._pageObjectManager = module15.new()

	local v21 = {
		avatarEditorService = AvatarEditorService,
		pageObjectManager = self._pageObjectManager
	}

	local v23 = { if v10.FFlagLuaAppLaunchTrackThunks and discoveryAppLaunchTracker.isEnabled() and discoveryAppLaunchTracker.default then discoveryAppLaunchTracker.default.roduxTracker:makeThunkMiddleware(v21) else Rodux.makeThunkMiddleware(v21) }

	if not fFlagSignalsNavP2NavigationPrimitives then
		self._rnBypassActionSignal = selfViewVisibilityUpdatedSignal.new()
		table.insert(v23, (module58.middleware(function(p2)
			local navigationTarget = resolveNavigationTarget(p2)

			if navigationTarget then
				v10.trackStart("NavigateTo_" .. navigationTarget, true)
			end

			if v10.FFlagLuaAppHomePageLoadTracker and navigationTarget == "Home" then
				homePageLoadTracker.beginVisit()
			end

			self._rnBypassActionSignal:fire(p2)
		end)))
	end

	table.insert(v23, createPerformFetchMiddleware(v10.FIntLuaAppBatchFetchingStatusDelayMs / 1000))

	table.insert(v23, module40)
	table.insert(v23, require("@luauforge/bundled/iKd"))

	if module41 then
		table.insert(v23, require("@luauforge/bundled/iKn"))
	end

	table.insert(v23, require("@luauforge/bundled/iKp"))

	if fFlagUseSignalsForSquadExperienceInvite then
		table.insert(v23, require("@luauforge/bundled/iKr").SignalsSquadMiddleware)
	end

	local module69 = require("@luauforge/bundled/iKu")
	local module70 = require("@luauforge/bundled/iKv")
	table.insert(v23, module69.createSignalsMiddleware(module70))

	local v24 = module28(module27)
	local v25

	if discoveryAppLaunchTracker.isEnabled() and discoveryAppLaunchTracker.default then
		v25 = _G.__RODUX_STORE_DEV_TOOLS__ or discoveryAppLaunchTracker.default.roduxTracker
	else
		v25 = _G.__RODUX_STORE_DEV_TOOLS__
	end

	self._store = v18(module8, nil, v23, v24, v25)

	if module3 then
		self._callChatContext = {
			tryMuteExperienceVoice = function() end,
			onOpenChat = function(p2)
				self._store:dispatch(v8({ conversationId = p2 }, true))

				self._store:dispatch(v9(chatEntryPointNames.CallingPip))
			end
		}
	end

	local v26 = if not (SharedFlags.FFlagUseSignalsNavigation and not SharedFlags.FFlagSignalsNavProjected) then createAppContainer(module64) else nil
	self._appContainer = v26

	local v27 = if v10.GetFFlagInjectAnalyticsService() then module7.new(self.props.rbxAnalyticsService) else module7.new()
	self._analytics = v27

	self._systemInfo = systemInfoProtocol.default
	self._linking = linkingProtocol.default
	self._logging = LoggingProtocol.default
	self._game = gameProtocol.default
	self._permissions = permissionsProtocol.default
	self._prefetch = prefetchProtocol.default
	self._externalContentSharing = externalContentSharingProtocol.default
	self._localization = localization.new(LocalizationService.RobloxLocaleId)
	self._guiService = GuiService

	if v10.FFlagLuaAppUseAppHttpStore then
		self._appHttpStore = v11(
			self._store,
			requestInternalWrapper(self.props.httpService),
			self._guiService
		)
	end

	local v28 = if v10.FFlagUseSessionServiceWrapper then module45 else SessionService
	self._sessionService = v28
	self._startupMessage = StartupMessageService
	self._eventIngest = eventIngest.new(EventIngestService)
	self._appUpdate = appUpdateServiceWrapper.new(AppUpdateService)
	self._commonGameEvents = module55.get(SessionService, self._analytics, self._eventIngest)
	self._appStartupSequence = require("@luauforge/bundled/cIy").AppStartupSequence.default
	self._focusNavigationService = ReactFocusNavigation.FocusNavigationService.new(
		ReactFocusNavigation.EngineInterface.CoreGui,
		{
			shouldSuppressContainerRefocus = v10.FFlagFocusNavigationRefocusSuppression and function()
				return GamepadService.GamepadCursorEnabled
			end or nil
		}
	)

	pcall(function()
		self._appLifecycleObserverService = game:GetService("AppLifecycleObserverService")
	end)

	self.routeSignal = selfViewVisibilityUpdatedSignal.new()

	function self._updateRoute(p2)
		local legacyRouteFromRoactNavigationState = getLegacyRouteFromRoactNavigationState(p2)
		self.routeSignal:fire(legacyRouteFromRoactNavigationState)
	end

	function self._connectRouteSignal(p2)
		return self.routeSignal:connect(p2)
	end

	if v10.FFlagLuaAppNavTTIMeasurementV2 then
		local v29 = module66("UniversalApp")
		function self._onRoduxNavigationStateChange(p2, p3, p4)
			v10.markNavigationCommitted(p4)
			v29(p2, p3, p4)
		end
	end

	if SharedFlags.FFlagSignalsNavProjected then
		local v32 = if v10.FFlagLuaAppNavTTIMeasurementV2 then v10.markNavigationCommitted else nil
		self._navigationProjection = module65(v16, {
			onCommitted = v32,
			onStateChange = self._updateRoute
		})
	end

	self._handleSessionsUpdated = SharedFlags.FFlagEnableSplitPaneSessionL3 and function()
		v17.SplitL3SessionHelper.onSessionsUpdated()
	end or nil

	module23:connectToStore(self._store)

	self._appRequestService = module47(
		requestInternalWrapper(self.props.httpService),
		self._store,
		self._guiService
	)

	self._achievementManager = inAppAchievementManager.new(self._store)

	self._profilerContext = RoactUtils.Profiling.createReactProfilerContext()
	module13.createAppLaunchReactProfilerLogger(self._profilerContext, "home_page_interactive")

	module67()

	if v10.FFlagEnableReadAloudInUA then
		require("@luauforge/bundled/iKI").ConnectReadAloudToSettings()
	end

	LoggingProtocol.default:logEventOnce("universal_app_init_end")
end

function extended:appendRoactServiceProviders(list)
	local v21 = { class = roactServices.ServiceProvider, props = 0 }

	local v23 = {
		[module42] = self._analytics,
		[module43] = self._localization,
		[module44] = self._appRequestService
	}
	local v25 = if not getFFlagEnableUnifiedWebViews() then BrowserService else nil
	v23[appBrowserService] = v25
	v23[appNotificationService] = NotificationService
	v23[appGuiService] = self._guiService
	v23[appPinShortcutService] = v5
	v23[appSystemInfo] = self._systemInfo
	v23[appLinking] = self._linking
	v23[appLogging] = self._logging
	v23[appGame] = self._game
	v23[appPermissions] = self._permissions
	v23[appPrefetch] = self._prefetch
	v23[appRunService] = RunService
	v23[appContentProvider] = ContentProvider
	v23[appUserInputService] = UserInputService
	v23[appAppLifecycleObserverService] = self._appLifecycleObserverService
	v23[appSessionService] = self._sessionService
	v23[module46] = self._eventIngest
	v23[appUserGameSettings] = UserGameSettings
	v23[appUpdateService] = self._appUpdate
	v23[roactAnalyticsCommonGameEvents] = self._commonGameEvents
	v23[appStartupSequenceTag] = self._appStartupSequence
	v23[appStartupMessageService] = self._startupMessage
	v21.props = { services = v23 }
	table.insert(list, v21)
end

function extended:render()
	local appName = self.props.appName

	local v22 = {}

	table.insert(v22, {
		class = reactProfilerContext.Provider,
		props = { value = self._profilerContext }
	})

	table.insert(v22, {
		class = reactProfiler,
		props = { id = "UniversalApp" }
	})

	if SharedFlags.FFlagSignalsNavProjected then
		table.insert(v22, {
			class = self._appContainer,
			props = self._navigationProjection.containerProps
		})
	elseif SharedFlags.FFlagUseSignalsNavigation then
		table.insert(v22, {
			class = Navigation.SignalsNavigationContainer,
			props = { navigation = v16 }
		})
	else
		local v23 = { class = self._appContainer, props = 0 }

		local v25 = if v10.FFlagLuaAppNavTTIMeasurementV2 then self._onRoduxNavigationStateChange else module66("UniversalApp")
		v23.props = { onNavigationStateChange = v25 }
		table.insert(v22, v23)
	end

	local v23 = { class = RoactAppExperiment.Provider, props = 0 }

	local v25 = if v10.GetFFlagInjectAnalyticsService() then self.props.ixpService else IXPService
	v23.props = { value = v25 }
	table.insert(v22, v23)

	table.insert(v22, {
		class = RoactRodux.StoreProvider,
		props = { store = self._store }
	})

	local v26 = { class = roactAppPolicy.Provider, props = 0 }

	local v33 = if not v10.FFlagShareTargetGameCleanup then shareTargetGamePolicies else nil
	local v27 = {
		policy = {
			appFeaturePolicies,
			chatPolicies,
			avatarPolicies,
			sharePolicies,
			v33
		},
		policyData = 0
	}

	local v34 = if v10.GetFFlagInjectAnalyticsService() then self.props.policyData else nil
	v27.policyData = v34
	v26.props = v27
	table.insert(v22, v26)

	self:appendRoactServiceProviders(v22)

	table.insert(v22, {
		class = module10,
		props = {
			style = { themeName = "dark", fontName = "gotham" }
		}
	})

	if v10.FFlagLuaAppDesignFoundationsBridge then
		table.insert(v22, { class = module11 })
	end

	table.insert(v22, {
		class = designTokenProvider,
		props = { tokenMappers = module31 }
	})

	table.insert(v22, { class = module32 })

	table.insert(v22, {
		class = module33,
		props = { theme = module34, themeName = "dark" }
	})

	table.insert(v22, {
		class = LocalizationProvider,
		props = { localization = self._localization }
	})

	table.insert(v22, {
		class = ReactFocusNavigation.FocusNavigationContext.Provider,
		props = { value = self._focusNavigationService }
	})

	table.insert(v22, { class = provider })

	if SharedFlags.FFlagEnableSplitPane then
		local v35 = { class = require("@luauforge/bundled/iLa"), props = 0 }

		local v37 = if SharedFlags.FFlagEnableSplitPaneSessionL3 then self._connectRouteSignal else nil
		v35.props = { connectRouteSignal = v37 }
		table.insert(v22, v35)
	end

	table.insert(v22, { class = v14.AvatarSceneInteractionProvider })

	table.insert(v22, { class = v14.BodyDataProvider })

	table.insert(v22, { class = v14.AdjustmentDataProvider })

	table.insert(v22, { class = v14.AppliedDescriptionProvider })

	table.insert(v22, { class = v14.AvatarSaveContextProvider })

	table.insert(v22, { class = module48.Provider })

	table.insert(v22, {
		class = module49.Provider,
		props = { pageObjectManager = self._pageObjectManager }
	})

	table.insert(v22, {
		class = apolloProvider,
		props = { client = module63 }
	})

	table.insert(v22, { class = appInteractionFeedbackProvider })

	table.insert(v22, { class = feedbackManagerInjectionContextProvider })

	table.insert(v22, { class = Responsive.ResponsiveProvider })

	if v10.GetFFlagIsSquadEnabled() then
		table.insert(v22, {
			class = squadExternalContractProvider,
			props = {
				contract = module38,
				squadLocation = squadLocationEnum.UniversalApp
			}
		})
	end

	if module3 then
		table.insert(v22, {
			class = v7.Context.Provider,
			props = { value = self._callChatContext }
		})
	end

	table.insert(v22, { class = module36 })

	local modules = {}

	table.insert(modules, module57)

	table.insert(modules, module51)

	if v10.GetFFlagEnableAndroidWidgetsLuaIXP() then
		table.insert(modules, module52)
	end

	if v10.GetFFlagEnableIOSUIRefactorLuaIXP() then
		table.insert(modules, module53)
	end

	if v10.GetFFlagEnableIosAuthServiceLuaIXP() then
		table.insert(modules, module54)
	end

	local children = {
		EventReceivers = Roact.createElement(module35),
		MemStorageSubscribers = next(modules) and Roact.createElement(module17, {
			receiverComponents = modules
		}) or nil,
		LocalPlayerManager = Roact.createElement(module18),
		ViewportManager = Roact.createElement(module19),
		FrameRateManager = Roact.createElement(module20),
		LocaleManager = Roact.createElement(module21, {
			localization = self._localization
		}),
		EventStreamUpdater = Roact.createElement(module14, { releasePeriod = fVariable }),
		LocalStorageListener = Roact.createElement(module22),
		MutedErrorReporter = Roact.createElement(module16, { appName = appName }),
		BacktraceReporterAdaptor = Roact.createElement(module37),
		SessionManager = 0,
		RoRumRouteTracker = 0,
		UserHeartbeatsManager = 0,
		SiteAlertManager = 0,
		AppBackgroundSoundManager = 0,
		AppUpdateManager = 0,
		UserAgreementsManager = 0,
		AppReadyHandler = 0,
		RnBypassAdapter = 0,
		AppChatToastManagerUA = 0,
		AppFriendsCallingCallPip = 0,
		AppConfigurer = 0,
		StartupMessageContainer = 0,
		BugReporterEventReceiver = 0,
		SocialGraphSyncManager = 0,
		MouseCursorHandler = 0,
		AppGamepadDisconnectHandler = 0,
		PostAppInteractiveLoader = 0,
		PopLatencyOverlay = 0
	}
	local createElement = Roact.createElement
	local v36 = {
		connectRouteSignal = self._connectRouteSignal,
		onSessionsUpdated = self._handleSessionsUpdated,
		getL2Exclusions = 0
	}
	local v37 = if SharedFlags.FFlagEnableSplitPaneSessionL3 then v17.SplitL3SessionHelper.createGetL2Exclusions(module64.router) else nil
	v36.getL2Exclusions = v37
	children.SessionManager = createElement(module24, v36)

	local v38 = if v10.FFlagLuaAppEnableRoRumRouteTracker then Roact.createElement(module25) else nil
	children.RoRumRouteTracker = v38

	children.UserHeartbeatsManager = Roact.createElement(module26)
	children.SiteAlertManager = Roact.createElement(module29)
	local v39 = if module60() then Roact.createElement(module56) else nil
	children.AppBackgroundSoundManager = v39

	children.AppUpdateManager = Roact.createElement(module50)

	local v40 = if not (fFlagEnablePioneerPostAuthGameJoin and isPioneerLaunch()) then Roact.createElement(UserAgreementsManager) else nil
	children.UserAgreementsManager = v40

	children.AppReadyHandler = Roact.createElement(appReadyHandler)

	local v41 = if not fFlagSignalsNavP2NavigationPrimitives then Roact.createElement(rnBypassAdapter, {
		rnBypassActionSignal = self._rnBypassActionSignal,
		ApplyRoactNavigationHistory = module59,
		updateRoute = self._updateRoute
	}) else nil
	children.RnBypassAdapter = v41

	children.AppChatToastManagerUA = Roact.createElement(module39)

	local v42 = if v6 then Roact.createElement(v6) else nil
	children.AppFriendsCallingCallPip = v42

	children.AppConfigurer = Roact.createElement(module9, { store = self._store })

	children.StartupMessageContainer = Roact.createElement(startupMessageContainer)
	local v43 = if v10.GetFFlagEnableInAppBugReporting() then Roact.createElement(bugReporterEventReceiver) else nil
	children.BugReporterEventReceiver = v43

	children.SocialGraphSyncManager = Roact.createElement(socialGraphSyncManager)
	children.MouseCursorHandler = Roact.createElement(module61)
	children.AppGamepadDisconnectHandler = Roact.createElement(appGamepadDisconnectHandler)
	children.PostAppInteractiveLoader = Roact.createElement(module62)
	local v44

	if SharedFlags.FFlagEnablePopLatencyOverlay then
		v44 = Roact.createElement(module2.default)
	elseif v10.FFlagDebugEnablePopLatencyOverlayForAdmins then
		v44 = Roact.createElement(module2.adminOnly)
	end

	children.PopLatencyOverlay = v44

	return Roact.createElement(providerContainer, { providers = v22 }, {
		CursorProvider = Roact.createElement(selectionCursorProvider, {}, {
			NewCursorProvider = Roact.createElement(cursorProvider, {}, children)
		})
	})
end

function extended.didMount(p2)
	if v10.FFlagLuaAppRootUnmountQuitTiming then
		pcall(function()
			require("@luauforge/bundled/iLd").reportPreviousUnmount()
		end)
	end
end

function extended:willUnmount()
	if v10.FFlagLuaAppRootUnmountQuitTiming then
		pcall(function()
			require("@luauforge/bundled/iLd").recordUnmount()
		end)
	end

	if SharedFlags.FFlagSignalsNavDeferProjection then
		self._navigationProjection.invalidate()
	end

	if v10.FFlagLuaAppReactTreeUnmountCounter then
		LoggingProtocol.default:logRobloxTelemetryCounter(v13, 1)
	end

	if v10.FFlagLuaAppUseAppHttpStore then
		v12.Instance._dispose()
	end
end

return extended
