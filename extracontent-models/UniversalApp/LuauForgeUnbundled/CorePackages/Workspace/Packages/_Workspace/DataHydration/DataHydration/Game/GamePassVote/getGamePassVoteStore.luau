local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Signals")

local createGamePassVoteStore = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePassVote/createGamePassVoteStore")

return Signals.createComputed(function()
	return createGamePassVoteStore()
end)
