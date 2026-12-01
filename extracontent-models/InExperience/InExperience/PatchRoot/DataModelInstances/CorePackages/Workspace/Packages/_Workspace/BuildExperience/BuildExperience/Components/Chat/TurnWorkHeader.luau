local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View

local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function TurnWorkHeader(props)
	local v = Foundation.Hooks.useTokens()

	local createElement = React.createElement
	local v2 = {
		LayoutOrder = props.LayoutOrder,
		ref = props.summaryRef,
		onActivated = props.onActivated,
		stateLayer = { affordance = StateLayerAffordance.None },
		tag = "row align-y-top gap-xsmall size-full-0 auto-y padding-y-xxsmall",
		testId = "ChatTurnBlock.TurnWork.Header"
	}

	local createElement2 = React.createElement
	local v3 = {
		LayoutOrder = 1,
		Size = UDim2.fromOffset(v.Size.Size_500, v.Size.Size_500),
		tag = "align-x-center align-y-center"
	}

	local createElement3 = React.createElement
	local name

	if props.isExpanded then
		name = IconName.ChevronLargeDown
	else
		name = IconName.ChevronLargeRight
	end

	return createElement(View, v2, {
		Marker = createElement2(View, v3, {
			Chevron = createElement3(Icon, {
				name = name,
				size = IconSize.XSmall,
				style = v.Color.Content.Muted,
				testId = "ChatTurnBlock.TurnWork.Header.Chevron"
			})
		}),
		Label = React.createElement(Text, {
			LayoutOrder = 2,
			Text = props.text,
			tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-muted",
			testId = "ChatTurnBlock.TurnWork.Header.Label"
		})
	})
end

return TurnWorkHeader
