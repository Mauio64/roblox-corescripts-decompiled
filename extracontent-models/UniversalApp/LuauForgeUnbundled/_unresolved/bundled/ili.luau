local CorePackages = game:GetService("CorePackages")
local useThemeBackground = require("@luauforge/bundled/eAs").useThemeBackground

local default = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol").default
default:logEventOnce("home_page_require_begin")

local Cryo = require(CorePackages.Packages.Cryo)
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local RoactNavigation = require(CorePackages.Packages.RoactNavigation)
local getTestId = require("@game/CorePackages/Workspace/Packages/RoactUtils").getTestId
local combineReactTags = require("@game/CorePackages/Workspace/Packages/RoactUtils").combineReactTags
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local withStyle = UIBlox.Style.withStyle
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/Style").useDesignTokens
local roactAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").RoactAppPolicy
local roactServices = require("@game/CorePackages/Workspace/Packages/RoactServices").RoactServices
local appNotificationService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppNotificationService
local module = require("@luauforge/bundled/dZW")
local module2 = require("@luauforge/bundled/fQe")
local promptsHandler = module2.PromptsHandler
local promptsEntryPoint = module2.PromptsEntryPoint
local promptStyle = module2.PromptStyle

local module3 = require("@luauforge/bundled/fRT")
local module4 = require("@luauforge/bundled/fMK")
local module5 = require("@luauforge/bundled/ilj")
local module6 = require("@luauforge/bundled/ijB")
local module7 = require("@luauforge/bundled/dPm")
local module8 = require("@luauforge/bundled/dZS")
local homePageLoadTracker = require("@luauforge/bundled/ikK").HomePageLoadTracker
local module9 = require("@luauforge/bundled/ikJ")
local flyoutSidePanelIXP = require("@luauforge/bundled/eaj").FlyoutSidePanelIXP
local compositionTags = require("@luauforge/bundled/hiI").CompositionTags
local sources = require("@luauforge/bundled/euh").Analytics.Enums.Sources
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local useFocusOnMount = require("@luauforge/bundled/eAm").useFocusOnMount

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")

local getFFlagEnableAccessBlockAtAppContainerLevel = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableAccessBlockAtAppContainerLevel
local module11 = require("@luauforge/bundled/ilh")
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagAppIaHomeSubTab = SharedFlags.FFlagAppIaHomeSubTab
local fFlagLuaAppEnableChartsPageProfileLink = SharedFlags.FFlagLuaAppEnableChartsPageProfileLink
local fFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local fFlagLuaAppHomePageLoadTracker = SharedFlags.FFlagLuaAppHomePageLoadTracker
local fFlagLuaAppHomePageFirstImageLoadObserver = SharedFlags.FFlagLuaAppHomePageFirstImageLoadObserver
local fFlagLuaAppHomePageReadyToRender = SharedFlags.FFlagLuaAppHomePageReadyToRender
local fFlagEnableClassicThemeHeaderBackground = SharedFlags.FFlagEnableClassicThemeHeaderBackground

local createImageLoadObserver = require("@luauforge/bundled/ikY").createImageLoadObserver

local fFlagUseSignalsForStartup = SharedFlags.FFlagUseSignalsForStartup

local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local getStartupStore = if fFlagUseSignalsForStartup then require("@luauforge/bundled/guV").GetStartupStore else nil

local useTTINavigationTracking = require("@luauforge/bundled/fTk").useTTINavigationTracking

local extended = React.PureComponent:extend("HomePageWithFeed")

local appAppLifecycleObserverService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppAppLifecycleObserverService

local strictInterface = t.strictInterface
local v5 = {
	homePageDataStatus = t.string,
	navigateToUAppBlock = 0,
	topBarHeight = 0,
	useGridPageLayout = 0,
	policyEnableHomePageAgeBlock = 0,
	setThrottleFramerateEnabled = 0,
	navigation = 0,
	screenProps = 0,
	notificationService = 0,
	appLifecycleObserverService = 0,
	backgroundColor = 0,
	backgroundTransparency = 0,
	hasTopBar = 0,
	defaultFocusRef = 0,
	containerRef = 0
}
local v6 = if not getFFlagEnableAccessBlockAtAppContainerLevel() then t.callback else nil
v5.navigateToUAppBlock = v6
local v7 = if fFlagAppIaScrollAway then t.number else nil
v5.topBarHeight = v7

