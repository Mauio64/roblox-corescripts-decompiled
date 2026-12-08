local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local RoactNavigation = require(CorePackages.Packages.RoactNavigation)
local universalAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").UniversalAppPolicy
local withStyle = UIBlox.Style.withStyle
local contexts = require("@luauforge/bundled/euh").Analytics.Enums.Contexts
local Cryo = require(CorePackages.Packages.Cryo)

local module = require("@luauforge/bundled/dPm")
local module2 = require("@luauforge/bundled/dKF")
local module3 = require("@luauforge/bundled/eAz")
local module4 = require("@luauforge/deferred/hDh")
local logger = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChatNetworking/Loggers").Logger
local module5 = require("@luauforge/deferred/hDi")
local robloxEventReceiver = require("@luauforge/bundled/eAq").RobloxEventReceiver
local module6 = require("@luauforge/deferred/gYQ")

local squadAppChatEventReceiver = require("@luauforge/deferred/hDj").SquadAppChatEventReceiver

local module7 = require("@luauforge/bundled/fMG")
local LuaSocialLibrariesDeps = require(CorePackages.Packages.LuaSocialLibrariesDeps)
local llama = LuaSocialLibrariesDeps.llama
local module8 = require("@luauforge/deferred/hEi")

local module9 = require("@luauforge/deferred/hEj")
local module10 = require("@luauforge/bundled/eui")

local selfViewVisibilityUpdatedSignal = require("@game/CoreGui/RobloxGui/Modules/SelfView/selfViewVisibilityUpdatedSignal")
local getDefaultQualityLevel = require("@game/CorePackages/Workspace/Packages/AppCommonLib").GetDefaultQualityLevel
local androidBackButtonConnection = require("@luauforge/deferred/hEO").AndroidBackButtonConnection

local enumScreens = require("@luauforge/deferred/hEO").EnumScreens
local module12 = require("@luauforge/deferred/hFX")
local context = require("@luauforge/deferred/hFZ").Context
local memoize = require("@game/CorePackages/Workspace/Packages/AppCommonLib").memoize

local module13 = require("@luauforge/deferred/eyO")

local module14 = require("@luauforge/bundled/hGd")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local getFFlagLuafiedReportEntryPoints = SharedFlags.GetFFlagLuafiedReportEntryPoints
local fFlagSignalsNavP3Final = SharedFlags.FFlagSignalsNavP3Final

local module16 = require("@luauforge/deferred/hGe")

local Container = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ExternalNavigationHandler/Container")

local module18 = require("@luauforge/bundled/eAF")
local module19 = require("@luauforge/bundled/euf")
local roactAnalyticsCommonGameEvents = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").RoactAnalyticsCommonGameEvents

local module20 = require("@luauforge/bundled/dZQ")
local module21 = require("@luauforge/bundled/eAc")
local searchTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").SearchTypes

local module22 = require("@luauforge/bundled/dZW")
local module23 = require("@luauforge/bundled/dQB")
local fFlagCentralOverlayExcludeDeviceSafePadding = SharedFlags.FFlagCentralOverlayExcludeDeviceSafePadding
local defineFastFlag = game:DefineFastFlag("ChatCountSystemBarsOnce", false)
local useNavBarPlacement = module22.useNavBarPlacement
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").useAppPolicy

local convertUniverseIdToString = SharedFlags.ConvertUniverseIdToString

local communityListRouting = require("@luauforge/bundled/dQH").CommunityListRouting

local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local appUserLayers = require("@luauforge/bundled/ehn").AppUserLayers

local module24 = require("@luauforge/bundled/iab")
local default = require("@luauforge/bundled/ciK").PermissionsProtocol.default
local default2 = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol").default
local defineFastFlag2 = game:DefineFastFlag("SocialTabShouldRequestPushPermissions", false)
local getFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled

local getFFlagEnablePushNotificationsUpsellModal = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnablePushNotificationsUpsellModal
local defineFastFlag3 = game:DefineFastFlag("PushUpsellExposureLogFix", false)

local getFStringPushUpsellVariantName = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFStringPushUpsellVariantName
local fFlagSquadAppChatRTNFix = SharedFlags.FFlagSquadAppChatRTNFix
local fFlagEnableArgus = SharedFlags.FFlagEnableArgus
local fFlagAppChatMomentShareCardNavigation = SharedFlags.FFlagAppChatMomentShareCardNavigation
local fFlagEnableStickyShortcutBarOnAllPlatforms = SharedFlags.FFlagEnableStickyShortcutBarOnAllPlatforms
local fFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled
local getShortcutBarStatusStore

