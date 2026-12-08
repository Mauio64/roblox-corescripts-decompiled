require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/FriendsMenu")
local userModel = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/UserLib").Models.UserModel

local function isFriendInCurrentExperience(p2, p3): boolean
	if p3 == "" or p3 == "0" then
		return false
	end

	local universeId = if p2.universeId ~= nil then tostring(p2.universeId) else nil
	return p2.presence == userModel.PresenceType.IN_GAME and universeId == p3
end

local function hidePresenceInOtherExperience(list, p2)
	local result = table.create(#list)

	for k, item in list do
		local v5

		if p2 == "" or p2 == "0" then
			v5 = false
		else
			local universeId = if item.universeId ~= nil then tostring(item.universeId) else nil
			v5 = item.presence == userModel.PresenceType.IN_GAME and universeId == p2
		end

		if v5 then
			table.insert(result, item)
		else
			local clone = table.clone(item)
			clone.presence = userModel.PresenceType.OFFLINE
			clone.lastLocation = ""
			table.insert(result, clone)
		end
	end

	return result
end

return hidePresenceInOtherExperience
