local script2 = script
local parent = script:FindFirstAncestor("Groups").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableGroupOverviewPane = SharedFlags2.FFlagEnableGroupOverviewPane

local Hooks = {
	useGroupsListData = require(script2.useGroupsListData),
	useMembersFollowersLabel = require(script2.useMembersFollowersLabel),
	useGroupsAnalytics = require(script2.useGroupsAnalytics),
	useFocusReturn = require(script2.useFocusReturn),
	useGroupHeaderBackAction = require(script2.useGroupHeaderBackAction),
	useWebViewReturn = 0,
	useFocusSignal = 0
}
local useWebViewReturn

if FFlagEnableGroupOverviewPane and FFlagEnableGroupSidebarSdui then
	useWebViewReturn = require(script2.useWebViewReturn)
end

Hooks.useWebViewReturn = useWebViewReturn

Hooks.useFocusSignal = require(script2.useFocusSignal)
return Hooks
