local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/getLocalUserId")

local friendsCallingPhase = Enum.FriendsCallingPhase

local function isRingingForSomeoneElse(p2): boolean
	local initiatorUserId = p2.initiatorUserId
	return p2.phase == friendsCallingPhase.Ringing and initiatorUserId ~= 0 and initiatorUserId ~= getLocalUserId()
end

local function isCallPipShown(p2)
	local v5

	if p2 == nil then
		v5 = false
	else
		local initiatorUserId = p2.initiatorUserId
		v5 = p2.phase ~= friendsCallingPhase.Ringing or initiatorUserId == 0 or initiatorUserId == getLocalUserId()
	end

	return v5
end

return isCallPipShown