if fFlagEnableStickyShortcutBarOnAllPlatforms then
	getShortcutBarStatusStore = require("@luauforge/bundled/eAt").GetShortcutBarStatusStore
else
	getShortcutBarStatusStore = nil
end

local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local extended = Roact.PureComponent:extend("SocialTabUniversalAppWrapper")

extended.defaultProps = {
	renderSocialTab = function()
		return Roact.createElement(module12)
	end,
	renderRoactChat = function()
		return context.with(function(p2)
			return p2.wasEverVisible and Roact.createElement(module16, p2) or nil
		end)
	end,
	renderChatPushUpsellPrompts = fFlagChatPushUpsellPromptsEnabled and function()
		return Roact.createElement(require("@luauforge/bundled/fQe").ChatPromptsHandler)
	end or nil,
	runService = RunService
}

function extended:init()
	self.state = {
		wasChatEverTapped = self.props.isVisible,
		externalNavigationByScreen = {}
	}

	self.chatToastRef = Roact.createRef()

	self.androidBackButtonConnection = androidBackButtonConnection(self.props.guiService, module7)

	self.androidBackButtonConnectionSocialTab = androidBackButtonConnection(self.props.guiService, module7)

	self._rnBypassActionSignal = selfViewVisibilityUpdatedSignal.new()

	self._rnBypassActionSignalSocialTab = selfViewVisibilityUpdatedSignal.new()

	self.backButtonEnabled = false

	self._performanceTesting = module5
	self._robloxEventReceiver = robloxEventReceiver.new(self.props.notificationService)

	function self.renderOnLoaded()
		if self.state.wasChatEverTapped then
			return Roact.createFragment({
				screen = self.props.renderSocialTab(),
				externalNavigation = Roact.createElement(Container, {
					navigationByScreen = self.state.externalNavigationByScreen
				})
			})
		end

		return nil
	end

	function self.setBackButtonEnabled(backButtonEnabled)
		self.backButtonEnabled = backButtonEnabled
	end

	function self.setTabBarVisibleFromChat(p2)
		local v5 = self.props.shouldSystemBarUsuallyBePresent and true or p2
		self.props.setTabBarVisibleFromChat(v5)
	end

	function self.setActiveConversationId(p2)
		logger:debug("{} setting activeConversationId as {}", "SocialTabUniversalAppWrapper", p2)
		self:setState({
			activeConversationId = p2 or Roact.None
		})
	end

	function self.getActiveConversationId()
		return self.state.activeConversationId
	end

	function self.initRoactChatNavigation()
		self._rnBypassActionSignalSocialTab:fire(RoactNavigation.Actions.navigate({
			routeName = enumScreens.RoactChat
		}))
	end

	function self.updateExternalNavigationForScreen(p2, p3)
		self:setState(function(p4, p5)
			if p2 then
				return {
					externalNavigationByScreen = llama.Dictionary.join(p4.externalNavigationByScreen, {
						[p3] = p2
					})
				}
			end

			local copy = llama.Dictionary.copy(p4.externalNavigationByScreen)
			copy[p3] = nil
			return { externalNavigationByScreen = copy }
		end)
	end

	function self.navigateDownToNotifications(p2)
		local v5 = p2 or false

		self.props.navigateDownToNotifications(function()
			if v5 then
				self.setTabBarVisibleFromChat(true)
			end
		end)
	end

	function self.navigateToCoHubAddConnections()
		self.props.navigation.navigate(module.CoHubAddConnections)
	end

	function self.openProfileWebView(p2)
		self.props.navigateDownToViewUserProfile(p2, function()
			if self.props.wideMode then
				self.setTabBarVisibleFromChat(self.props.wideMode)
			end
		end)
	end

	function self.openProfilePeekView(p2, p3)
		self.props.openProfilePeekView(p2, {
			onClose = function()
				if self.state.getIsTabBarEnabled then
					self.setTabBarVisibleFromChat(self.state.getIsTabBarEnabled())
				end

				if p3 and p3.onClose then
					p3.onClose()
				end
			end,
			onOpen = function()
				self.setTabBarVisibleFromChat(false)

				if p3 and p3.onOpen then
					p3.onOpen()
				end
			end,
			resetPeekView = true
		})
	end

	function self.navigateDownToReportAbuse(p2, p3)
		if self.props.useLuafiedReportFlow then
			self.props.openReportDialog(p2, p3)
		else
			self.props.navigateDownToReportAbuse(p2, p3)
		end
	end

	function self.navigateDownToPrivacySettings()
		self.props.navigateDownToPrivacySettings()
	end

	function self.navigateDownToGroups()
		local function fn()
			self.setTabBarVisibleFromChat(true)
		end

		if communityListRouting.getShouldUseLuaCommunityList() then
			self.props.openGroupsListPage(fn)
		else
			self.props.navigateDownToGroups(fn)
		end
	end

	function self.navigateDownToAddFriends()
		self.props.navigateDownToAddFriends(function()
			self.setTabBarVisibleFromChat(true)
		end)
	end

	function self.navigateToHomePage()
		self.props.navigation.navigate(module.Home)
	end

	function self.FriendFinder()
		self.props.navigateDownToFriendFinder(function()
			self.setTabBarVisibleFromChat(true)
		end)
	end

	function self.AddFriendsAccountProvider(p2)
		self.props.navigateDownToAddFriendsAccountProvider(p2)
	end

	function self.setIsTabBarEnabled(p2)
		self:setState({ getIsTabBarEnabled = p2 })
	end

	function self.openUserContextualMenu(p2)
		local onClose = p2.onClose

		local joined = llama.Dictionary.join(p2, {
			onCloseGameDetails = function()
				self.setTabBarVisibleFromChat(true)
			end,
			onClose = function()
				if onClose then
					onClose()
				end
			end,
			onCloseProfileWebview = function()
				self.setTabBarVisibleFromChat(true)
			end,
			user = module8(p2.user)
		})

		self.props.openContextualMenu(joined)
	end

	function self.navigateToUserInfo(p2, data)
		if not data then
			self.openProfileWebView(p2)
			return
		end

		local contextualMenuProps = data.contextualMenuProps or {}

		if data.contextualMenuProps then
			contextualMenuProps = llama.Dictionary.join(contextualMenuProps, {
				onCloseGameDetails = function()
					self.setTabBarVisibleFromChat(true)
				end,
				onClose = function()
					if data.contextualMenuProps.onClose then
						data.contextualMenuProps.onClose()
					end
				end,
				onCloseProfileWebview = function()
					self.setTabBarVisibleFromChat(true)
				end,
				user = module8(data.contextualMenuProps.user)
			})
		end

		local joined = llama.Dictionary.join(data.profilePeekViewProps or {}, {
			resetPeekView = true,
			onClose = function()
				if self.state.getIsTabBarEnabled then
					self.setTabBarVisibleFromChat(self.state.getIsTabBarEnabled())
				end

				if data.profilePeekViewProps and data.profilePeekViewProps.onClose then
					data.profilePeekViewProps.onClose()
				end
			end,
			onOpen = function()
				self.setTabBarVisibleFromChat(false)

				if data.profilePeekViewProps and data.profilePeekViewProps.onOpen then
					data.profilePeekViewProps.onOpen()
				end
			end,
			source = data.source
		})

		self.props.navigateToUserInfo(p2, {
			contextualMenuProps = contextualMenuProps,
			profilePeekViewProps = joined,
			openJoinable = data.openJoinable,
			entryPoint = data.entryPoint
		})
	end

	function self.navigateDownToMomentsImmersive(p2, p3)
		local getMomentsCapabilities = require("@luauforge/bundled/fYm").Stores.GetMomentsCapabilities

		if fFlagEnableArgus and getMomentsCapabilities(false).getHasMomentsAccess(false) then
			self.props.navigateDownToMomentsImmersive(p2, p3)
		end
	end

	local v5 = {
		[enumScreens.GameDetail] = self.props.navigateToGameDetails,
		[enumScreens.ViewUserProfile] = self.navigateToUserInfo,
		[enumScreens.Notifications] = self.navigateDownToNotifications,
		[enumScreens.LearnMore] = self.props.openLearnMoreLink,
		[enumScreens.ReportAbuse] = self.navigateDownToReportAbuse,
		[enumScreens.PrivacySettings] = self.navigateDownToPrivacySettings
	}
	local momentsImmersive = enumScreens.MomentsImmersive
	local v6 = if fFlagAppChatMomentShareCardNavigation and fFlagEnableArgus then self.navigateDownToMomentsImmersive else nil
	v5[momentsImmersive] = v6

	v5[enumScreens.CoHubAddConnections] = self.navigateToCoHubAddConnections

	v5[enumScreens.AddFriends] = self.navigateDownToAddFriends
	v5[enumScreens.Groups] = self.navigateDownToGroups
	v5[enumScreens.FriendFinder] = self.FriendFinder
	v5[enumScreens.AddFriendsAccountProvider] = self.AddFriendsAccountProvider

	v5[enumScreens.ViewUser] = self.openUserContextualMenu

	v5[enumScreens.VerifiedBadgeModal] = self.props.openVerifiedBadgeModal
	v5[enumScreens.DiscoverabilityModal] = self.props.openDiscoverabilityModal

	v5[enumScreens.ProfileQRCode] = function()
		self.props.navigateTo3DQRCodePage({ source = contexts.AddFriends })
	end
	v5[enumScreens.SearchPage] = function()
		self.props.navigation.navigate(module.SearchPage, {
			defaultSearchType = searchTypes.Players
		})
	end
	v5[enumScreens.AmpWizardContainer] = self.props.openAmpWizardContainer

	local home = enumScreens.Home
	local v7 = if getFFlagIsSquadEnabled() then self.navigateToHomePage else nil
	v5[home] = v7
	self.navigateToLuaAppPages = v5

	self.luaAppPages = { playerSearchPage = module13 }

	local renderSteppedConnection = nil
	renderSteppedConnection = RunService.RenderStepped:Connect(function()
		if renderSteppedConnection then
			renderSteppedConnection:Disconnect()
		end

		local settings_2 = settings()
		settings_2.Rendering.QualityLevel = getDefaultQualityLevel()
	end)

	function self.onBackButtonPressed()
		if self.props.canGoBack then
			self.props.navigateBack()
		elseif self.backButtonEnabled then
			self._rnBypassActionSignal:fire(RoactNavigation.Actions.back())
		else
			self.androidBackButtonConnection.showExitDialog()
		end
	end

	self._navigatingFromSocialTabEvent = nil

	function self.setNavigatingFromSocialTabEvent(p2)
		self._navigatingFromSocialTabEvent = {
			startTime = os.clock(),
			startPage = enumScreens.SocialTab,
			endPage = p2
		}
	end

	function self.getNavigatingFromSocialTabEvent()
		return self._navigatingFromSocialTabEvent
	end

	if defineFastFlag2 then
		local notificationsCanReceivePush = self.props.shouldShowPushUpsell
			and self.props.notificationsCanReceivePush

		if getFFlagEnablePushNotificationsUpsellModal and notificationsCanReceivePush then
			if self.props.pushUpsellVariant ~= nil then
				local v8

				if defineFastFlag3 then
					v8 = self.props.pushUpsellVariant == 0
				else
					v8 = self.props.pushUpsellVariant > -1
				end

				if v8 then
					local pushUpsellEventConfig = module14.PushUpsellEventConfig
					local modalEventConstants = module14.ModalEventConstants

					default2:logRobloxTelemetryEvent(pushUpsellEventConfig, {}, {
						[modalEventConstants.ActionType] = modalEventConstants.ShouldRequest,
						[modalEventConstants.EntryPoint] = module.Chat
					})
				end

				if self.props.pushUpsellVariant <= 0 then
					default:requestPermissions({ default.Permissions.POST_NOTIFICATIONS })
				end
			end
		elseif notificationsCanReceivePush then
			default:requestPermissions({ default.Permissions.POST_NOTIFICATIONS })
		end
	end

	self.generateContext = memoize(function(p2, p3, p4, p5, p6, p7, p8, isLuaProfilePageEnabled, luaAddFriendsPageEnabled, androidBackButtonHandlerDisabled, getAndroidBackButtonHandlerDisabled)
		local v8 = {}
		v8.wasEverVisible = self.state.wasEverVisible
		v8.localUserId = p3
		v8.isVisible = p2
		v8.pageType = p6
		v8.parameters = p7
		v8.navigationProps = p4
		v8.logger = logger
		v8.navigateToLuaAppPages = self.navigateToLuaAppPages
		v8.rnBypassActionSignal = self._rnBypassActionSignal
		v8.rnBypassActionSignalSocialTab = self._rnBypassActionSignalSocialTab

		v8.getActiveConversationId = self.getActiveConversationId
		v8.setActiveConversationId = self.setActiveConversationId
		v8.setBackButtonEnabled = self.setBackButtonEnabled
		v8.setTabBarVisible = self.setTabBarVisibleFromChat
		v8.luaAppPages = self.luaAppPages
		v8.wideMode = p8
		v8.notificationCount = p5
		v8.robloxEventReceiver = self._robloxEventReceiver
		v8.userInputService = UserInputService
		v8.roactChatEntryPoint = module16
		v8.androidBackButtonConnection = self.androidBackButtonConnectionSocialTab
		v8.signal = selfViewVisibilityUpdatedSignal

		if not fFlagSignalsNavP3Final then
			getAndroidBackButtonHandlerDisabled = nil
		end

		v8.getAndroidBackButtonHandlerDisabled = getAndroidBackButtonHandlerDisabled

		if fFlagSignalsNavP3Final then
			androidBackButtonHandlerDisabled = nil
		end

		v8.androidBackButtonHandlerDisabled = androidBackButtonHandlerDisabled

		v8.setIsTabBarEnabled = isLuaProfilePageEnabled and self.setIsTabBarEnabled or nil
		v8.isLuaProfilePageEnabled = isLuaProfilePageEnabled

		v8.useRoactService = module18
		v8.roactAnalytics = module19
		v8.roactAnalyticsCommonGameEvents = roactAnalyticsCommonGameEvents

		v8.joinGame = module3
		v8.openGameDetails = module20
		v8.navigateDown = module21

		v8.presenceType = module2.PresenceType
		v8.appPage = module

		v8.convertUniverseIdToString = convertUniverseIdToString

		v8.setNavigatingFromSocialTabEvent = self.setNavigatingFromSocialTabEvent
		v8.getNavigatingFromSocialTabEvent = self.getNavigatingFromSocialTabEvent
		v8.luaAddFriendsPageEnabled = luaAddFriendsPageEnabled
		v8.setAppLoaded = module6
		v8.fetchUnreadConversationCount = self.props.fetchUnreadConversationCount
		v8.notificationService = self.props.notificationService
		v8.config = module4
		v8.performanceTesting = module5
		v8.notificationType = module7
		v8.diagService = self.props.roactAnalytics.Diag
		v8.eventIngestService = self.props.eventIngestService
		v8.openProfilePeekView = self.props.openProfilePeekView
		v8.closeCentralOverlay = self.props.closeCentralOverlay
		v8.openLearnMoreLink = self.props.openLearnMoreLink
		v8.showToast = self.props.showToast
		v8.updateExternalNavigationForScreen = self.updateExternalNavigationForScreen
		v8.initialRouteName = self.props.initialRouteName
		v8.openPlayerContextualMenu = self.props.openPlayerContextualMenu

		local v9 = if fFlagChatPushUpsellPromptsEnabled then self.props.renderChatPushUpsellPrompts else nil
		v8.renderChatLandingPrompts = v9
		return v8
	end)
