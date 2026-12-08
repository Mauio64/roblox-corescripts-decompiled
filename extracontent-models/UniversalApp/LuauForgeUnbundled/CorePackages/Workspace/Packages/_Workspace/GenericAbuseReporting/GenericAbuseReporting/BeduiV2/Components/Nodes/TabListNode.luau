local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/Dash")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/BeduiV2/Hooks/AbuseSheetFlow/AbuseSheetFlowTypes")
local SegmentedTabs = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/BeduiV2/Components/SegmentedTabs")
local ListNodeV2 = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/BeduiV2/Components/Nodes/ListNodeV2")
require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/BeduiV2/Utils/Translate/translate")

local v5 = {}

local function tabHasItem(p2, p3): boolean
	if not p2 or not p3 or type(p2.items) ~= "table" then
		return false
	end

	for k, item in p2.items do
		if type(item) == "table" and item.id == p3 then
			return true
		end
	end

	return false
end

local function getInitialTabId(tabs, initialValue)
	if initialValue then
		for k, item in tabs do
			if tabHasItem(item, initialValue) then
				return item.id
			end
		end
	end

	if tabs[1] then
		return tabs[1].id
	end

	return nil
end

local function TabListNode(p2)
	local tabs = p2.tabs
	local state, setState = React.useState(function()
		return getInitialTabId(tabs, p2.initialValue)
	end)

	local v6 = Dash.find(tabs, function(p3): boolean
		return p3.id == state
	end) or tabs[1]

	local createElement = React.createElement

	local join = Dash.join
	local v9 = if v6 then v6.id else nil
	local v8 = {
		selectionResetKey = v9,
		tabs = Dash.None,
		initialValue = 0,
		items = 0,
		footerItems = 0,
		errorText = "",
		retryButtonText = "",
		listControls = 0
	}
	local v10 = if tabHasItem(v6, p2.initialValue) then p2.initialValue else Dash.None
	v8.initialValue = v10
	local v11 = if v6 then v6.items else v5
	v8.items = v11
	local v12 = if v6 then v6.footerItems else nil
	v8.footerItems = v12

	local v13 = if v6 and #tabs >= 2 then React.createElement(SegmentedTabs, {
		tabs = tabs,
		activeTabId = v6.id,
		onActivated = setState
	}) else nil
	v8.listControls = v13
	return createElement(ListNodeV2, join(p2, v8))
end

return TabListNode
