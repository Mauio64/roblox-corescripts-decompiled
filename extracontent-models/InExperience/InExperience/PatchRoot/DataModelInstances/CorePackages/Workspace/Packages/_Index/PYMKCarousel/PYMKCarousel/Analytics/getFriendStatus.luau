local parent = script.Parent.Parent
local FFlagPYMKViewProfileAfterAccept = require(parent.Flags.FFlagPYMKViewProfileAfterAccept)

return function(p, flag: boolean?)
	if FFlagPYMKViewProfileAfterAccept and p == Enum.FriendStatus.Friend then
		return Enum.FriendStatus.Friend
	end

	if flag then
		return Enum.FriendStatus.FriendRequestReceived
	end

	return p or Enum.FriendStatus.NotFriend
end
