local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupSidebarSdui
local fFlagEnableGroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupOverviewPane

local v5 = {
	useGroupsListData = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useGroupsListData"),
	useMembersFollowersLabel = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useMembersFollowersLabel"),
	useGroupsAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useGroupsAnalytics"),
	useFocusReturn = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useFocusReturn"),
	useGroupHeaderBackAction = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useGroupHeaderBackAction"),
	useWebViewReturn = 0,
	useFocusSignal = 0
}

local v6 = if fFlagEnableGroupOverviewPane and fFlagEnableGroupSidebarSdui then require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useWebViewReturn") else nil
v5.useWebViewReturn = v6

v5.useFocusSignal = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Hooks/useFocusSignal")
return v5
