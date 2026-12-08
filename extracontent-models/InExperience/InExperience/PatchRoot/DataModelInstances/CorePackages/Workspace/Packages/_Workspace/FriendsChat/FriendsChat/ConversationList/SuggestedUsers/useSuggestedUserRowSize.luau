local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent

local UserList = require(parent.UserList)
local useChatWindowWidth = require(parent.ExpChatIntegration.useChatWindowWidth)

local FIntFriendsChatSuggestedUsersXSmallRowChatWidth = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersXSmallRowChatWidth)

local RowSize = UserList.Enums.RowSize

local function useSuggestedUserRowSize()
	local v = useChatWindowWidth()

	if v == nil or not (v < FIntFriendsChatSuggestedUsersXSmallRowChatWidth) then
		return RowSize.Small
	end

	return RowSize.XSmall
end

return useSuggestedUserRowSize