end

function extended:render()
	return withStyle(function(p2)
		local initRoactChatNavigation = self.initRoactChatNavigation
		local createElement = Roact.createElement
		local provider = context.Provider
		local generateContext = self.generateContext
		local isVisible = self.props.isVisible
		local localUserId = self.props.localUserId
		local navigationProps = self.props.navigationProps
		local notificationCount = self.props.notificationCount
		local pageType = self.props.pageType
		local parameters = self.props.parameters
		local wideMode = self.props.wideMode

		local luaAddFriendsPageEnabled = self.props.luaAddFriendsPageEnabled
		local androidBackButtonHandlerDisabled = self.props.androidBackButtonHandlerDisabled
		local v7 = if fFlagSignalsNavP3Final then self.props.getAndroidBackButtonHandlerDisabled else nil
		local v5 = {
			value = generateContext(
				isVisible,
				localUserId,
				navigationProps,
				notificationCount,
				pageType,
				parameters,
				wideMode,
				true,
				luaAddFriendsPageEnabled,
				androidBackButtonHandlerDisabled,
				v7
			)
		}

		local createElement2 = Roact.createElement
		local v10 = {
			BorderSizePixel = 0,
			BackgroundColor3 = self.props.BackgroundColor,
			BackgroundTransparency = self.props.BackgroundTransparency,
			useFullScalePage = self.props.useFullScalePage,
			includeStatusBar = true,
			countSystemBarsOnce = defineFastFlag and true or nil,
			includeBottomBar = not (fFlagCentralOverlayExcludeDeviceSafePadding and SharedFlags.FFlagExtendScrollingFramesBySafeInsets and module22.getScrollAwayEnabled() and module23[module.Chat].enableScrollAway) and self.props.navBarPlacement == module22.Placement.Bottom and self.props.bottomBarVisible ~= false
		}
		local v12 = {
			ChatEventReceiver = Roact.createElement(module9, {
				robloxEventReceiver = self._robloxEventReceiver,
				rnBypassActionSignal = self._rnBypassActionSignal,
				initRoactChatNavigation = initRoactChatNavigation,
				activeConversationId = self.state.activeConversationId
			}),
			SocialTab = self.renderOnLoaded(),
			SquadAppChatEventReceiver = 0
		}

		local v13 = if fFlagSquadAppChatRTNFix then Roact.createElement(squadAppChatEventReceiver) else nil
		v12.SquadAppChatEventReceiver = v13
		return createElement(provider, v5, {
			SocialTab = createElement2(module10, v10, v12)
		})
	end)
