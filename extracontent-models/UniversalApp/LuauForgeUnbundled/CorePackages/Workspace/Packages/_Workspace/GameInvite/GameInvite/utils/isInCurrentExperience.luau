local inGame = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/DataHydration").Presence.PresenceEnums.PresenceType.InGame

local function isInCurrentExperience(p2): boolean
	if p2 == nil or p2.userPresenceType ~= inGame or p2.universeId == "" then
		return false
	end

	local gameId = tostring(game.GameId)
	return gameId ~= "" and gameId ~= "0" and p2.universeId == gameId
end

return isInCurrentExperience
