local parent = script:FindFirstAncestor("SocialCarousel").Parent
local React = require(parent.React)
local Cryo = require(parent.Cryo)
local DataHydration = require(parent.DataHydration)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local FriendsRecommendations = require(parent.DataHydration.FriendsRecommendations)
local FriendsRecommendationsStore = FriendsRecommendations.FriendsRecommendationsStore
local DataSource = FriendsRecommendations.Enums.DataSource

local v = DataHydration.Friends.FriendsStore.get()
local v2 = { skipFetch = true }

return function(_: string)
	local v3 = React.useMemo(function()
		return Signals.createComputed(function(p)
			local data = FriendsRecommendationsStore.get().getFriendsRecommendations(
				DataSource.HomepageFriendsCarousel,
				v2
			).data(p)
			local data2 = data and data.data or {}

			return Cryo.List.map(data2, function(data3)
				local id = data3.id
				local friendshipStatus = v.GetFriendshipStatus(id, v2)
				local v3

				if friendshipStatus then
					v3 = friendshipStatus.data(p)
				end

				local v4 = {
					id = id,
					mutualFriendsCount = data3.contextProps.mutualFriendsCount,
					contextType = data3.contextProps.contextType,
					rank = data3.rank,
					hasIncomingFriendRequest = data3.hasIncomingFriendRequest,
					isFriendWithUser = 0,
					hasPendingFriendRequest = 0,
					canSendFriendRequest = 0
				}
				local isFriendWithUser

				if v3 then
					isFriendWithUser = v3 == Enum.FriendStatus.Friend
				else
					isFriendWithUser = false
				end

				v4.isFriendWithUser = isFriendWithUser
				local hasPendingFriendRequest

				if v3 then
					hasPendingFriendRequest = v3 == Enum.FriendStatus.FriendRequestSent
				else
					hasPendingFriendRequest = false
				end

				v4.hasPendingFriendRequest = hasPendingFriendRequest

				v4.canSendFriendRequest = not v3 or v3 == Enum.FriendStatus.NotFriend
				return v4
			end)
		end)
	end, {})

	return SignalsReact.useSignalState(v3) or {}
end
