local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/getLocalUserId")

local friendsCallingPhase = Enum.FriendsCallingPhase

local function isRingingForSomeoneElse(p2): boolean
	local initiatorUserId = p2.initiatorUserId
	return p2.phase == friendsCallingPhase.Ringing and initiatorUserId ~= 0 and initiatorUserId ~= getLocalUserId()
end

return isRingingForSomeoneElse
