local parent = script:FindFirstAncestor("FriendsChat").Parent

local FriendRequests = require(parent.FriendRequests)
local React = require(parent.React)

local useFriendRequestRowViewModel = require(script.Parent.useFriendRequestRowViewModel)

local function FriendRequestRowContainer(p)
	local v = useFriendRequestRowViewModel(p)
	return React.createElement(FriendRequests.FriendRequestRow, v)
end

return FriendRequestRowContainer
