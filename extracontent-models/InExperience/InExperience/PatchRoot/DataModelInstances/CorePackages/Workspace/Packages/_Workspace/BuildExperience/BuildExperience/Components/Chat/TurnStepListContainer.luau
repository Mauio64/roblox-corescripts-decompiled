local parent = script:FindFirstAncestor("BuildExperience").Parent

local React = require(parent.React)

local TurnStepList = require(script.Parent.TurnStepList)
local useTurnStepListViewModel = require(script.Parent.useTurnStepListViewModel)

local function TurnStepListContainer(p)
	local v = useTurnStepListViewModel(p)

	return React.createElement(TurnStepList, { LayoutOrder = p.LayoutOrder, rows = v.rows })
end

return TurnStepListContainer
