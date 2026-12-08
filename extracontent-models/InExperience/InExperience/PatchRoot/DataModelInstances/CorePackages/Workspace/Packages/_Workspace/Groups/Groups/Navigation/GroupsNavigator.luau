local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Navigation = require(parent.Navigation)
local React = require(parent.React)
local RoactNavigation = require(parent.RoactNavigation)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableGroupHeader = SharedFlags2.FFlagEnableGroupHeader
local FFlagEnableCommunityVerificationModal = require(parent.ProfilePlatform.FFlagEnableCommunityVerificationModal)

local constants = require(Groups.Common.constants)
local GroupOverviewPane = require(Groups.Components.GroupOverviewPane)

local v = nil
local GroupsPage = require(Groups.Components.GroupsPage)
local useGroupHeaderBackAction = require(Groups.Hooks.useGroupHeaderBackAction)
local GroupsRoutes = require(script.Parent.GroupsRoutes)
local useGroupOverviewRouteViewModel = require(script.Parent.useGroupOverviewRouteViewModel)
local getGroupsTransitionConfig = require(script.Parent.getGroupsTransitionConfig)

local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

local function renderGroupsPage(_)
	return React.createElement(GroupsPage)
end

local function GroupOverviewRoute(p)
	v = v or require(Groups.Components.GroupPageFrame)
	local navigation = p.navigation
	local param = navigation.getParam("groupId", nil)
	local param2 = navigation.getParam("source", nil)

	local v2 = useGroupOverviewRouteViewModel(param)

	return React.createElement(v, {
		groupId = v2.groupId,
		locationTab = constants.OVERVIEW_LOCATION_TAB,
		enterFrom = param2,
		title = v2.title,
		includeNavigationHeaderBar = true,
		onCloseActivated = navigation.goBack
	}, {
		Pane = React.createElement(GroupOverviewPane, { groupId = param, source = param2 })
	})
end

local function renderGroupOverviewPane(p)
	return React.createElement(GroupOverviewPane, { navigation = p.navigation })
end

local function CommunityVerificationModalRoute(p)
	local navigation = p.navigation

	local ref = useGroupHeaderBackAction(
		"CommunityVerificationModalBack",
		Navigation.useEarlyIsFocused(),
		navigation.goBack
	)

	local createElement = React.createElement
	local v2 = { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ref = ref }

	local createElement2 = React.createElement
	local v3 = {
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		isIsolated = true
	}

	local createElement3 = React.createElement
	local CommunityVerificationModal = require(parent.ProfilePlatform.CommunityVerificationModal)
	return createElement("Frame", v2, {
		FocusRoot = createElement2(FocusRoot, v3, {
			Alert = createElement3(CommunityVerificationModal, {
				disabledReason = navigation.getParam("disabledReason", nil)
			})
		})
	})
end

local v3 = {
	[GroupsRoutes.GroupsPage] = { screen = renderGroupsPage }
}

local groupOverviewPane = GroupsRoutes.GroupOverviewPane

if not FFlagEnableGroupHeader then
	GroupOverviewRoute = renderGroupOverviewPane
end

local v2 = {
	v3,
	{
		[groupOverviewPane] = {
			screen = GroupOverviewRoute,
			navigationOptions = { disableBackButton = false }
		}
	}
}

if FFlagEnableGroupHeader and FFlagEnableCommunityVerificationModal then
	local v4 = {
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
	table.insert(v2, v4)
end

local createRobloxStackNavigator = RoactNavigation.createRobloxStackNavigator
local v4 = {
	initialRouteName = GroupsRoutes.GroupsPage,
	keepVisitedScreensMounted = false,
	backBehavior = RoactNavigation.BackBehavior.History,
	transitionConfig = 0
}

if not FFlagEnableGroupSidebarSdui then
	getGroupsTransitionConfig = nil
end

v4.transitionConfig = getGroupsTransitionConfig
return createRobloxStackNavigator(v2, v4)
