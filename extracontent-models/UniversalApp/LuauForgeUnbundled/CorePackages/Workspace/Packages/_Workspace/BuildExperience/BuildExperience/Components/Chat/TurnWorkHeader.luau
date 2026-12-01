local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local icon = Foundation.Icon
local text = Foundation.Text
local view = Foundation.View

local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function TurnWorkHeader(props)
	local v5 = Foundation.Hooks.useTokens()

	local createElement = React.createElement
	local v7 = {
		LayoutOrder = props.LayoutOrder,
		ref = props.summaryRef,
		onActivated = props.onActivated,
		stateLayer = { affordance = stateLayerAffordance.None },
		tag = "row align-y-top gap-xsmall size-full-0 auto-y padding-y-xxsmall",
		testId = "ChatTurnBlock.TurnWork.Header"
	}

	local createElement2 = React.createElement
	local v9 = {
		LayoutOrder = 1,
		Size = UDim2.fromOffset(v5.Size.Size_500, v5.Size.Size_500),
		tag = "align-x-center align-y-center"
	}

	local createElement3 = React.createElement
	local v13 = if props.isExpanded then iconName.ChevronLargeDown else iconName.ChevronLargeRight
	return createElement(view, v7, {
		Marker = createElement2(view, v9, {
			Chevron = createElement3(icon, {
				name = v13,
				size = iconSize.XSmall,
				style = v5.Color.Content.Muted,
				testId = "ChatTurnBlock.TurnWork.Header.Chevron"
			})
		}),
		Label = React.createElement(text, {
			LayoutOrder = 2,
			Text = props.text,
			tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-muted",
			testId = "ChatTurnBlock.TurnWork.Header.Label"
		})
	})
end

return TurnWorkHeader
