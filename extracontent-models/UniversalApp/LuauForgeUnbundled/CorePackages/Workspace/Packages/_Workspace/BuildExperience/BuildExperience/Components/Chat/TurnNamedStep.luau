require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local useTurnNamedStepViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useTurnNamedStepViewModel")

local function TurnNamedStep(p2): nil
	useTurnNamedStepViewModel(p2)
	return nil
end

return TurnNamedStep
