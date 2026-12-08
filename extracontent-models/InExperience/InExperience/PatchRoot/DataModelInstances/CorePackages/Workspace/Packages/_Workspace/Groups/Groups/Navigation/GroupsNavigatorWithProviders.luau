local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local React = require(parent.React)

local GroupsPage = require(Groups.Components.GroupsPage)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags2.FFlagEnableGroupSidebarSdui

local v = nil
local v2 = nil
local GroupsNavigator

if FFlagEnableGroupOverviewPane then
	GroupsNavigator = require(script.Parent.GroupsNavigator)
else
	GroupsNavigator = nil
end

local GroupsRoutes

if FFlagEnableGroupOverviewPane then
	GroupsRoutes = require(script.Parent.GroupsRoutes)
else
	GroupsRoutes = nil
end

local useIsCompactTouch

if FFlagEnableGroupOverviewPane then
	useIsCompactTouch = require(Groups.Hooks.useIsCompactTouch)
else
	useIsCompactTouch = nil
end

local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local initializeGroupsAnalytics = require(Groups.Analytics.initializeGroupsAnalytics)
local GroupsAnalyticsContext = require(Groups.Analytics.GroupsAnalyticsContext)

local function GroupsWithContext(p)
	local v3 = useGroupsWrapperContext()

	if FFlagEnableGroupSidebarSdui then
		v = v or require(Groups.Contexts.GroupSidebarProvider)
		local v4 = v2

		if not v4 then
			local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
			v4 = getGroupSduiPageConfig.isValidGroupId
		end

		v2 = v4
	end

	if FFlagEnableGroupOverviewPane then
		local v4 = useIsCompactTouch()
		local ref = React.useRef(nil)
		React.useEffect(function()
			if v3.groupId == nil then
				ref.current = nil
				return
			end

			if v3.expandedBranch then
				return
			end

			if p.navigation and v4 and ref.current ~= v3.groupId then
				ref.current = v3.groupId
				p.navigation.navigate(GroupsRoutes.GroupOverviewPane, {
					groupId = v3.groupId,
					source = v3.groupOverviewPaneSource
				})
			end
		end, { v3.groupId, v3.groupOverviewPaneSource, v3.expandedBranch, p.navigation, v4 })
	end

	local v4 = React.useMemo(function()
		local v4 = initializeGroupsAnalytics()
		v4.updateInfoForAllEvents({ userId = v3.userId })

		return v4
	end, { v3.userId })
	local initialExpanded

	if FFlagEnableGroupSidebarSdui then
		initialExpanded = React.useMemo(function()
			if not v2(v3.groupId) then
				return nil
			end

			local set = { [`group:{v3.groupId}`] = true }

			if v3.expandedBranch == "posts" then
				set[`forums:{v3.groupId}`] = true
			end

			return set
		end, { v3.expandedBranch, v3.groupId })
	end

	local v5

	if FFlagEnableGroupOverviewPane then
		v5 = {
			GroupsContent = React.createElement(GroupsNavigator, p)
		}
	else
		v5 = {
			GroupsPage = React.createElement(GroupsPage, p)
		}
	end

	local createElement = React.createElement
	local provider = GroupsAnalyticsContext.Provider

	if FFlagEnableGroupSidebarSdui then
		local createElement2 = React.createElement
		local v6 = v
		local v7 = {
			resetKey = `{v3.userId}:{v3.groupId or "primary"}:{v3.expandedBranch or ""}`,
			initialGroupId = 0,
			initialExpanded = 0,
			revealGroupId = 0,
			enterFrom = 0
		}
		local initialGroupId

		if not v3.expandedBranch then
			initialGroupId = v3.groupId
		end

		v7.initialGroupId = initialGroupId
		v7.initialExpanded = initialExpanded
		v7.revealGroupId = v3.groupId
		v7.enterFrom = v3.enterFrom
		v5 = createElement2(v6, v7, v5)
	end

	return createElement(provider, { value = v4 }, v5)
end

if not FFlagEnableGroupOverviewPane then
	return GroupsWithContext
end

local extended = React.PureComponent:extend("GroupsNavigatorWithProviders")

function extended.render(p)
	return React.createElement(GroupsWithContext, p.props)
end

extended.router = GroupsNavigator.router

return extended
