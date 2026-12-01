require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local useTurnStepCounterViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useTurnStepCounterViewModel")

local function TurnStepCounter(p2): nil
	useTurnStepCounterViewModel(p2)
	return nil
end

return TurnStepCounter
