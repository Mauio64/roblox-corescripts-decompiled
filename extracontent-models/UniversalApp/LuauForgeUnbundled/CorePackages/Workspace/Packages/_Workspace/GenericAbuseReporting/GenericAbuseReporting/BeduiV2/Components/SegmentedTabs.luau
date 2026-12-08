local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/React")

local stateLayerAffordance = Foundation.Enums.StateLayerAffordance
local text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local view = Foundation.View

require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/BeduiV2/Hooks/AbuseSheetFlow/AbuseSheetFlowTypes")
local useArTranslation = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/BeduiV2/Utils/Translate/arTranslation").useArTranslation

local function SegmentedTabs(props)
	local v5 = useTokens()
	local translateIntoString = useArTranslation().translateIntoString
	local onActivated = props.onActivated

	local children = {}

	for k, tab in props.tabs do
		local v6 = tab.id == props.activeTabId
		local id = tab.id
		local createElement = React.createElement
		local v8 = {
			testId = `--trust-and-safety-generic-abuse-reporting-list-tab-{tab.id}`,
			LayoutOrder = k,
			backgroundStyle = 0,
			stateLayer = 0,
			onActivated = 0,
			tag = "row align-x-center align-y-center fill size-0-full padding-small radius-small"
		}

		local v9 = if v6 then v5.Color.Shift.Shift_400 else nil
		v8.backgroundStyle = v9
		v8.stateLayer = v6 and { affordance = stateLayerAffordance.None } or nil
		function v8.onActivated()
			onActivated(tab.id)
		end

		children[id] = createElement(view, v8, {
			Label = React.createElement(text, {
				Text = translateIntoString(tab.label),
				tag = "auto-xy text-body-medium text-truncate-end content-emphasis"
			})
		})
	end

	return React.createElement(
		view,
		{
			tag = "row align-y-center gap-xsmall size-full-1000 padding-xsmall radius-medium bg-surface-300"
		},
		children
	)
end

return React.memo(SegmentedTabs)