v5.useGridPageLayout = t.optional(t.boolean)
v5.policyEnableHomePageAgeBlock = t.optional(t.boolean)

v5.setThrottleFramerateEnabled = t.optional(t.callback)

v5.navigation = t.table
v5.screenProps = t.optional(t.table)

v5.notificationService = t.any
local v8 = if fFlagLuaAppHomePageReadyToRender then t.optional(t.any) else nil
v5.appLifecycleObserverService = v8

v5.backgroundColor = t.Color3
v5.backgroundTransparency = t.number
v5.hasTopBar = t.boolean

v5.defaultFocusRef = t.optional(t.callback)
v5.containerRef = t.optional(t.callback)
extended.validateProps = strictInterface(v5)

function extended:destroyImageLoadObserver()
	if self.imageLoadObserver then
		self.imageLoadObserver.destroy()
		self.imageLoadObserver = nil
	end
end

function extended:init()
	if not getFFlagEnableAccessBlockAtAppContainerLevel() and self.props.policyEnableHomePageAgeBlock then
		self.props.navigateToUAppBlock()
	end

	if fFlagLuaAppHomePageFirstImageLoadObserver then
		function self.composedContainerRef(p2)
			if self.props.containerRef then
				self.props.containerRef(p2)
			end

			if p2 and not self.imageLoadObserver then
				self.imageLoadObserver = createImageLoadObserver(p2, {
					onFirstReport = function()
						homePageLoadTracker.logFunctionallyReadyAndEnd()
					end
				})
			elseif not p2 then
				self:destroyImageLoadObserver()
			end
		end
	end

	function self.notifyPageLoaded()
		self.props.notificationService:ActionEnabled(Enum.AppShellActionType.HomePageLoaded)
	end
end

function extended.render(p2)
	if fFlagLuaAppHomePageLoadTracker then
		homePageLoadTracker.logRenderStarted()
	end

	local function fn(p3)
		local backgroundColor = p2.props.backgroundColor
		local backgroundTransparency = p2.props.backgroundTransparency
		local useGridPageLayout = p2.props.useGridPageLayout

		local createElement = React.createElement
		local v10 = { defaultFocusRef = p2.props.defaultFocusRef, canvasTopPadding = 0 }
		local v11

		if fFlagAppIaHomeSubTab and flyoutSidePanelIXP.isHomeSubTabEnabled() and fFlagAppIaScrollAway then
			if p2.props.screenProps then
				v11 = p2.props.screenProps.headerHeight
			end
		elseif fFlagAppIaScrollAway and p2.props.hasTopBar and module.getScrollAwayEnabled() then
			v11 = p2.props.topBarHeight
		end

		v10.canvasTopPadding = v11
		local element = createElement(module5, v10)

		local createElement2 = React.createElement
		local pageWrapper = module4.PageWrapper
		local v13

		if not (fFlagAppIaHomeSubTab and flyoutSidePanelIXP.isHomeSubTabEnabled() or not p2.props.hasTopBar) then
			local createElement3 = React.createElement
			local v15 = {
				tag = compositionTags.ContentRegion.Header,
				useGridPageLayout = useGridPageLayout,
				enableHeaderImageBackground = fFlagEnableClassicThemeHeaderBackground and true or nil,
				profileSource = 0,
				sideMarginOverride = 0
			}

			local v16 = if fFlagLuaAppEnableChartsPageProfileLink then sources.HomePageSelfWidget else nil
			v15.profileSource = v16
			v13 = createElement3(module6, v15)
		end

		local element2 = createElement2(
			pageWrapper,
			{
				topBarSlot = v13,
				BackgroundColor3 = backgroundColor,
				BackgroundTransparency = backgroundTransparency
			},
			{
				HomeOmniFeed = React.createElement(promptsHandler, {
					entryPoint = promptsEntryPoint.HomepageLaunch,
					promptStyle = promptStyle.SurfaceBanner,
					surfaceBannerContent = element
				})
			}
		)

		local v14 = { Effects = React.createElement(module9), Content = element2 }

		local v15 = if fFlagLuaAppAddTestIdsForArrow then getTestId("page-home") else nil

		local createElement3 = React.createElement

		local v18 = if fFlagLuaAppHomePageFirstImageLoadObserver then p2.composedContainerRef else p2.props.containerRef
		local tag = React.Tag
		local v19 = if fFlagLuaAppAddTestIdsForArrow then combineReactTags(
			module11() and "app-screen.home" or nil,
			v15
		) else module11() and "app-screen.home" or nil
		return createElement3("Frame", {
			ref = v18,
			[tag] = v19,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = backgroundColor,
			BackgroundTransparency = backgroundTransparency,
			BorderSizePixel = 0
		}, v14)
	end

	return withStyle(function(p3)
		return fn(p3)
	end)
