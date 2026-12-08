local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local DataHydration = require(parent.DataHydration)
local ProfileInsights = require(parent.DataHydration.ProfileInsights)
local FriendRequests = require(parent.FriendRequests)
local FriendsHydrationReact = require(parent.FriendsHydrationReact)
local Localization = require(parent.Localization)
local UserList = require(parent.UserList)

require(FriendsChat.ConversationList.SuggestedUsers.SuggestedUserTypes)
local showSuggestedUserToast = require(FriendsChat.ConversationList.SuggestedUsers.showSuggestedUserToast)
local useFriendChatCta = require(FriendsChat.ConversationList.SuggestedUsers.useFriendChatCta)
local useSuggestedUserRowSize = require(FriendsChat.ConversationList.SuggestedUsers.useSuggestedUserRowSize)
local FFlagFriendsChatSuggestedUsersXSmallRows = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersXSmallRows)

local useLocalization = Localization.Hooks.useLocalization
local ClientCtaActions = UserList.Enums.ClientCtaActions
local ContextInfoTypes = UserList.Enums.ContextInfoTypes
local RowLayoutMode = UserList.Enums.RowLayoutMode
local RowSize = UserList.Enums.RowSize
local DataStatus = DataHydration.DataStatus
local FriendshipOriginSourceType = DataHydration.Friends.Enums.FriendshipOriginSourceType

local v = { skipFetch = true }
local v2 = { rankingStrategy = "tc_info_boost" }

local v3 = {
	inThisServer = "Feature.PrivateServers.Label.InThisServer",
	startChatting = "Feature.Chat.Label.StartChatting"
}

local computed = Signals.createComputed(function(): nil
	return nil
end)

local v4 = {
	[Enum.FriendStatus.NotFriend] = ClientCtaActions.RequestFriendship,
	[Enum.FriendStatus.FriendRequestSent] = ClientCtaActions.PendingFriendRequest,
	[Enum.FriendStatus.FriendRequestReceived] = ClientCtaActions.AcceptFriendRequest
}

local function useInServerContextualInfo(userId: string, flag: boolean, p, inThisServer: string)
	local v5 = React.useMemo(function()
		if flag then
			return (ProfileInsights.ProfileInsightsStore.get().GetProfileInsight(userId, v2))
		end

		return nil
	end, { userId, flag })

	local useSignalState = SignalsReact.useSignalState
	local v6 = if v5 then v5.data else computed
	local v7 = useSignalState(v6)

	local useSignalState2 = SignalsReact.useSignalState
	local v8 = if v5 then v5.status else computed
	local v9 = useSignalState2(v8)
	local mutualFriendsCount = v7 and #v7.mutualFriends or 0
	local v10 = p == Enum.FriendStatus.FriendRequestReceived
	local v11 = p == Enum.FriendStatus.NotFriend or p == Enum.FriendStatus.FriendRequestSent
	local v12 = v9 == DataStatus.NotReady

	local v13 = React.useMemo(function()
		if mutualFriendsCount > 0 then
			return {
				type = ContextInfoTypes.MutualFriends,
				mutualFriendsCount = mutualFriendsCount
			}
		end

		if v12 then
			return { type = ContextInfoTypes.Loading }
		end

		if v10 then
			return { type = ContextInfoTypes.OffNetworkFriendRequest }
		end

		return nil
	end, { mutualFriendsCount, v12, v10 })

	if not v11 or mutualFriendsCount ~= 0 or v12 then
		inThisServer = nil
	end

	return v13, (React.useMemo(function()
		if inThisServer then
			return { text = inThisServer }
		end

		return nil
	end, { inThisServer }))
end

local function useInServerUserRowViewModel(p)
	local userId = p.userId

	local v5 = FriendsHydrationReact.useGetFriendshipStatus(userId, v)
	local v6 = v5 == Enum.FriendStatus.Friend
	local primaryClientAction

	if v5 then
		primaryClientAction = v4[v5]
	end

	local v7 = useLocalization(v3)

	local contextualInfoSource, contextualInfo = useInServerContextualInfo(
		userId,
		primaryClientAction ~= nil,
		v5,
		v7.inThisServer
	)
	local startChatting = v7.startChatting
	local v8 = React.useMemo(function()
		return { text = startChatting }
	end, { startChatting })
	local primaryCta, onActivated = useFriendChatCta(userId, v6, p.onConversationActivated)
	local rowSize

	if FFlagFriendsChatSuggestedUsersXSmallRows then
		rowSize = useSuggestedUserRowSize()
	end

	local onClientActionSuccess = React.useCallback(function(p2)
		if p2 == ClientCtaActions.RequestFriendship then
			local v9 = DataHydration.Friends.FriendsStore.get()
			local data = v9.GetFriendshipStatus(userId, v).data(false)

			if data == nil or data == Enum.FriendStatus.NotFriend then
				v9.UpdateFriendshipStatus(userId, Enum.FriendStatus.FriendRequestSent)
			end
		elseif p2 == ClientCtaActions.AcceptFriendRequest then
			FriendRequests.removeAcceptedFriendRequest(userId)
		end
	end, { userId })

	if not v6 and primaryClientAction == nil then
		return nil
	end

	local v9 = {
		entityId = userId,
		layoutMode = RowLayoutMode.Wide,
		rowSize = 0,
		primaryClientAction = 0,
		primaryCta = 0,
		onActivated = 0,
		onClientActionSuccess = 0,
		contextualInfoSource = 0,
		contextualInfo = 0,
		showToast = 0,
		friendshipOriginSourceType = 0
	}

	if not FFlagFriendsChatSuggestedUsersXSmallRows then
		rowSize = RowSize.Small
	end

	v9.rowSize = rowSize
	v9.primaryClientAction = primaryClientAction

	if not v6 then
		primaryCta = nil
	end

	v9.primaryCta = primaryCta

	if not v6 then
		onActivated = nil
	end

	v9.onActivated = onActivated
	v9.onClientActionSuccess = onClientActionSuccess

	if v6 then
		contextualInfoSource = nil
	end

	v9.contextualInfoSource = contextualInfoSource

	if v6 then
		contextualInfo = v8
	end

	v9.contextualInfo = contextualInfo
	v9.showToast = showSuggestedUserToast
	v9.friendshipOriginSourceType = FriendshipOriginSourceType.InGame
	return v9
end

return useInServerUserRowViewModel
