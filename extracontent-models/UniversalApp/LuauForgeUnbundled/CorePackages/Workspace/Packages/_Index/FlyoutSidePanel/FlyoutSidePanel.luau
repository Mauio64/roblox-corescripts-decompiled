local createLazyComponent = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RoactUtils").Components.createLazyComponent
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedFlags")
local fFlagEnableHomeRobloxLogo = SharedFlags.FFlagEnableHomeRobloxLogo
local fFlagEnableFlyoutNavRailBumperNavigation = SharedFlags.FFlagEnableFlyoutNavRailBumperNavigation
local fFlagFlyoutUseOpenHook = SharedFlags.FFlagFlyoutUseOpenHook
local fFlagSendLogOutClickTelemetry = SharedFlags.FFlagSendLogOutClickTelemetry
local fFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled = SharedFlags.FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled

local fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = SharedFlags.FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore

local v6 = {
	FlyoutSidePanelComponent = createLazyComponent(function()
		return require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Components/FlyoutSidePanelComponent")
	end),
	FlyoutProfileCard = createLazyComponent(function()
		return require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Components/FlyoutProfileCard")
	end),
	FlyoutLeftHeader = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Components/FlyoutLeftHeader"),
	FlyoutStatusListener = 0,
	FlyoutHamburgerButton = 0
}
local v7 = if not fFlagEnableHomeRobloxLogo then require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Components/FlyoutStatusListener") else nil
v6.FlyoutStatusListener = v7
v6.FlyoutHamburgerButton = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Components/FlyoutHamburgerButton")

local v8 = {
	shouldShowLeftHeader = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Utils/shouldShowLeftHeader"),
	sendMoreLegacyAndFlyoutItemClickEvent = 0,
	logCTAChangeMorePageFlyoutButtonTextExposure = 0
}

local v9 = if fFlagSendLogOutClickTelemetry then require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Analytics/FlyoutAnalytics").sendMoreLegacyAndFlyoutItemClickEvent else nil
v8.sendMoreLegacyAndFlyoutItemClickEvent = v9

local v10 = if fFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled then require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Utils/logCTAChangeMorePageFlyoutButtonTextExposure") else nil
v8.logCTAChangeMorePageFlyoutButtonTextExposure = v10

local v12 = if fFlagEnableFlyoutNavRailBumperNavigation or fFlagFlyoutUseOpenHook then require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Hooks/useOpenFlyoutSidePanel") else nil

local v13 = if fFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Hooks/useFriendRequestsBadgeCount") else nil
return {
	Components = v6,
	Utils = v8,
	Hooks = { useOpenFlyoutSidePanel = v12, useFriendRequestsBadgeCount = v13 },
	FlyoutScrollAwayControl = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/FlyoutScrollAwayControl")
}