end

function extended.didMount(p2)
	logger:info("Initializing SocialTabUniversalAppWrapper")
end

function extended:didUpdate(p2, p3)
	if p2.isVisible ~= self.props.isVisible then
		self.androidBackButtonConnection.disconnect()

		if p2.isVisible then
			self._performanceTesting:Stop()
			self.props.setThrottleFramerateEnabled(false)
		else
			self._performanceTesting:Initialize()
			self.props.setThrottleFramerateEnabled(module4.General.PerformanceTestingMode == Enum.VirtualInputMode.None)
		end
	end
end

function extended.getDerivedStateFromProps(p2, p3)
	local v5 = p2.isVisible and true or nil

	return {
		wasChatEverTapped = p3.wasChatEverTapped == false and p2.isVisible == true or nil,
		wasEverVisible = v5
	}
end

function extended.willUnmount(p2)
	p2.androidBackButtonConnection.disconnect()
end

local v5 = module24((universalAppPolicy.connect(function(data)
	local v6 = {
		isContactImporterPolicyEnabled = data.getContactImporterEnabled(),
		shouldSystemBarUsuallyBePresent = data.getShouldSystemBarUsuallyBePresent(),
		useLuafiedReportFlow = 0,
		shouldShowPushUpsell = 0,
		notificationsCanReceivePush = 0
	}
	local v7 = if getFFlagLuafiedReportEntryPoints() then data.getUseLuafiedReportFlow() else nil
	v6.useLuafiedReportFlow = v7
	v6.shouldShowPushUpsell = data.getPushNotificationsUpsell()
	v6.notificationsCanReceivePush = data.getNotificationsCanReceivePush()
	return v6
end)(extended)))

