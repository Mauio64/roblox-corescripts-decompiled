local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")

local Cryo = require(CorePackages.Packages.Cryo)
local tutils = require(CorePackages.Packages.tutils)
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local module = require("@luauforge/bundled/eAp")
local roactServices = require("@game/CorePackages/Workspace/Packages/RoactServices").RoactServices
local module2 = require("@luauforge/bundled/dJH")
local module3 = require("@luauforge/bundled/ezv")
local roactAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").RoactAppPolicy
local withStyle = UIBlox.Core.Style.withStyle
local RoactNavigation = require(CorePackages.Packages.RoactNavigation)
local module4 = require("@luauforge/bundled/eAm")
local focusNavigableSurfaceWrapper = module4.FocusNavigableSurfaceWrapper
local focusNavigableSurfaceIdentifierEnum = module4.FocusNavigableSurfaceIdentifierEnum
local NavigationRodux = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux")
local selectors = NavigationRodux.Selectors
local getLegacyHistoryFromRoactNavigationState = NavigationRodux.Utils.getLegacyHistoryFromRoactNavigationState
local Foundation = require(CorePackages.Packages.Foundation)
local useOverlay = Foundation.Hooks.useOverlay
local getTokens = Foundation.Utility.getTokens
local appearanceContext = require("@game/CorePackages/Workspace/Packages/Style").AppearanceContext

local logger = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChatNetworking/Loggers").Logger
local module6 = require("@luauforge/bundled/ipN")
local module7 = require("@luauforge/bundled/ipQ")
local module8 = require("@luauforge/bundled/iuJ")
local module9 = require("@luauforge/bundled/iuK")
local module10 = require("@luauforge/bundled/ivj")
local badgeVariant = UIBlox.App.Indicator.Enum.BadgeVariant
local appNotificationService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppNotificationService

local appAppLifecycleObserverService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppAppLifecycleObserverService
local appLogging = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppLogging
local module11 = require("@luauforge/bundled/eyY")
local module12 = require("@luauforge/bundled/ivn")
local module13 = require("@luauforge/bundled/euf")
local module14 = require("@luauforge/bundled/ivo")
local module15 = require("@luauforge/bundled/ivp")
local module16 = require("@luauforge/bundled/gvA")
local module17 = require("@luauforge/bundled/dQC")
local module18 = require("@luauforge/bundled/dPm")
local module19 = require("@luauforge/bundled/ivq")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagUseSignalsForAuthenticationStatus = SharedFlags.FFlagUseSignalsForAuthenticationStatus

local getFFlagAccountSettingsEntryPointsXRLeaveConfirmation = SharedFlags.GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation
local getAuthenticationStatusStore

if fFlagUseSignalsForAuthenticationStatus then
	getAuthenticationStatusStore = require("@luauforge/bundled/gvy").GetAuthenticationStatusStore
else
	getAuthenticationStatusStore = nil
end

local fFlagUseSignalsForDeviceOrientation = SharedFlags.FFlagUseSignalsForDeviceOrientation
local getDeviceOrientationStore

if fFlagUseSignalsForDeviceOrientation then
	getDeviceOrientationStore = require("@luauforge/bundled/iri").GetDeviceOrientationStore
else
	getDeviceOrientationStore = nil
end

local module21 = require("@luauforge/bundled/fXt")
local module22 = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/Components/FullscreenTitleBar")
local module23 = require("@luauforge/bundled/dPs")
local memo = React.memo(module23)
local module24 = require("@luauforge/bundled/fVl")
local vrReadyWrapper = module24.VRReadyWrapper
local vrConstants = module24.VRConstants

local module25 = require("@luauforge/bundled/ivu")
local module26 = require("@luauforge/bundled/dQB")
local setTabBarVisible = require("@luauforge/bundled/dJU").Actions.SetTabBarVisible

local useGamepadBumperNavigationBindings = require("@luauforge/bundled/iuN").useGamepadBumperNavigationBindings
local module27 = require("@luauforge/bundled/ivy")

local module28 = require("@luauforge/bundled/HY")
local chatEntryPointNames = require("@luauforge/bundled/abd").Enums.ChatEntryPointNames
local module29 = require("@luauforge/bundled/gxh")
local fFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/dPr").NavigationCommands else nil

local module30 = require("@luauforge/bundled/dZT")
local module31 = require("@luauforge/bundled/dZS")
local module32 = require("@luauforge/bundled/iot")
local fFlagUseSignalsForPlatform = SharedFlags.FFlagUseSignalsForPlatform

local v5 = if fFlagUseSignalsForPlatform then require("@luauforge/bundled/fVF") else nil

local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local appUserLayers = require("@luauforge/bundled/ehn").AppUserLayers

local module33 = require("@luauforge/bundled/ezM")
local module34 = require("@luauforge/bundled/ezN")

local module35 = require("@luauforge/bundled/iwx")
local module36 = require("@luauforge/bundled/iwy")
local isVRAppBuild = require("@game/CorePackages/Workspace/Packages/AppCommonLib").IsVRAppBuild
local module37 = require("@luauforge/bundled/dZV")
local appToastNotificationContainer = require("@luauforge/bundled/iwA").AppToastNotificationContainer
local module38 = require("@luauforge/bundled/iwB")
local module39 = require("@luauforge/bundled/ioj")
local gameInviteModal = module39.GameInviteModal
local gameInviteConstants = module39.GameInviteConstants
local module40 = require("@luauforge/bundled/iwC")
local module41 = require("@luauforge/bundled/eAt")
local appShortcutBarContainer = module41.AppShortcutBarContainer
local appShortcutBarContext = module41.AppShortcutBarContext
local stickyShortcutBarExposureLogger = module41.StickyShortcutBarExposureLogger
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local useIsSpatial = Responsive.useIsSpatial
local hardwareSafeAreaInsets = Responsive.HardwareSafeAreaInsets
local module43 = require("@luauforge/bundled/dZW")
local visibilityControl = module43.VisibilityControl
local useNavBarSize = module43.useNavBarSize
local useNavBarPlacement = module43.useNavBarPlacement
local module44 = require("@luauforge/bundled/eoh")
local module45 = require("@luauforge/bundled/hcB")
local ttiPerformanceManager = module45.TTIPerformanceManager
local widgetsPercievedTTIManager = module45.WidgetsPercievedTTIManager
local module46 = require("@luauforge/bundled/dZX")
local module47 = require("@luauforge/bundled/iwE")
local module48 = require("@luauforge/bundled/iwF")
local fFlagEnableStickyShortcutBarOnAllPlatforms = SharedFlags.FFlagEnableStickyShortcutBarOnAllPlatforms
local fFlagUnifyShortcutBarUnifiedIXPExposure = SharedFlags.FFlagUnifyShortcutBarUnifiedIXPExposure
local fFlagLuaAppEnableDeviceInsetBackground = SharedFlags.FFlagLuaAppEnableDeviceInsetBackground
local module49 = require("@luauforge/bundled/iwG")
local hasPageInCurrentRoute = require("@luauforge/bundled/gTv").hasPageInCurrentRoute
local fFlagEnableSplitPaneAvatarOverlay = SharedFlags.FFlagEnableSplitPaneAvatarOverlay
local fFlagAppContainerReadyToRender = SharedFlags.FFlagAppContainerReadyToRender
local fFlagUseNavigationSelectors = SharedFlags.FFlagUseNavigationSelectors
local fFlagSignalsNavP3dRouteGated = SharedFlags.FFlagSignalsNavP3dRouteGated
local fFlagSignalsNavProjected = SharedFlags.FFlagSignalsNavProjected
local fFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local fFlagEnableArgus = SharedFlags.FFlagEnableArgus
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local module50 = require("@luauforge/bundled/iwK")
local getLegacyNavigationStore