end

function extended:didMount()
	self.isMounted = true

	if
		fFlagLuaAppHomePageReadyToRender
		and game:GetEngineFeature("SlowDownRendering")
		and self.props.appLifecycleObserverService
	then
		self.props.appLifecycleObserverService:TriggerOnLuaAppReadyToRender()
	end

	if self.props.homePageDataStatus == module3.Done then
		self.notifyPageLoaded()
	end
end

function extended.didUpdate(p2, p3)
	if not getFFlagEnableAccessBlockAtAppContainerLevel() and p2.props.policyEnableHomePageAgeBlock then
		p2.props.navigateToUAppBlock()
	end

	local v9 = p2.props.homePageDataStatus == module3.Done
	local v10 = p3.homePageDataStatus == module3.Done

	if v9 and not v10 then
		p2.notifyPageLoaded()
	end
end

function extended:willUnmount()
	self.isMounted = false

	if fFlagLuaAppHomePageFirstImageLoadObserver then
		self:destroyImageLoadObserver()
	end
end

local v9 = RoactRodux.connect(function(p2, p3)
	local v11 = if not fFlagUseSignalsForStartup then p2.Startup.HomePageDataStatus else nil
	local v12 = if fFlagAppIaScrollAway then p2.TopBar.topBarHeight else nil
	return { homePageDataStatus = v11, topBarHeight = v12 }
end, function(callback)
	return {
		navigateToUAppBlock = not getFFlagEnableAccessBlockAtAppContainerLevel() and function()
			callback(module8({
				{ name = module7.UAppBlock }
			}))
		end or nil
	}
end)(extended)
local v10

if fFlagUseSignalsForStartup then
	v10 = React.memo(function(p2)
		local v11 = useSignalState(getStartupStore(false).getHomePageDataStatus)
		return React.createElement(v9, Cryo.Dictionary.union(p2, {
			homePageDataStatus = v11
		}))
	end)
else
	v10 = v9
end

local v11 = RoactNavigation.withNavigation(v10)

local function fn(p2)
	useTTINavigationTracking("NavigateTo_Home")

	local v12 = useDesignTokens()
	local v13, v14 = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior()
	local v15 = useFocusOnMount(v13)

	local backgroundTransparency = v12.LuaApps.App.Page.BackgroundTransparency
	local v16 = useThemeBackground() and 1 or backgroundTransparency

	local joined = Cryo.Dictionary.join(p2, {
		backgroundColor = v12.LuaApps.App.Page.BackgroundColor,
		backgroundTransparency = v16,
		hasTopBar = true,
		defaultFocusRef = v15,
		containerRef = v14
	})

	return React.createElement(v11, joined)
end

local connect = roactServices.connect

if not fFlagLuaAppHomePageReadyToRender then
	appAppLifecycleObserverService = nil
end

local v13 = connect({
	notificationService = appNotificationService,
	appLifecycleObserverService = appAppLifecycleObserverService
})(fn)

local v14 = roactAppPolicy.connect(function(p2, p3)
	return {
		useGridPageLayout = p2.useGridPageLayout(),
		policyEnableHomePageAgeBlock = p2.getEnableHomePageAgeBlock()
	}
end)(v13)

default:logEventOnce("home_page_require_end")

return v14