local v6 = RoactAppExperiment.connectUserLayer(
	{ appUserLayers.SocialFriendsLayer, appUserLayers.PushNotificationPrompt },
	function(p2, p3)
		local v7 = p2[appUserLayers.SocialFriendsLayer] or {}
		local v8 = p2[appUserLayers.PushNotificationPrompt] or {}
		local fStringPushUpsellVariantName = getFStringPushUpsellVariantName()
		return {
			luaAddFriendsPageEnabled = v7.show_lua_add_friends_page == "True",
			pushUpsellVariant = getFFlagEnablePushNotificationsUpsellModal() and (v8[fStringPushUpsellVariantName] or -1) or nil
		}
	end
)(v5)

local function SocialTabUniversalAppWrapperContainer(p2)
	local v7 = useNavBarPlacement()

	local v8 = useAppPolicy(function(p3)
		return p3.getStickyShortcutBarEnabled()
	end)
	local v9

	if fFlagEnableStickyShortcutBarOnAllPlatforms then
		v9 = useSignalState(getShortcutBarStatusStore(false).getShortcutBarVisible)
	end

	local createElement = Roact.createElement

	local join = Cryo.Dictionary.join

	if fFlagEnableStickyShortcutBarOnAllPlatforms then
		v8 = v8 or v9
	end

	return createElement(v6, join(p2, { navBarPlacement = v7, useFullScalePage = v8 }))
end

return SocialTabUniversalAppWrapperContainer
