local parent = script:FindFirstAncestor("BuildExperience").Parent

local React = require(parent.React)

local TurnWorkHeader = require(script.Parent.TurnWorkHeader)
local useTurnWorkHeaderViewModel = require(script.Parent.useTurnWorkHeaderViewModel)

local function TurnWorkHeaderContainer(props)
	local v = useTurnWorkHeaderViewModel(props)
	return React.createElement(TurnWorkHeader, {
		LayoutOrder = props.LayoutOrder,
		text = v.text,
		isExpanded = props.isExpanded,
		onActivated = props.onActivated,
		summaryRef = props.summaryRef
	})
end

return TurnWorkHeaderContainer
