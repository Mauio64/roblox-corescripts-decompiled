local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local parent = GameJoinCard.Parent

local SocialCommon = require(parent.SocialCommon)
local PresenceTypes = SocialCommon.Enums.PresenceTypes

local UniverseSource = require(GameJoinCard.Enums.UniverseSource)

local function resolveGameJoinCardUniverse(flag: boolean?, universeId: string?, p: string?, p2: string?)
	local universeId2 = p2 == nil and "" or tostring(p2)

	if p == PresenceTypes.InGame and universeId2 ~= "" then
		return { universeId = universeId2, source = UniverseSource.Presence }
	end

	if flag == true and universeId ~= nil and universeId ~= "" then
		return { universeId = universeId, source = UniverseSource.Coplay }
	end

	return { universeId = universeId2, source = UniverseSource.Presence }
end

return resolveGameJoinCardUniverse
