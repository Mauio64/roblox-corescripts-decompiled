local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local TurnWorkHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnWorkHeader")
local useTurnWorkHeaderViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useTurnWorkHeaderViewModel")

local function TurnWorkHeaderContainer(props)
	local v5 = useTurnWorkHeaderViewModel(props)
	return React.createElement(TurnWorkHeader, {
		LayoutOrder = props.LayoutOrder,
		text = v5.text,
		isExpanded = props.isExpanded,
		onActivated = props.onActivated,
		summaryRef = props.summaryRef
	})
end

return TurnWorkHeaderContainer
