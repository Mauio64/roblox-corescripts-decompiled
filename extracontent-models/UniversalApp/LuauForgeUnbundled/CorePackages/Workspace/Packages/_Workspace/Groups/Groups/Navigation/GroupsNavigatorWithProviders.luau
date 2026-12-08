local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")

local module2 = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupsPage")
local fFlagEnableGroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupOverviewPane
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupSidebarSdui

local v5 = nil
local v6 = nil
local v7 = if fFlagEnableGroupOverviewPane then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/GroupsNavigator") else nil
local v8 = if fFlagEnableGroupOverviewPane then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/GroupsRoutes") else nil
local v9 = if fFlagEnableGroupOverviewPane then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useIsCompactTouch") else nil
local useGroupsWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/useGroupsWrapperContext")
local initializeGroupsAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/initializeGroupsAnalytics")
local GroupsAnalyticsContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/GroupsAnalyticsContext")

local function GroupsWithContext(p2)
	local v10 = useGroupsWrapperContext()

	if fFlagEnableGroupSidebarSdui then
		v5 = v5 or require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/GroupSidebarProvider")
		v6 = v6 or require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig").isValidGroupId
	end

	if fFlagEnableGroupOverviewPane then
		local v11 = v9()
		local ref = React.useRef(nil)
		React.useEffect(function()
			if v10.groupId == nil then
				ref.current = nil
				return
			end

			if v10.expandedBranch then
				return
			end

			if p2.navigation and v11 and ref.current ~= v10.groupId then
				ref.current = v10.groupId
				p2.navigation.navigate(v8.GroupOverviewPane, {
					groupId = v10.groupId,
					source = v10.groupOverviewPaneSource
				})
			end
		end, {
			v10.groupId,
			v10.groupOverviewPaneSource,
			v10.expandedBranch,
			p2.navigation,
			v11
		})
	end

	local v11 = React.useMemo(function()
		local v12 = initializeGroupsAnalytics()
		v12.updateInfoForAllEvents({ userId = v10.userId })

		return v12
	end, { v10.userId })
	local v12

	if fFlagEnableGroupSidebarSdui then
		v12 = React.useMemo(function()
			if not v6(v10.groupId) then
				return nil
			end

			local set = { [`group:{v10.groupId}`] = true }

			if v10.expandedBranch == "posts" then
				set[`forums:{v10.groupId}`] = true
			end

			return set
		end, { v10.expandedBranch, v10.groupId })
	end

	local v13

	if fFlagEnableGroupOverviewPane then
		v13 = { GroupsContent = React.createElement(v7, p2) }
	else
		v13 = {
			GroupsPage = React.createElement(module2, p2)
		}
	end

	local createElement = React.createElement
	local provider = GroupsAnalyticsContext.Provider

	if fFlagEnableGroupSidebarSdui then
		local createElement2 = React.createElement
		local v15 = v5
		local v16 = {
			resetKey = `{v10.userId}:{v10.groupId or "primary"}:{v10.expandedBranch or ""}`,
			initialGroupId = 0,
			initialExpanded = 0,
			revealGroupId = 0,
			enterFrom = 0
		}

		local v17 = if not v10.expandedBranch then v10.groupId else nil
		v16.initialGroupId = v17
		v16.initialExpanded = v12
		v16.revealGroupId = v10.groupId
		v16.enterFrom = v10.enterFrom
		v13 = createElement2(v15, v16, v13)
	end

	return createElement(provider, { value = v11 }, v13)
end

if not fFlagEnableGroupOverviewPane then
	return GroupsWithContext
end

local extended = React.PureComponent:extend("GroupsNavigatorWithProviders")

function extended.render(p2)
	return React.createElement(GroupsWithContext, p2.props)
end

extended.router = v7.router

return extended
