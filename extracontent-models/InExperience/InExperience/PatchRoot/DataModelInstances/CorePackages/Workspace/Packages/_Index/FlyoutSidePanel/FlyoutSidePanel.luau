local parent = script.Parent
local RoactUtils = require(parent.RoactUtils)
local createLazyComponent = RoactUtils.Components.createLazyComponent
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableHomeRobloxLogo = SharedFlags.FFlagEnableHomeRobloxLogo
local FFlagEnableFlyoutNavRailBumperNavigation = SharedFlags.FFlagEnableFlyoutNavRailBumperNavigation
local FFlagFlyoutUseOpenHook = SharedFlags.FFlagFlyoutUseOpenHook
local FFlagSendLogOutClickTelemetry = SharedFlags.FFlagSendLogOutClickTelemetry
local FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled = SharedFlags.FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled

local FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = SharedFlags.FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore

local components = {
	FlyoutSidePanelComponent = createLazyComponent(function()
		return require(script.Components.FlyoutSidePanelComponent)
	end),
	FlyoutProfileCard = createLazyComponent(function()
		return require(script.Components.FlyoutProfileCard)
	end),
	FlyoutLeftHeader = require(script.Components.FlyoutLeftHeader),
	FlyoutStatusListener = 0,
	FlyoutHamburgerButton = 0
}
local flyoutStatusListener

if not FFlagEnableHomeRobloxLogo then
	flyoutStatusListener = require(script.Components.FlyoutStatusListener)
end

components.FlyoutStatusListener = flyoutStatusListener
components.FlyoutHamburgerButton = require(script.Components.FlyoutHamburgerButton)

local utils = {
	shouldShowLeftHeader = require(script.Utils.shouldShowLeftHeader),
	sendMoreLegacyAndFlyoutItemClickEvent = 0,
	logCTAChangeMorePageFlyoutButtonTextExposure = 0
}
local sendMoreLegacyAndFlyoutItemClickEvent

if FFlagSendLogOutClickTelemetry then
	local FlyoutAnalytics = require(script.Analytics.FlyoutAnalytics)
	sendMoreLegacyAndFlyoutItemClickEvent = FlyoutAnalytics.sendMoreLegacyAndFlyoutItemClickEvent
end

utils.sendMoreLegacyAndFlyoutItemClickEvent = sendMoreLegacyAndFlyoutItemClickEvent
local logCTAChangeMorePageFlyoutButtonTextExposure

if FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled then
	logCTAChangeMorePageFlyoutButtonTextExposure = require(script.Utils.logCTAChangeMorePageFlyoutButtonTextExposure)
end

utils.logCTAChangeMorePageFlyoutButtonTextExposure = logCTAChangeMorePageFlyoutButtonTextExposure
local useOpenFlyoutSidePanel

if FFlagEnableFlyoutNavRailBumperNavigation or FFlagFlyoutUseOpenHook then
	useOpenFlyoutSidePanel = require(script.Hooks.useOpenFlyoutSidePanel)
end

local useFriendRequestsBadgeCount

if FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
	useFriendRequestsBadgeCount = require(script.Hooks.useFriendRequestsBadgeCount)
end

return {
	Components = components,
	Utils = utils,
	Hooks = {
		useOpenFlyoutSidePanel = useOpenFlyoutSidePanel,
		useFriendRequestsBadgeCount = useFriendRequestsBadgeCount
	},
	FlyoutScrollAwayControl = require(script.FlyoutScrollAwayControl),
	["jest.config"] = script["jest.config"]
}