if fFlagSignalsNavP3dRouteGated then
	getLegacyNavigationStore = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux").GetLegacyNavigationStore
else
	getLegacyNavigationStore = nil
end

local defineFastFlag = game:DefineFastFlag("EnableProgressLoadingAssetsAppContainer", false)
local fFlagEnableShareSheet = SharedFlags.FFlagEnableShareSheet

local universalShareSheetHost = if fFlagEnableShareSheet then require("@luauforge/bundled/iwL").UniversalShareSheetHost else nil

local module51 = require("@luauforge/bundled/fYH")

local v6 = if module51 then require("@luauforge/bundled/iwM") else nil
local progressLoadingAssetsScreenGui, preGameLoadingScreen, getDeferredAssetStore

if defineFastFlag then
	local module52 = require("@luauforge/bundled/ixw")
	progressLoadingAssetsScreenGui = module52.ProgressLoadingAssetsScreenGui
	preGameLoadingScreen = module52.PreGameLoadingScreen
	getDeferredAssetStore = module52.GetDeferredAssetStore
else
	getDeferredAssetStore = nil
	preGameLoadingScreen = nil
	progressLoadingAssetsScreenGui = nil
end

local function getPregameLoadingScreenOnly(p2)
	local deferredAssetStore = getDeferredAssetStore(p2)

	if deferredAssetStore then
		return deferredAssetStore.getPregameLoadingScreenOnly(p2)
	end

	return false
end

local sduiDiscoveryDependencyUpdater = require("@luauforge/bundled/dNT").SduiDiscoveryDependencyUpdater

local module52 = require("@luauforge/bundled/ixx")
local UniversalAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy")

local module54 = require("@luauforge/bundled/eai")
local v7, flyoutScrollAwayControl

if module54 then
	v7 = require("@luauforge/bundled/ixy")
	flyoutScrollAwayControl = require("@luauforge/bundled/fPc").FlyoutScrollAwayControl
else
	flyoutScrollAwayControl = nil
	v7 = nil
end

local v8 = {
	GetFFlagUseUpdatedVNGAgreementsWorkflow = SharedFlags.GetFFlagUseUpdatedVNGAgreementsWorkflow,
	GetFFlagEnableAccessBlockAtAppContainerLevel = SharedFlags.GetFFlagEnableAccessBlockAtAppContainerLevel,
	GetFFlagLuaAppEnableTopBanner = SharedFlags.GetFFlagLuaAppEnableTopBanner,
	FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway,
	FFlagEnableSystemTrayModals = SharedFlags.FFlagEnableSystemTrayModals,
	FFlagAppIaHomeSubTab = SharedFlags.FFlagAppIaHomeSubTab,
	FFlagLuaAppUseOverlayInAppContainer = SharedFlags.FFlagLuaAppUseOverlayInAppContainer
}

local defineFastFlag2 = game:DefineFastFlag("LuaAppEnableToastNotifications4", false)

local module55 = require("@luauforge/bundled/iwI")
local defineFastInt = game:DefineFastInt("PartyTabBadgeMaxCount", 49)
local fFlagLuaAppSupportDeviceSafeInsets = SharedFlags.FFlagLuaAppSupportDeviceSafeInsets
local shouldUseDeviceSafeInsets = require("@luauforge/bundled/epp").shouldUseDeviceSafeInsets
local fFlagFixNavigationInsetsOnHiddenTabBar = SharedFlags.FFlagFixNavigationInsetsOnHiddenTabBar
local defineFastFlag3 = game:DefineFastFlag("FixScrollAwayNavBarRevealFlicker", false)
local fFlagAXMoveAllTabToWidgetOnly = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXMoveAllTabToWidgetOnly
local fFlagAddGamepadBumperNavigation = SharedFlags.FFlagAddGamepadBumperNavigation
local fFlagLuaAppEdpKeepFullPageOnPortraitRotation = SharedFlags.FFlagLuaAppEdpKeepFullPageOnPortraitRotation
local fFlagAppDebugPanel = SharedFlags.FFlagAppDebugPanel
local fFlagAppDebugTagAnnotation = SharedFlags.FFlagAppDebugTagAnnotation
local defineFastFlag4 = game:DefineFastFlag("GroupsDebugPanel", false)
local fFlagAppIaScrollAwayPinHeader = SharedFlags.FFlagAppIaScrollAwayPinHeader
local fFlagAppIaScopedScrollAway = SharedFlags.FFlagAppIaScopedScrollAway
local fFlagMomentsDarkAppNavBar = SharedFlags.FFlagMomentsDarkAppNavBar
local module56 = require("@luauforge/bundled/ixE")
local v9 = next(module56) ~= nil

local v10 = if v9 then require("@luauforge/bundled/ixF") else nil

local module57 = require("@luauforge/bundled/fQE")

local fFlagCustomTitleBarM1Enabled = SharedFlags.FFlagCustomTitleBarM1Enabled

local customTitleBarPortal = if fFlagCustomTitleBarM1Enabled then require("@luauforge/bundled/ixK").CustomTitleBarPortal else nil

