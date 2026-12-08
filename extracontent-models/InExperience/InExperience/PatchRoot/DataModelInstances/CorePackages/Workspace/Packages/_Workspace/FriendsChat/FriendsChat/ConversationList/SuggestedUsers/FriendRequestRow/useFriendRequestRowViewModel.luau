local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent

local React = require(parent.React)
require(parent.FriendRequests)
local FriendsHydrationReact = require(parent.FriendsHydrationReact)
local UserList = require(parent.UserList)

require(FriendsChat.ConversationList.SuggestedUsers.SuggestedUserTypes)
local showSuggestedUserToast = require(FriendsChat.ConversationList.SuggestedUsers.showSuggestedUserToast)
local useFriendChatCta = require(FriendsChat.ConversationList.SuggestedUsers.useFriendChatCta)
local useSuggestedUserRowSize = require(FriendsChat.ConversationList.SuggestedUsers.useSuggestedUserRowSize)
local FFlagFriendsChatSuggestedUsersXSmallRows = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersXSmallRows)

local ButtonTypes = UserList.Enums.ButtonTypes
local RowSize = UserList.Enums.RowSize

local v = { skipFetch = true }

local function useFriendRequestRowViewModel(p)
	local request = p.request
	local id = request.id
	local rowSize

	if FFlagFriendsChatSuggestedUsersXSmallRows then
		rowSize = useSuggestedUserRowSize()
	end

	local v2 = FriendsHydrationReact.useGetFriendshipStatus(id, v) == Enum.FriendStatus.Friend
	local _, onActivated = useFriendChatCta(id, v2, p.onConversationActivated)
	local acceptedCta = React.useMemo(function()
		return { type = ButtonTypes.Chat, onActivated = onActivated }
	end, { onActivated })

	if not FFlagFriendsChatSuggestedUsersXSmallRows then
		rowSize = RowSize.Small
	end

	local onActivated2

	if v2 then
		onActivated2 = onActivated
	end

	return {
		request = request,
		rowSize = rowSize,
		acceptedCta = acceptedCta,
		hideDeclineCta = true,
		hidePresence = true,
		onActivated = onActivated2,
		showToast = showSuggestedUserToast
	}
end

return useFriendRequestRowViewModel
