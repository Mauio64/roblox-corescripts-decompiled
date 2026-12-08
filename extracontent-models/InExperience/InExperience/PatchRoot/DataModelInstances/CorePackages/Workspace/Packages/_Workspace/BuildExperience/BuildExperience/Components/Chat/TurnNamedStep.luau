local parent = script:FindFirstAncestor("BuildExperience").Parent

require(parent.React)

local useTurnNamedStepViewModel = require(script.Parent.useTurnNamedStepViewModel)

local function TurnNamedStep(p): nil
	useTurnNamedStepViewModel(p)
	return nil
end

return TurnNamedStep
