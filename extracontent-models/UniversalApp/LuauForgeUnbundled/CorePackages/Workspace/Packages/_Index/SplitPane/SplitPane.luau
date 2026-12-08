local AppSplitView = require("@game/CorePackages/Workspace/Packages/_Workspace/SplitPane/AppSplitView")

local fFlagSplitPaneEnableStackVisibilityRules = require("@game/CorePackages/Workspace/Packages/_Workspace/SplitPane/SharedFlags").FFlagSplitPaneEnableStackVisibilityRules

local v5 = {
	SplitPaneStore = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Stores/SplitPaneStore"),
	SplitPaneTelemetry = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Telemetry/SplitPaneTelemetry"),
	useSplitLayoutStatus = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Hooks/useSplitLayoutStatus"),
	useSplitPaneRender = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Hooks/useSplitPaneRender"),
	SplitPaneContext = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Context/SplitPaneContext"),
	PaneHostContext = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Context/PaneHostContext"),
	SplitPaneNavigationLayout = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Components/SplitPaneNavigationLayout"),
	isSupportPaneScreen = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/isSupportPaneScreen"),
	isSupportPaneTopRoute = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/isSupportPaneTopRoute"),
	expandSupportPaneIfCollapsed = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/supportPaneInputRules").expandSupportPaneIfCollapsed,
	routeIdentityMatches = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/routeIdentityMatches"),
	SplitPaneVariant = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/SplitPaneVariant"),
	getOnScreenContextValue = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/getOnScreenContextValue"),
	getTopOpaqueScreenIndex = 0,
	getVisibleScreenIndices = 0,
	stackScreenRules = 0,
	OnScreenCardProvider = 0,
	OnScreenStore = 0,
	createNavigationHandle = 0,
	routeIdentity = 0,
	NavigateDownWithHandle = 0,
	SplitPaneSlot = 0,
	SplitL3SessionHelper = 0,
	SplitL3SessionManager = 0,
	SupportPaneMode = 0,
	getSplitPaneEducationalTourStore = 0,
	SplitPaneEducationalTourCollapsedControl = 0,
	isSplitPaneTourSupported = 0
}

local v6 = if fFlagSplitPaneEnableStackVisibilityRules then require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/getTopOpaqueScreenIndex") else nil
v5.getTopOpaqueScreenIndex = v6

local v7 = if fFlagSplitPaneEnableStackVisibilityRules then require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/getVisibleScreenIndices") else nil
v5.getVisibleScreenIndices = v7

local v8 = if fFlagSplitPaneEnableStackVisibilityRules then require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/stackScreenRules") else nil
v5.stackScreenRules = v8

v5.OnScreenCardProvider = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Components/OnScreenCardProvider")
v5.OnScreenStore = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Stores/OnScreenStore")
v5.createNavigationHandle = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/createNavigationHandle")
v5.routeIdentity = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/routeIdentity")
v5.NavigateDownWithHandle = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Thunks/NavigateDownWithHandle")
v5.SplitPaneSlot = AppSplitView.Enums.SplitPaneSlot
v5.SplitL3SessionHelper = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/SplitL3SessionHelper")
v5.SplitL3SessionManager = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Components/SplitL3SessionManager")
v5.SupportPaneMode = AppSplitView.Enums.SupportPaneMode
v5.getSplitPaneEducationalTourStore = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Stores/getSplitPaneEducationalTourStore")
v5.SplitPaneEducationalTourCollapsedControl = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Components/SplitPaneEducationalTourCollapsedControl")
v5.isSplitPaneTourSupported = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/isSplitPaneTourSupported")
return v5
