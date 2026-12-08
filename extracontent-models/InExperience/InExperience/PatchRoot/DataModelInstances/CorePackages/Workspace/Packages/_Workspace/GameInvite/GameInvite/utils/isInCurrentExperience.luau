local parent = script:FindFirstAncestor("GameInvite").Parent

local DataHydration = require(parent.DataHydration)

local InGame = DataHydration.Presence.PresenceEnums.PresenceType.InGame

local function isInCurrentExperience(p): boolean
	if p == nil or p.userPresenceType ~= InGame or p.universeId == "" then
		return false
	end

	local gameId = tostring(game.GameId)
	return gameId ~= "" and gameId ~= "0" and p.universeId == gameId
end

return isInCurrentExperience
