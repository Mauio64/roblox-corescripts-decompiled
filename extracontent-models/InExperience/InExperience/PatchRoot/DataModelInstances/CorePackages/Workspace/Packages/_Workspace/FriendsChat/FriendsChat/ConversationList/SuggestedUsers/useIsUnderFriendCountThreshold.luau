local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent

local FriendsHydrationReact = require(parent.FriendsHydrationReact)

local getLocalUserId = require(FriendsChat.Utils.getLocalUserId)

local FIntFriendsChatSuggestedUsersFriendCountThreshold = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersFriendCountThreshold)

local useGetFriendsCountByUserId = FriendsHydrationReact.useGetFriendsCountByUserId

local function useIsUnderFriendCountThreshold(): boolean
	local localUserId = getLocalUserId()
	local v

	if localUserId then
		v = tostring(localUserId)
	end

	local v2 = useGetFriendsCountByUserId(v)
	return v2 ~= nil and v2 < FIntFriendsChatSuggestedUsersFriendCountThreshold
end

return useIsUnderFriendCountThreshold
