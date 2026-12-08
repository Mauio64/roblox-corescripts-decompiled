local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/FocusNavigationUtils")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Navigation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/RoactNavigation")
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupSidebarSdui
local fFlagEnableGroupHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupHeader
local FFlagEnableCommunityVerificationModal = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/ProfilePlatform/FFlagEnableCommunityVerificationModal")

local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")
local GroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupOverviewPane")

local v5 = nil
local GroupsPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupsPage")
local useGroupHeaderBackAction = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useGroupHeaderBackAction")
local GroupsRoutes = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/GroupsRoutes")
local useGroupOverviewRouteViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/useGroupOverviewRouteViewModel")
local getGroupsTransitionConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/getGroupsTransitionConfig")

local focusRoot = FocusNavigationUtils.FocusRoot
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

local function renderGroupsPage(p2)
	return React.createElement(GroupsPage)
end

local function GroupOverviewRoute(p2)
	v5 = v5 or require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupPageFrame")
	local navigation = p2.navigation
	local param = navigation.getParam("groupId", nil)
	local param2 = navigation.getParam("source", nil)

	local v6 = useGroupOverviewRouteViewModel(param)

	return React.createElement(v5, {
		groupId = v6.groupId,
		locationTab = constants.OVERVIEW_LOCATION_TAB,
		enterFrom = param2,
		title = v6.title,
		includeNavigationHeaderBar = true,
		onCloseActivated = navigation.goBack
	}, {
		Pane = React.createElement(GroupOverviewPane, { groupId = param, source = param2 })
	})
end

local function renderGroupOverviewPane(p2)
	return React.createElement(GroupOverviewPane, { navigation = p2.navigation })
end

local function CommunityVerificationModalRoute(p2)
	local navigation = p2.navigation

	local v7 = useGroupHeaderBackAction("CommunityVerificationModalBack", Navigation.useEarlyIsFocused(), navigation.goBack)

	return React.createElement(
		"Frame",
		{ Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ref = v7 },
		{
			FocusRoot = React.createElement(
				focusRoot,
				{
					surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
					isAutoFocusRoot = true,
					isIsolated = true
				},
				{
					Alert = React.createElement(require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/ProfilePlatform/CommunityVerificationModal"), {
						disabledReason = navigation.getParam("disabledReason", nil)
					})
				}
			)
		}
	)
end

local v7 = {
	[GroupsRoutes.GroupsPage] = { screen = renderGroupsPage }
}

local groupOverviewPane = GroupsRoutes.GroupOverviewPane

if not fFlagEnableGroupHeader then
	GroupOverviewRoute = renderGroupOverviewPane
end

local v6 = {
	v7,
	{
		[groupOverviewPane] = {
			screen = GroupOverviewRoute,
			navigationOptions = { disableBackButton = false }
		}
	}
}

if fFlagEnableGroupHeader and FFlagEnableCommunityVerificationModal then
	local v10 = {
		[GroupsRoutes.CommunityVerificationModal] = {
			screen = CommunityVerificationModalRoute,
			navigationOptions = {
				overlayEnabled = true,
				transparent = true,
				overlayTransparency = 0.5,
				absorbInput = true
			}
		}
	}
	table.insert(v6, v10)
end

local createRobloxStackNavigator = RoactNavigation.createRobloxStackNavigator
local v10 = {
	initialRouteName = GroupsRoutes.GroupsPage,
	keepVisitedScreensMounted = false,
	backBehavior = RoactNavigation.BackBehavior.History,
	transitionConfig = 0
}

if not fFlagEnableGroupSidebarSdui then
	getGroupsTransitionConfig = nil
end

v10.transitionConfig = getGroupsTransitionConfig
return createRobloxStackNavigator(v6, v10)