local v11 = nil
local debugPanel

if fFlagAppDebugPanel then
	debugPanel = require("@luauforge/bundled/iyg").DebugPanel

	if fFlagAppDebugTagAnnotation then
		v11 = require("@game/CorePackages/Workspace/Packages/AppDebug")
	end
else
	debugPanel = nil
end

local defineFastFlag5 = game:DefineFastFlag("AppNavAppContainerBottomBarIndexFromNav", false)
local defineFastFlag6 = game:DefineFastFlag("AppNavAppContainerCurrentPageFromNav", false)
local module58 = require("@luauforge/bundled/iwJ")
local fFlagPioneerBackgroundFillsDeviceInsets = SharedFlags.FFlagPioneerBackgroundFillsDeviceInsets
local module59 = require("@luauforge/bundled/gxv")
local isPioneerLaunch = module59.isPioneerLaunch
local isPioneerLandingPage = module59.isPioneerLandingPage
local fn

if fFlagMomentsDarkAppNavBar then
	local tokens = getTokens(Foundation.Enums.ColorMode.Dark)
	local name = string.lower(tokens.Config.ColorMode.Name)

	fn = function(p2): nil
		local v12 = React.useContext(appearanceContext)
		local v13 = module57(false)
		local ref = React.useRef(nil)

		React.useLayoutEffect(function()
			v13.setSuppressAccountTheme(p2.shouldForceDarkColorMode)

			if p2.shouldForceDarkColorMode then
				ref.current = ref.current or v12.theme
				v12.setTheme(name)
			elseif ref.current ~= nil then
				v12.setTheme(ref.current)
				ref.current = nil
			end
		end, { p2.shouldForceDarkColorMode, v12, v13 })

		return nil
	end
else
	fn = nil
end

local function getDevicePlatform()
	if _G.__TESTEZ_RUNNING_TEST__ then
		return Enum.Platform.None
	end

	return UserInputService:GetPlatform()
end

local devicePlatform = getDevicePlatform()

local v12, v13 = module37()

local function pioneerPageFillsInset(p2)
	if p2 == module18.Landing then
		return isPioneerLandingPage()
	end

	return p2 == module18.PioneerPostAuth and isPioneerLaunch()
end

local function findLastTabBarVisibility(list)
	for i = #list, 1, -1 do
		local v14 = module26[list[i].name] or {}

		if v14.tabBarHidden then
			return v14.tabBarHidden
		end
	end

	return module17.Visible
end

local function resolveTabBarVisible(data, shouldSystemBarUsuallyBePresent, callback)
	if callback == nil then
		callback = data.tabBarVisibility
	end

	if typeof(callback) == "function" then
		local v14 = {
			formFactor = data.formFactor,
			screenSize = 0,
			deviceOrientation = 0
		}
		local v15 = if fFlagLuaAppEdpKeepFullPageOnPortraitRotation then data.screenSize else nil
		v14.screenSize = v15
		local v16 = if fFlagLuaAppEdpKeepFullPageOnPortraitRotation then data.deviceOrientation else nil
		v14.deviceOrientation = v16
		callback = callback(v14)
	end

	if callback == module17.PolicyDependent then
		return shouldSystemBarUsuallyBePresent
	end

	return callback ~= module17.Hidden
end

local extended = Roact.Component:extend("AppContainer")

function extended:init()
	self.props.loggingProtocol:logEventOnce("app_container_init_begin")
	logger:info("Initializing App Container")

	local store = self.props.store
	local bottomBarAnalytics = self.props.bottomBarAnalytics

	if fFlagUseSignalsForPlatform then
		v5(false).setPlatform(devicePlatform)
	else
		store:dispatch(module32(devicePlatform))
	end

	function self.bottomBarButtonActivated(p2, p3)
		local v14 = if defineFastFlag6 then self:getCurrentPage() else self.props.currentPage
		local v15

		if defineFastFlag5 then
			v15 = self:getSelectedBottomBarItemIndex()
		else
			v15 = self.props.selectedBottomBarItemIndex
		end

		if not v15 then
			return
		end

		local page = self.props.bottomBarItems[v15].page

		if p2 == module18.Moments then
			if p2 ~= page then
				self.props.navigateToPage(p2)

				if p3 then
					self.props.notificationService:ActionTaken(p3)
				end
			end
		elseif p2 == v14 then
			module3.ReloadPage:fire(p2)
		elseif v8.FFlagAppIaHomeSubTab and p2 == NavigationRodux.Constants.HomeContainerName then
			if v14 == module18.Home then
				module3.ReloadPage:fire(module18.Home)
			else
				self.props.navigateToPage(module18.Home)

				if p3 then
					self.props.notificationService:ActionTaken(p3)
				end
			end
		elseif p2 == module18.AvatarExperienceRoot then
			local avatarExperienceRoot = module18.AvatarExperienceRoot
			store:dispatch(module44.PercievedTrackingStarted())

			if fFlagAXMoveAllTabToWidgetOnly then
				widgetsPercievedTTIManager.startPerceivedTracking()
			else
				ttiPerformanceManager.Surface.Marketplace.Root.startPerceivedTracking()
			end

			self.props.navigateToPage(avatarExperienceRoot)

			if p3 then
				self.props.notificationService:ActionTaken(p3)
			end
		else
			if fFlagAppNavMyStatsTab and p2 == module18.Build then
				module46("TAB_CLICK", {})
			elseif p2 == module18.Chat then
				self.props.enteredChatFromEntryPoint(chatEntryPointNames.SystemBar)
				module15(self.props.analytics.EventStream, "AppContainer", self.props.chatBadgeCount)

				store:dispatch(module21.rodux.ClearGlobalUnreadCount.API()):catch(function(p4)
					logger:error("Error in ClearGlobalUnreadCount request. Error: {}", (tostring(p4)))
				end)
			end

			self.props.navigateToPage(p2)

			if p3 then
				self.props.notificationService:ActionTaken(p3)
			end
		end

		if p2 ~= page then
			module43.AppNavTelemetry.logSwitchTabStart(page, p2)
		end

		bottomBarAnalytics.ButtonActivated(p2, page)
	end

	self.getBottomBarLayoutInfo = module(function(p2, data, p3)
		local v14 = math.max(p2.X - data.left - data.right - 600, 0)

		local BOTTOM_BAR_SIZE = module2.BOTTOM_BAR_SIZE
		local v15 = math.max(data.bottom - BOTTOM_BAR_SIZE, 0)

		return {
			Background = {
				AnchorPoint = Vector2.new(0, 0),
				Position = UDim2.new(0, -data.left, 1, 0),
				Size = UDim2.new(0, p2.X, 0, data.bottom)
			},
			Padding = {
				PaddingLeft = UDim.new(0, data.left + v14 / 2),
				PaddingRight = UDim.new(0, data.right + v14 / 2),
				PaddingBottom = UDim.new(0, v15)
			}
		}
	end)

	self.props.loggingProtocol:logEventOnce("app_container_init_end")
