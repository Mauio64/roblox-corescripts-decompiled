local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local parent = GenericAbuseReporting.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
local arTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation)
local useArTranslation = arTranslation.useArTranslation

local function SegmentedTabs(props)
	local v = useTokens()
	local translateIntoString = useArTranslation().translateIntoString
	local onActivated = props.onActivated

	local children = {}

	for k, tab in props.tabs do
		local v2 = tab.id == props.activeTabId
		local id = tab.id
		local createElement = React.createElement
		local v3 = {
			testId = `--trust-and-safety-generic-abuse-reporting-list-tab-{tab.id}`,
			LayoutOrder = k,
			backgroundStyle = 0,
			stateLayer = 0,
			onActivated = 0,
			tag = "row align-x-center align-y-center fill size-0-full padding-small radius-small"
		}
		local backgroundStyle

		if v2 then
			backgroundStyle = v.Color.Shift.Shift_400
		end

		v3.backgroundStyle = backgroundStyle
		v3.stateLayer = v2 and { affordance = StateLayerAffordance.None } or nil
		function v3.onActivated()
			onActivated(tab.id)
		end

		children[id] = createElement(View, v3, {
			Label = React.createElement(Text, {
				Text = translateIntoString(tab.label),
				tag = "auto-xy text-body-medium text-truncate-end content-emphasis"
			})
		})
	end

	return React.createElement(
		View,
		{
			tag = "row align-y-center gap-xsmall size-full-1000 padding-xsmall radius-medium bg-surface-300"
		},
		children
	)
end

return React.memo(SegmentedTabs)
