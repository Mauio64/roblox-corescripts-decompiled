local presenceTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SocialCommon").Enums.PresenceTypes

local UniverseSource = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Enums/UniverseSource")

local function resolveGameJoinCardUniverse(p2, p3, p4, p5)
	local v5 = p5 == nil and "" or tostring(p5)

	if p4 == presenceTypes.InGame and v5 ~= "" then
		return { universeId = v5, source = UniverseSource.Presence }
	end

	if p2 == true and p3 ~= nil and p3 ~= "" then
		return { universeId = p3, source = UniverseSource.Coplay }
	end

	return { universeId = v5, source = UniverseSource.Presence }
end

return resolveGameJoinCardUniverse
