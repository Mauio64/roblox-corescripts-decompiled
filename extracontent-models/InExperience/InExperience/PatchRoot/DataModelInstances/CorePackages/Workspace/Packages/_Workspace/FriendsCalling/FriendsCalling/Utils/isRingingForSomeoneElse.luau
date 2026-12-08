local FriendsCalling = script:FindFirstAncestor("FriendsCalling")

local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)

local FriendsCallingPhase = Enum.FriendsCallingPhase

local function isRingingForSomeoneElse(p): boolean
	local initiatorUserId = p.initiatorUserId
	return p.phase == FriendsCallingPhase.Ringing and initiatorUserId ~= 0 and initiatorUserId ~= getLocalUserId()
end

return isRingingForSomeoneElse
