local parent = script:FindFirstAncestor("GameInvite").Parent

require(parent.DataHydration)

local isInCurrentExperience = require(script.Parent.isInCurrentExperience)
local isInThisServer = require(script.Parent.isInThisServer)

local function isJoinVisible(p, p2: string)
	return p ~= nil and p.gameId ~= "" and isInCurrentExperience(p) and not isInThisServer(p, p2)
end

return isJoinVisible