end

function extended:didMount()
	local store = self.props.store

	if not fFlagSignalsNavP3dRouteGated then
		store:dispatch(module30(false))
	end

	if fFlagAppDebugPanel and fFlagAppDebugTagAnnotation then
		v11.register()
	end

	if getFFlagAccountSettingsEntryPointsXRLeaveConfirmation() and isVRAppBuild() then
		self.unregisterAccountSettingsLeaveConfirmation = require("@luauforge/bundled/ipe").registerLeaveRobloxConfirmation(function(p3, p4)
			store:dispatch(module35(p3, p4))
		end)
	end

	if fFlagAppDebugPanel and defineFastFlag4 then
		self.unregisterGroupDebugSections = require("@luauforge/bundled/iyh").register()
	end

	if
		v8.GetFFlagEnableAccessBlockAtAppContainerLevel()
		and self.props.userLoggedIn
		and self.props.policyShouldBlockUAppAccess
	then
		self.props.resetNavigationHistoryToBlockPage()
	end

	if
		fFlagAppContainerReadyToRender
		and game:GetEngineFeature("SlowDownRendering")
		and self.props.appLifecycleObserverService
	then
		self.props.appLifecycleObserverService:TriggerOnLuaAppReadyToRender()
	end
end

function extended:willUnmount()
	if self.unregisterAccountSettingsLeaveConfirmation then
		self.unregisterAccountSettingsLeaveConfirmation()
		self.unregisterAccountSettingsLeaveConfirmation = nil
	end

	if fFlagAppDebugPanel and defineFastFlag4 and self.unregisterGroupDebugSections then
		self.unregisterGroupDebugSections()
		self.unregisterGroupDebugSections = nil
	end
end

function extended:willUpdate_DEPRECATED(p2)
	local v14 = module26[p2.currentPage] or {}
	local v15 = resolveTabBarVisible(p2, self.props.shouldSystemBarUsuallyBePresent)

	if not v14.overridesAppRouterTabBarControl and v15 ~= p2.bottomBarVisible then
		if module58 then
			self.props.setTabBarVisible(v15, v15 == self:getRenderedBottomBarVisible(p2))
		else
			self.props.setTabBarVisible(v15)
		end
	end

	if v8.FFlagAppIaScrollAway and module43.getScrollAwayEnabled() then
		if v14.overridesAppRouterTabBarControl then
			v15 = p2.bottomBarVisible
		end

		local v16 = v14.enableScrollAway and v15

		if p2.currentPage == self.props.currentPage or defineFastFlag3 and not v15 then
			if v15 and v16 ~= visibilityControl.isEnabled() then
				visibilityControl.show()
			end
		else
			visibilityControl.show()
		end

		if module54 then
			flyoutScrollAwayControl.setScrollAwayEnabled(v16)
		else
			visibilityControl.setEnabled(v16)
		end

		if fFlagAppIaScrollAwayPinHeader then
			visibilityControl.setHeaderScrollAwayDisabled(v14.disableHeaderScrollAway)
		end

		if fFlagAppIaScopedScrollAway then
			visibilityControl.setGlobalTouchEnabled(not v14.disableGlobalScrollAwayTouch)
		end
	end
end

if not defineFastFlag6 then
	function extended:willUpdate(p2)
		self:willUpdate_DEPRECATED(p2)
	end
end

function extended:didUpdate(p2, p3)
	local v14

	if module58 then
		v14 = self:getRenderedBottomBarVisible(self.props)

		if v14 ~= self:getRenderedBottomBarVisible(p2) and v14 ~= self.props.bottomBarVisible then
			module43.AppNavTelemetry.logVisibilityStart(v14)
		end
	end

	if defineFastFlag6 then
		local currentPage = self:getCurrentPage()
		local currentPage2 = self:getCurrentPage(p2)
		local v15 = module26[currentPage] or {}
		local v16 = resolveTabBarVisible(self.props, self.props.shouldSystemBarUsuallyBePresent)

		if not v15.overridesAppRouterTabBarControl and v16 ~= self.props.bottomBarVisible then
			if module58 then
				self.props.setTabBarVisible(v16, v16 == v14)
			else
				self.props.setTabBarVisible(v16)
			end
		end

		if v8.FFlagAppIaScrollAway and module43.getScrollAwayEnabled() then
			if v15.overridesAppRouterTabBarControl then
				v16 = self.props.bottomBarVisible
			end

			local v17 = v15.enableScrollAway and v16

			if currentPage == currentPage2 or defineFastFlag3 and not v16 then
				if v16 and v17 ~= visibilityControl.isEnabled() then
					visibilityControl.show()
				end
			else
				visibilityControl.show()
			end

			if module54 then
				flyoutScrollAwayControl.setScrollAwayEnabled(v17)
			else
				visibilityControl.setEnabled(v17)
			end

			if fFlagAppIaScrollAwayPinHeader then
				visibilityControl.setHeaderScrollAwayDisabled(v15.disableHeaderScrollAway)
			end

			if fFlagAppIaScopedScrollAway then
				visibilityControl.setGlobalTouchEnabled(not v15.disableGlobalScrollAwayTouch)
			end
		end
	end

	if
		self.props.userLoggedIn
		and self.props.appPolicy.getVNGFormRequired()
		and not v8.GetFFlagUseUpdatedVNGAgreementsWorkflow()
	then
		self.props.showVngForm()
	end

	if v8.GetFFlagEnableAccessBlockAtAppContainerLevel() then
		local userLoggedIn = self.props.policyShouldBlockUAppAccess and self.props.userLoggedIn

		local v16 = (if defineFastFlag6 then self:getCurrentPage() else self.props.currentPage) == module18.UAppBlock

		if userLoggedIn and not v16 then
			self.props.resetNavigationHistoryToBlockPage()
		end
	end
end

