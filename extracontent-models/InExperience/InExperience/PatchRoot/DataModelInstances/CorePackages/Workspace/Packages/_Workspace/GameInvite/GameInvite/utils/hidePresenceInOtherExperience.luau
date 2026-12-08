local parent = script:FindFirstAncestor("GameInvite").Parent

require(parent.FriendsMenu)
local UserLib = require(parent.UserLib)
local UserModel = UserLib.Models.UserModel

local function isFriendInCurrentExperience(item, p: string): boolean -- 1 equivalent call inferred from this helper
	if p == "" or p == "0" then
		return false
	end

	local universeId

	if item.universeId ~= nil then
		universeId = tostring(item.universeId)
	end

	return item.presence == UserModel.PresenceType.IN_GAME and universeId == p
end

local function hidePresenceInOtherExperience(list, p: string)
	local result = table.create(#list)

	for _, item in list do
		if isFriendInCurrentExperience(item, p) then -- inferred equivalent call
			table.insert(result, item)
		else
			local clone = table.clone(item)
			clone.presence = UserModel.PresenceType.OFFLINE
			clone.lastLocation = ""
			table.insert(result, clone)
		end
	end

	return result
end

return hidePresenceInOtherExperience
