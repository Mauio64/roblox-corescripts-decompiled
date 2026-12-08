local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local parent = GenericAbuseReporting.Parent

local Dash = require(parent.Dash)
local React = require(parent.React)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
local SegmentedTabs = require(GenericAbuseReporting.BeduiV2.Components.SegmentedTabs)
local ListNodeV2 = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ListNodeV2)
require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local v = {}

local function tabHasItem(p, p2: string?): boolean
	if not p or not p2 or type(p.items) ~= "table" then
		return false
	end

	for _, item in p.items do
		if type(item) == "table" and item.id == p2 then
			return true
		end
	end

	return false
end

local function getInitialTabId(tabs, initialValue: string?)
	if initialValue then
		for _, item in tabs do
			if tabHasItem(item, initialValue) then
				return item.id
			end
		end
	end

	return if tabs[1] then tabs[1].id else nil
end

local function TabListNode(p)
	local tabs = p.tabs
	local state, setState = React.useState(function()
		return getInitialTabId(tabs, p.initialValue)
	end)

	local v2 = Dash.find(tabs, function(p2): boolean
		return p2.id == state
	end) or tabs[1]

	local createElement = React.createElement

	local join = Dash.join
	local selectionResetKey

	if v2 then
		selectionResetKey = v2.id
	end

	local v3 = {
		selectionResetKey = selectionResetKey,
		tabs = Dash.None,
		initialValue = 0,
		items = 0,
		footerItems = 0,
		errorText = "",
		retryButtonText = "",
		listControls = 0
	}
	local initialValue

	if tabHasItem(v2, p.initialValue) then
		initialValue = p.initialValue
	else
		initialValue = Dash.None
	end

	v3.initialValue = initialValue
	local items = if v2 then v2.items else v
	v3.items = items
	local footerItems

	if v2 then
		footerItems = v2.footerItems
	end

	v3.footerItems = footerItems
	local listControls

	if v2 and #tabs >= 2 then
		listControls = React.createElement(SegmentedTabs, {
			tabs = tabs,
			activeTabId = v2.id,
			onActivated = setState
		})
	end

	v3.listControls = listControls
	return createElement(ListNodeV2, join(p, v3))
end

return TabListNode
