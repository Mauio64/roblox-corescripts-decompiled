local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local TurnStepList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnStepList")
local useTurnStepListViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useTurnStepListViewModel")

local function TurnStepListContainer(p2)
	local v5 = useTurnStepListViewModel(p2)

	return React.createElement(TurnStepList, {
		LayoutOrder = p2.LayoutOrder,
		rows = v5.rows
	})
end

return TurnStepListContainer
