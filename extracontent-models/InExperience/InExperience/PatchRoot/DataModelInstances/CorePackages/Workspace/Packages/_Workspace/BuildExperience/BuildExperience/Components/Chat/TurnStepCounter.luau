local parent = script:FindFirstAncestor("BuildExperience").Parent

require(parent.React)

local useTurnStepCounterViewModel = require(script.Parent.useTurnStepCounterViewModel)

local function TurnStepCounter(p): nil
	useTurnStepCounterViewModel(p)
	return nil
end

return TurnStepCounter
