local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Cryo")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/DataHydration")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SignalsReact")

local FriendsRecommendations = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/DataHydration/FriendsRecommendations")
local friendsRecommendationsStore = FriendsRecommendations.FriendsRecommendationsStore
local dataSource = FriendsRecommendations.Enums.DataSource

local v5 = DataHydration.Friends.FriendsStore.get()
local v6 = { skipFetch = true }

return function(p2)
	local v7 = React.useMemo(function()
		return Signals.createComputed(function(p3)
			local data = friendsRecommendationsStore.get().getFriendsRecommendations(
				dataSource.HomepageFriendsCarousel,
				v6
			).data(p3)
			local data2 = data and data.data or {}

			return Cryo.List.map(data2, function(data3)
				local id = data3.id
				local friendshipStatus = v5.GetFriendshipStatus(id, v6)

				local v8 = if friendshipStatus then friendshipStatus.data(p3) else nil

				local v9 = {
					id = id,
					mutualFriendsCount = data3.contextProps.mutualFriendsCount,
					contextType = data3.contextProps.contextType,
					rank = data3.rank,
					hasIncomingFriendRequest = data3.hasIncomingFriendRequest,
					isFriendWithUser = 0,
					hasPendingFriendRequest = 0,
					canSendFriendRequest = 0
				}

				local v10 = if v8 then v8 == Enum.FriendStatus.Friend else false
				v9.isFriendWithUser = v10

				local v11 = if v8 then v8 == Enum.FriendStatus.FriendRequestSent else false
				v9.hasPendingFriendRequest = v11

				v9.canSendFriendRequest = not v8 or v8 == Enum.FriendStatus.NotFriend
				return v9
			end)
		end)
	end, {})

	return SignalsReact.useSignalState(v7) or {}
end
