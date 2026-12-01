require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Navigation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/RoactNavigation")
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupSidebarSdui

local GroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupOverviewPane")
local GroupsPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupsPage")
local GroupsRoutes = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/GroupsRoutes")
local getGroupsTransitionConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/getGroupsTransitionConfig")

local function renderGroupsPage(p2)
	return React.createElement(GroupsPage)
end

local function renderGroupOverviewPane(p2)
	return React.createElement(GroupOverviewPane, { navigation = p2.navigation })
end

local v5 = {
	[GroupsRoutes.GroupsPage] = { screen = renderGroupsPage }
}

local v6 = {
	[GroupsRoutes.GroupOverviewPane] = {
		screen = renderGroupOverviewPane,
		navigationOptions = { disableBackButton = false }
	}
}

local createRobloxStackNavigator = RoactNavigation.createRobloxStackNavigator
local v8 = {
	initialRouteName = GroupsRoutes.GroupsPage,
	keepVisitedScreensMounted = false,
	backBehavior = RoactNavigation.BackBehavior.History,
	transitionConfig = 0
}

if not fFlagEnableGroupSidebarSdui then
	getGroupsTransitionConfig = nil
end

v8.transitionConfig = getGroupsTransitionConfig
return createRobloxStackNavigator({ v5, v6 }, v8)
