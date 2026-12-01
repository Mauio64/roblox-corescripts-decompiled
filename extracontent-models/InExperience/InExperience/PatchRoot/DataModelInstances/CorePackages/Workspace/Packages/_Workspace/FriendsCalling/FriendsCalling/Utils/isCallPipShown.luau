local FriendsCalling = script:FindFirstAncestor("FriendsCalling")

local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)

local FriendsCallingPhase = Enum.FriendsCallingPhase

local function isRingingForSomeoneElse(p): boolean -- 1 equivalent call inferred from this helper
	local initiatorUserId = p.initiatorUserId
	return p.phase == FriendsCallingPhase.Ringing and initiatorUserId ~= 0 and initiatorUserId ~= getLocalUserId()
end

local function isCallPipShown(p): boolean
	return p ~= nil and not isRingingForSomeoneElse(p) -- inferred equivalent call
end

return isCallPipShown
