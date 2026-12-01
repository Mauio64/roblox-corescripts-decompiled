local parent = script:FindFirstAncestor("DataHydration").Parent

local Signals = require(parent.Signals)

local createGamePassVoteStore = require(script.Parent.createGamePassVoteStore)

return Signals.createComputed(function()
	return createGamePassVoteStore()
end)