function extended:render()
	if defineFastFlag and self.props.pregameLoadingScreenOnly then
		return Roact.createElement("Folder", {}, {
			PreGameLoadingScreen = Roact.createElement(preGameLoadingScreen)
		})
	end

	local screenSize = self.props.screenSize
	local globalGuiInset = self.props.globalGuiInset
	local v14

	if module58 then
		v14 = self:getRenderedBottomBarVisible(self.props)
	else
		v14 = self.props.bottomBarVisible
	end

	local v15

	if defineFastFlag5 then
		v15 = self:getSelectedBottomBarItemIndex()
	else
		v15 = self.props.selectedBottomBarItemIndex
	end

	local v16 = if defineFastFlag6 then self:getCurrentPage() else self.props.currentPage

	local v17 = v14 and not self.props.use3DPanels and self.props.navBarPlacement == module43.Placement.Left

	local bottomBarItems = self.props.bottomBarItems
	local v18

	if fFlagMomentsDarkAppNavBar then
		local v19 = v15 and bottomBarItems[v15]
		v18 = (v19 and v19.page) == module18.Moments or v16 == module18.Moments
	else
		v18 = false
	end

	local element = Roact.createElement(module36)

	local deviceInsets = hardwareSafeAreaInsets.deviceInsets()

	local v19 = withStyle(function(p2)
		local v20 = nil
		local v21 = 0
		local v22 = 0

		local v23 = globalGuiInset.left

		if module58 then
			v23 = not v17 and 0 or self.props.navBarSize
		end

		if shouldUseDeviceSafeInsets or not fFlagLuaAppSupportDeviceSafeInsets then
			if shouldUseDeviceSafeInsets and SharedFlags.FFlagFixOverlayTopInsetForDeviceSafeInsets then
				v22 = globalGuiInset.top
				v20 = Roact.createElement("UIPadding", {
					PaddingTop = UDim.new(0, globalGuiInset.top)
				})
			end
		else
			v22 = not v8.GetFFlagLuaAppEnableTopBanner() and 0 or globalGuiInset.top
			local createElement = Roact.createElement
			local v26 = if v8.GetFFlagLuaAppEnableTopBanner() then UDim.new(0, globalGuiInset.top) else nil
			v20 = createElement("UIPadding", {
				PaddingTop = v26,
				PaddingBottom = UDim.new(0, globalGuiInset.bottom),
				PaddingLeft = UDim.new(0, v23)
			})
			v21 = v23
		end

		local vector2 = if module58 and v17 then Vector2.new(v21, v22) else nil

		local udim = UDim2.fromOffset(0, 0)
		local v24

		if fFlagLuaAppEnableDeviceInsetBackground then
			v24 = false
		else
			local v25

			if module55 then
				v25 = module19(self.props.currentPage)
			else
				v25 = self.props.currentPage == module18.AvatarExperienceRoot
			end

			v24 = shouldUseDeviceSafeInsets

			if v24 then
				if
					deviceInsets.top > 0
					or deviceInsets.bottom > 0
					or deviceInsets.left > 0
					or deviceInsets.right > 0
					or self.props.usePreferredInput == Responsive.Input.Touch
				then
					v24 = not v25 or self.props.navBarPlacement == module43.Placement.Left
				else
					v24 = false
				end
			end

			local experienceDetailInNavTree = fFlagEnableStickyShortcutBarOnAllPlatforms
				and self.props.experienceDetailInNavTree

			if v14 or experienceDetailInNavTree then
				if v25 then
					udim = UDim2.fromOffset(
						deviceInsets.left + self.props.navBarSize,
						screenSize.Y + deviceInsets.top + deviceInsets.bottom
					)
				else
					udim = UDim2.fromOffset(
						screenSize.X + deviceInsets.left + deviceInsets.right,
						screenSize.Y + deviceInsets.top + deviceInsets.bottom
					)
				end
			else
				udim = UDim2.fromOffset(0, 0)
			end
		end

		local v25

		if fFlagFixNavigationInsetsOnHiddenTabBar or fFlagEnableStickyShortcutBarOnAllPlatforms then
			v25 = { isTabBarVisible = 0, currentPage = 0 }
			v25.isTabBarVisible = if fFlagFixNavigationInsetsOnHiddenTabBar then v14 else nil
			v25.currentPage = if fFlagEnableStickyShortcutBarOnAllPlatforms then v16 else nil
		end

		local v26 = if fFlagMomentsDarkAppNavBar then React.createElement(fn, {
			shouldForceDarkColorMode = v18
		}) else nil

		local createElement = Roact.createElement

		local v28 = {
			surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.RouterView,
			shouldRestoreFocus = false,
			customEventMap = 0,
			customEventHandlers = 0
		}

		local v29 = if fFlagAddGamepadBumperNavigation or fFlagEnableSplitPaneAvatarOverlay then self.props.globalShortcutEventMap else nil
		v28.customEventMap = v29

		local v30 = if fFlagAddGamepadBumperNavigation or fFlagEnableSplitPaneAvatarOverlay then self.props.globalShortcutEventHandlerMap else nil
		v28.customEventHandlers = v30

		local createElement2 = Roact.createElement
		local createElement3 = Roact.createElement
		local v33 = if fFlagSignalsNavP3dRouteGated then memo else module23
		local children = {
			ThemeOverrideController = v26,
			RNAppContainer = createElement(focusNavigableSurfaceWrapper, v28, createElement2(module8, v25, {
				RootNavigator = createElement3(v33, {
					navigation = self.props.navigation
				})
			})),
			SystemBar = 0,
			Reporter = 0,
			StickyShortcutBarExposureLogger = 0,
			SafePadding = 0,
			AppShortcutBar = 0,
			NativeCloseEventConnector = 0,
			DeviceInsetBackground = 0
		}

		local createElement4 = Roact.createElement
		local v35 = {
			isVisible = v14,
			displayOrder = module2.DisplayOrder.SystemBar,
			layoutInfo = self.getBottomBarLayoutInfo(screenSize, globalGuiInset),
			selectedIndex = v15,
			items = bottomBarItems,
			onActivated = self.bottomBarButtonActivated,
			customEventMap = 0,
			customEventHandlers = 0,
			isBumperNavigationEnabled = 0,
			hidesInsetBackground = 0
		}

		local v36 = if fFlagAddGamepadBumperNavigation or fFlagEnableSplitPaneAvatarOverlay then self.props.globalShortcutEventMap else nil
		v35.customEventMap = v36

		local v37 = if fFlagAddGamepadBumperNavigation or fFlagEnableSplitPaneAvatarOverlay then self.props.globalShortcutEventHandlerMap else nil
		v35.customEventHandlers = v37

		local v38 = if fFlagAddGamepadBumperNavigation then self.props.isBumperNavigationEnabled else nil
		v35.isBumperNavigationEnabled = v38
		local v39

		if fFlagPioneerBackgroundFillsDeviceInsets then
			v39 = not v14

			if v39 then
				local v40 = v16

				if v40 == module18.Landing then
					v39 = isPioneerLandingPage()
				else
					v39 = v40 == module18.PioneerPostAuth and isPioneerLaunch()
				end
			end
		end

		v35.hidesInsetBackground = v39
		children.SystemBar = createElement4(module9, v35)

		children.Reporter = Roact.createElement(module25)

		local v40 = if fFlagUnifyShortcutBarUnifiedIXPExposure then Roact.createElement(stickyShortcutBarExposureLogger, {
			currentPage = v16
		}) else nil
		children.StickyShortcutBarExposureLogger = v40

		children.SafePadding = v20

		local v41 = if not fFlagEnableStickyShortcutBarOnAllPlatforms then Roact.createElement(
			"Frame",
			{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0) },
			{
				ShortcutBarContext = Roact.createElement(appShortcutBarContext.Provider, {}, {
					ShortcutBar = Roact.createElement(appShortcutBarContainer)
				})
			}
		) else nil
		children.AppShortcutBar = v41

		local v42 = if v8.FFlagEnableSystemTrayModals then Roact.createElement(module47, {
			onNativeCloseEvent = module48
		}) else nil
		children.NativeCloseEventConnector = v42
		local v43

		if fFlagLuaAppEnableDeviceInsetBackground or vector2 and not v24 then
			local createElement5 = Roact.createElement
			local v45 = {
				backgroundColor = p2.Theme.BackgroundDefault.Color,
				backgroundTransparency = p2.Theme.BackgroundDefault.Transparency,
				bottomBarVisible = v14,
				currentPage = v16,
				experienceDetailInNavTree = 0,
				navBarPlacement = 0,
				navBarSize = 0,
				screenSize = 0,
				contentPadding = 0
			}

			local v46 = if fFlagEnableStickyShortcutBarOnAllPlatforms then self.props.experienceDetailInNavTree else nil
			v45.experienceDetailInNavTree = v46

			v45.navBarPlacement = self.props.navBarPlacement
			v45.navBarSize = self.props.navBarSize
			v45.screenSize = screenSize
			v45.contentPadding = vector2
			v43 = createElement5(module49, v45)
		elseif v24 then
			v43 = Roact.createElement("Frame", {
				Position = UDim2.new(0, -deviceInsets.left, 0, -deviceInsets.top),
				Size = udim,
				BackgroundColor3 = p2.Theme.BackgroundDefault.Color,
				BackgroundTransparency = p2.Theme.BackgroundDefault.Transparency,
				BorderSizePixel = 0,
				ZIndex = 0
			})
		end

		children.DeviceInsetBackground = v43

		if v9 then
			children.AppThemeBackgroundLayer = React.createElement(
				v10,
				{
					currentPage = v16,
					deviceInsetBackground = children.DeviceInsetBackground
				},
				{ RNAppContainer = children.RNAppContainer }
			)

			children.RNAppContainer = nil
			children.DeviceInsetBackground = nil
		end

		local v44

		if fFlagLuaAppSupportDeviceSafeInsets then
			if shouldUseDeviceSafeInsets then
				v44 = Enum.ScreenInsets.DeviceSafeInsets
			else
				v44 = Enum.ScreenInsets.None
			end
		end

		return Roact.createElement(vrReadyWrapper, {
			component = "ScreenGui",
			props = {
				Enabled = true,
				ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
				DisplayOrder = 1,
				ScreenInsets = v44,
				ClipToDeviceSafeArea = if shouldUseDeviceSafeInsets then false else nil
			},
			vrProps = {
				partSize = vrConstants.MainScreenSize,
				offset = CFrame.new(vrConstants.MainScreenPosition) * CFrame.fromEulerAnglesXYZ(0, -3.141592653589793, 0),
				virtualScreenSize = vrConstants.MainScreenResolution,
				panelName = "MainAppScreen",
				curvature = vrConstants.MainScreenCurvature,
				hidden = isVRAppBuild() and (v16 == module18.AvatarExperienceRoot or v16 == module18.AvatarExperienceWrapper),
				roundedCornersFrameColor = p2.Theme.BackgroundDefault.Color
			}
		}, children)
	end)

	local element2 = Roact.createElement(Roact.Portal, { target = CoreGui }, {
		LuaAppScreenGui = v19
	})
	local v20

	if fFlagCustomTitleBarM1Enabled and customTitleBarPortal then
		v20 = Roact.createElement(customTitleBarPortal, {
			displayOrder = module2.DisplayOrder.CustomTitleBar,
			title = "Roblox"
		})
	end

	local children = {
		Toast = Roact.createElement(module6, {
			displayOrder = module2.DisplayOrder.Toast
		}),
		ToastNotification = 0,
		GameInviteModal = 0,
		CentralOverlay = 0,
		RNBypassTree = 0,
		TopBanner = 0,
		FlyoutSidePanel = 0,
		FullscreenTitleBar = 0,
		CustomTitleBar = 0,
		VRPointer = 0,
		AppLoadingSplashScreen = 0,
		ShellEventsContainer = 0,
		ProgressLoadingAssetsScreenGui = 0,
		SduiDiscoveryDependencyUpdater = 0,
		SduiOpenSearchResultsWithQueryReceiver = 0,
		UniversalShareSheet = 0,
		RobloxSubscriptionOnboardingSheet = 0,
		DebugPanel = 0
	}

	local v21 = if defineFastFlag2 then Roact.createElement(appToastNotificationContainer, {
		displayOrder = module2.DisplayOrder.Toast
	}) else nil
	children.ToastNotification = v21

	children.GameInviteModal = Roact.createElement(gameInviteModal, {
		displayOrder = module2.DisplayOrder.GameInviteModal,
		renderLocation = gameInviteConstants.RenderLocation.UniversalApp
	})

	children.CentralOverlay = Roact.createElement(module7, {
		includeStatusBar = v14,
		displayOrder = module2.DisplayOrder.CentralOverlay
	})

	children.RNBypassTree = element2
	local v22 = if v8.GetFFlagLuaAppEnableTopBanner() then Roact.createElement(module10, {
		displayOrder = module2.DisplayOrder.TopBanner
	}) else nil
	children.TopBanner = v22

	local v23 = if module54 then Roact.createElement(v7, {
		displayOrder = module2.DisplayOrder.FlyoutSidePanel
	}) else nil
	children.FlyoutSidePanel = v23

	children.FullscreenTitleBar = Roact.createElement(module22, {
		displayOrder = module2.DisplayOrder.FullscreenTitleBar
	})

	children.CustomTitleBar = v20

	if not self.props.use3DPanels then
		element = nil
	end

	children.VRPointer = element
	children.AppLoadingSplashScreen = Roact.createElement(module38)

	children.ShellEventsContainer = Roact.createElement(module40, { currentPage = v16 })

	local v24 = if defineFastFlag then Roact.createElement(progressLoadingAssetsScreenGui, {
		displayOrder = module2.DisplayOrder.ProgressLoadingAssets
	}) else nil
	children.ProgressLoadingAssetsScreenGui = v24

	children.SduiDiscoveryDependencyUpdater = Roact.createElement(sduiDiscoveryDependencyUpdater)
	children.SduiOpenSearchResultsWithQueryReceiver = Roact.createElement(module52)
	local v25 = if fFlagEnableShareSheet then Roact.createElement(universalShareSheetHost) else nil
	children.UniversalShareSheet = v25

	local v26 = if module51 then Roact.createElement(v6) else nil
	children.RobloxSubscriptionOnboardingSheet = v26

	local v27 = if fFlagAppDebugPanel then Roact.createElement(debugPanel) else nil
	children.DebugPanel = v27

	return Roact.createElement("Folder", {}, children)
