local FriendsRequests = require("@game/CorePackages/Workspace/Packages/_Index/FriendRequests/DataHydration/FriendsRequests")

local fFlagAddFriendsPageKeepAcceptedRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/SharedFlags").FFlagAddFriendsPageKeepAcceptedRequest

local function removeAcceptedFriendRequest(p2)
	if fFlagAddFriendsPageKeepAcceptedRequest then
		return
	end

	FriendsRequests.FriendsRequestsStore.get().removeFriendRequestByUserId(p2)
end

return removeAcceptedFriendRequest
