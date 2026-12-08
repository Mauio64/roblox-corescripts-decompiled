local parent = script:FindFirstAncestor("FriendRequests").Parent

local FriendsRequests = require(parent.DataHydration.FriendsRequests)

local SharedFlags = require(parent.SharedFlags)
local FFlagAddFriendsPageKeepAcceptedRequest = SharedFlags.FFlagAddFriendsPageKeepAcceptedRequest

local function removeAcceptedFriendRequest(p: string)
	if FFlagAddFriendsPageKeepAcceptedRequest then
		return
	end

	FriendsRequests.FriendsRequestsStore.get().removeFriendRequestByUserId(p)
end

return removeAcceptedFriendRequest