end

function extended:getSelectedBottomBarItemIndex()
	local navigation = self.props.navigation
	local v14 = navigation and navigation.state and module43.getAppNavRootName(navigation.state)

	if v14 then
		return v13[v14]
	end

	return nil
end

function extended.getCurrentPage(p2, p3)
	local navigation = (p3 or p2.props).navigation

	if navigation and navigation.state then
		return module43.getAppNavCurrentPage(navigation.state)
	end

	return nil
end

function extended:getRenderedBottomBarVisible(data)
	local state = data.navigation and data.navigation.state
	local v14 = nil

	local v15 = if defineFastFlag6 then self:getCurrentPage(data) else data.currentPage

	if state then
		v14 = findLastTabBarVisibility(NavigationRodux.Utils.getLegacyRouteFromRoactNavigationState(state))
		v15 = self:getCurrentPage(data) or v15
	end

	if (module26[v15] or {}).overridesAppRouterTabBarControl then
		return data.bottomBarVisible
	end

	return resolveTabBarVisible(data, data.shouldSystemBarUsuallyBePresent, v14)
end

local v14 = module(function(badgeCount, p2, p3, p4, p5, p6)
	if fFlagEnableArgus then
		v12, v13 = module37((require("@luauforge/bundled/gtH")(p6 == true)))
	else
		v12, v13 = module37()
	end

	local alert

	if typeof(badgeCount) == "number" and badgeCount > 0 then
		if p3 and p3.EventStream then
			module14(p3.EventStream, "AppContainer", badgeCount)
		end

		if defineFastInt < badgeCount then
			badgeCount = tostring(defineFastInt) .. "+"
		else
			badgeCount = tostring(badgeCount)
		end

		alert = badgeVariant.Alert
	end

	local v15 = v12
	local v16 = v13[module18.Chat]

	if v16 ~= nil then
		v15 = Cryo.List.join(v12)
		v15[v16].badgeCount = badgeCount
		v15[v16].badgeVariant = alert
	end

	return v15
end)

