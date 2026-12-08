local FFlagPYMKViewProfileAfterAccept = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Flags/FFlagPYMKViewProfileAfterAccept")

return function(p2, p3)
	if FFlagPYMKViewProfileAfterAccept and p2 == Enum.FriendStatus.Friend then
		return Enum.FriendStatus.Friend
	end

	if p3 then
		return Enum.FriendStatus.FriendRequestReceived
	end

	if p2 then
		return p2
	end

	return Enum.FriendStatus.NotFriend
end