local function computeAppContainerNavPropsFromRouteHistory(list)
	local item = list[#list]
	local lastTabBarVisibility = findLastTabBarVisibility(item)

	local v15 = if not defineFastFlag5 then v13[item[1].name] else nil
	local v16 = if not defineFastFlag6 then item[#item].name else nil

	local v17 = if fFlagEnableStickyShortcutBarOnAllPlatforms then hasPageInCurrentRoute(item, module18.ExperienceDetail) else nil
	return {
		selectedBottomBarItemIndex = v15,
		currentPage = v16,
		tabBarVisibility = lastTabBarVisibility,
		experienceDetailInNavTree = v17
	}
end

local v15 = RoactRodux.connect(function(data, data2)
	local unreadConversationCount = data.SocialTab.UnreadConversationCount or 0
	local v16

	if fFlagSignalsNavP3dRouteGated then
		v16 = {}
	else
		local v17

		if fFlagUseNavigationSelectors then
			v17 = selectors.selectLegacyHistory(data)
		else
			v17 = data.Navigation.history
		end

		v16 = computeAppContainerNavPropsFromRouteHistory(v17)
	end

	local join = Cryo.Dictionary.join
	local v17 = {
		screenSize = data.ScreenSize,
		globalGuiInset = data.GlobalGuiInset,
		bottomBarVisible = data.TabBarVisible,
		bottomBarItems = 0,
		chatBadgeCount = 0,
		userLoggedIn = 0,
		formFactor = 0,
		deviceOrientation = 0,
		localUserId = 0
	}

	local canSeeChatTab = data2.canSeeChatTab
	local analytics = data2.analytics
	local canSeeChatTerminology = data2.canSeeChatTerminology
	local canViewBuild = if fFlagAppNavMyStatsTab then data2.canViewBuild else nil
	local v19 = if fFlagEnableArgus then data2.displayMomentsTab else nil
	v17.bottomBarItems = v14(
		unreadConversationCount,
		canSeeChatTab,
		analytics,
		canSeeChatTerminology,
		canViewBuild,
		v19
	)

	v17.chatBadgeCount = unreadConversationCount

	local v20 = if not fFlagUseSignalsForAuthenticationStatus then data.AuthenticationStatus.status == module16.LOGGED_IN else nil
	v17.userLoggedIn = v20

	v17.formFactor = data.FormFactor

	local v21 = if not (fFlagUseSignalsForDeviceOrientation or not fFlagLuaAppEdpKeepFullPageOnPortraitRotation) then data.DeviceOrientation else nil
	v17.deviceOrientation = v21

	v17.localUserId = data.LocalUserId
	return join(v16, v17)
end, function(callback)
	return {
		navigateToPage = function(p2)
			if p2 == module18.Games then
				require("@luauforge/bundled/guW").navigateToChartsPage({
					navigate = function(p3, options)
						if fFlagSignalsNavP3Dispatch then
							navigationCommands.to(navigationCommands.fromLegacyPage(Cryo.Dictionary.join({
								name = p3
							}, options or {})))
						else
							callback(module29({ Cryo.Dictionary.join({ name = p3 }, options or {}) }))
						end
					end
				})
			elseif fFlagSignalsNavP3Dispatch then
				navigationCommands.to(navigationCommands.fromLegacyPage({ name = p2 }))
			else
				callback(module29({
					{ name = p2 }
				}))
			end
		end,
		resetNavigationHistoryToBlockPage = function()
			callback(module31({
				{ name = module18.UAppBlock }
			}))
		end,
		setTabBarVisible = function(p2, p3)
			if not p3 then
				module43.AppNavTelemetry.logVisibilityStart(p2)
			end

			callback(setTabBarVisible(p2))
		end,
		showVngForm = function()
			callback(module34(module33.VngContactInfoFormWebviewPopup, {}, {
				DisableBackButtonClose = true
			}))
		end,
		enteredChatFromEntryPoint = function(p2)
			callback(module28(p2))
		end
	}
end)(extended)
local function AppContainerWithSignals(p2)
	local v16 = {}

	if fFlagSignalsNavProjected then
		local state = p2.navigation.state
		local v17 = React.useMemo(function()
			return computeAppContainerNavPropsFromRouteHistory(getLegacyHistoryFromRoactNavigationState(state))
		end, { state })

		for k, v18 in v17 do
			v16[k] = v18
		end
	elseif fFlagSignalsNavP3dRouteGated then
		local legacyNavigationStore = getLegacyNavigationStore(false)

		for k, v18 in useSignalState((React.useMemo(function()
			return Signals.createComputed(function(p3)
				return computeAppContainerNavPropsFromRouteHistory(legacyNavigationStore.getHistory(p3))
			end, tutils.shallowEqual)
		end, { legacyNavigationStore }))) do
			v16[k] = v18
		end
	end

	local v17 = if fFlagUseSignalsForAuthenticationStatus then useSignalState(getAuthenticationStatusStore(false).getStatus) == module16.LOGGED_IN else nil
	v16.userLoggedIn = v17

	local v18 = if fFlagEnableArgus then module50().isAmpPolicyEnabled else nil
	v16.displayMomentsTab = v18

	local v19 = if fFlagUseSignalsForDeviceOrientation and fFlagLuaAppEdpKeepFullPageOnPortraitRotation then useSignalState(getDeviceOrientationStore(false).getDeviceOrientation) else nil
	v16.deviceOrientation = v19

	return React.createElement(v15, Cryo.Dictionary.union(p2, v16))
end

local memo2 = React.memo(AppContainerWithSignals)

local connect = roactServices.connect

if not fFlagAppContainerReadyToRender then
	appAppLifecycleObserverService = nil
end

local v17 = connect({
	notificationService = appNotificationService,
	networking = module11,
	bottomBarAnalytics = module12,
	analytics = module13,
	loggingProtocol = appLogging,
	appLifecycleObserverService = appAppLifecycleObserverService
})(memo2)

local v18 = roactAppPolicy.connect(function(data)
	local v20 = if v8.GetFFlagEnableAccessBlockAtAppContainerLevel() then data.getEnableUAppAccessBlock() or data.getEnableHomePageAgeBlock() else nil
	local v19 = {
		appPolicy = data,
		policyShouldBlockUAppAccess = v20,
		shouldSystemBarUsuallyBePresent = data.getShouldSystemBarUsuallyBePresent(),
		canSeeChatTab = UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTab(),
		canSeeChatTerminology = UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology(),
		canViewBuild = 0
	}
	local v21 = if fFlagAppNavMyStatsTab then data.getCanViewBuild() else nil
	v19.canViewBuild = v21
	return v19
end)(v17)

local v19 = RoactNavigation.withNavigation(v18)

local v20 = RoactAppExperiment.connectUserLayer(
	{ appUserLayers.SocialFriendsLayer, "PlatformExcellence.QualityImprovement.App" },
	function(p2, p3)
		return {
			luaAddFriendsPageEnabled = (p2[appUserLayers.SocialFriendsLayer] or {}).show_lua_add_friends_page == "True"
		}
	end
)(v19)

return function(p2)
	if v8.FFlagLuaAppUseOverlayInAppContainer then
		useOverlay()
	end

	local v21 = useIsSpatial()
	local eventMap = nil
	local eventHandlerMap = nil
	local isBumperNavigationEnabled = nil

	if fFlagEnableSplitPaneAvatarOverlay then
		local v22 = module27(v12)
		eventMap = v22.eventMap
		eventHandlerMap = v22.eventHandlerMap
		isBumperNavigationEnabled = v22.isBumperNavigationEnabled
	elseif fFlagAddGamepadBumperNavigation then
		local v22 = useGamepadBumperNavigationBindings(v12)
		eventMap = v22.eventMap
		eventHandlerMap = v22.eventHandlerMap
		isBumperNavigationEnabled = v22.isBumperNavigationEnabled
	end

	local v22 = useNavBarSize()
	local v23 = useNavBarPlacement()

	local v24 = if defineFastFlag then useSignalState(getPregameLoadingScreenOnly) else false

	local join = Cryo.Dictionary.join
	local v25 = {
		use3DPanels = v21,
		pregameLoadingScreenOnly = v24,
		globalShortcutEventMap = not (fFlagAddGamepadBumperNavigation or fFlagEnableSplitPaneAvatarOverlay) and {} or eventMap,
		globalShortcutEventHandlerMap = not (fFlagAddGamepadBumperNavigation or fFlagEnableSplitPaneAvatarOverlay) and {} or eventHandlerMap,
		isBumperNavigationEnabled = 0,
		navBarSize = 0,
		navBarPlacement = 0
	}

	if not fFlagAddGamepadBumperNavigation then
		isBumperNavigationEnabled = nil
	end

	v25.isBumperNavigationEnabled = isBumperNavigationEnabled
	v25.navBarSize = v22
	v25.navBarPlacement = v23
	local v26 = join(p2, v25)

	return Roact.createElement(v20, v26)
end
