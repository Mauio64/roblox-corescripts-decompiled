local parent = script:FindFirstAncestor("FriendRequests").Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local DataHydration = require(parent.DataHydration)
local Following = require(parent.DataHydration.Following)
require(parent.DataHydration.FriendsRequests)
local SharedFlags = require(parent.SharedFlags)
local UserList = require(parent.UserList)

local FFlagAddFriendsAcceptedRequestUx = SharedFlags.FFlagAddFriendsAcceptedRequestUx
local FFlagAddFriendsClassmateFriendRequestSource = SharedFlags.FFlagAddFriendsClassmateFriendRequestSource

local ContextInfoTypes = UserList.Enums.ContextInfoTypes
local FriendshipOriginSourceType = DataHydration.Friends.Enums.FriendshipOriginSourceType

local computed = Signals.createComputed(function(): nil
	return nil
end)

local function useFollowState(p: string?): (boolean, boolean)
	local v = React.useMemo(function()
		if p then
			return (Following.FollowingStore.get().GetIsFollowing(p))
		end

		return nil
	end, { p })
	local v2 = React.useMemo(function()
		if p then
			return (Following.FollowingStore.get().GetIsFollowed(p))
		end

		return nil
	end, { p })
	local useSignalState = SignalsReact.useSignalState
	local v3 = if v then v.data else computed
	local v4 = useSignalState(v3)
	local useSignalState2 = SignalsReact.useSignalState
	local v5 = if v2 then v2.data else computed
	local v6 = useSignalState2(v5)
	return v4 == true, v6 == true
end

local function useSentFromExperienceName(p: number?)
	local v

	if p and p ~= 0 then
		v = tostring(p)
	else
		v = nil
	end

	local v2 = React.useMemo(function()
		local v2

		if v then
			v2 = DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfo(v, function(): boolean
				return true
			end)
		else
			v2 = nil
		end

		return Signals.createComputed(function(p2)
			if v2 then
				return (v2.data(p2))
			end

			return nil
		end)
	end, { v })
	local v3 = SignalsReact.useSignalState(v2)

	if v and v3 and not v3.isUnavailable and v3.name ~= nil and v3.name ~= "" then
		return v3.name
	end

	return nil
end

local function useFriendRequestContextInfoSource(data, p)
	local v = data ~= nil
	local contactName

	if data then
		contactName = data.contactName
	else
		contactName = nil
	end

	local originSourceType

	if data then
		originSourceType = data.originSourceType
	else
		originSourceType = nil
	end

	local v2 = data and data.mutualFriendsIds and #data.mutualFriendsIds or 0
	local v3

	if data then
		v3 = data.id
	end

	local v4, v5 = useFollowState(v3)
	local v6

	if data then
		v6 = data.sourceUniverseId
	end

	local v7 = useSentFromExperienceName(v6)
	local v8 = FFlagAddFriendsAcceptedRequestUx and p == Enum.FriendStatus.Friend

	return React.useMemo(function()
		if not v then
			return nil
		end

		local v9 = nil

		if v8 then
			v9 = ContextInfoTypes.NewFriend
		elseif contactName and contactName ~= "" then
			v9 = ContextInfoTypes.HaveContact
		elseif originSourceType == FriendshipOriginSourceType.PhoneContactImporter then
			v9 = ContextInfoTypes.FromCI
		elseif originSourceType == FriendshipOriginSourceType.QrCode then
			v9 = ContextInfoTypes.FromQR
		elseif
			FFlagAddFriendsClassmateFriendRequestSource
			and originSourceType == FriendshipOriginSourceType.SchoolMemberList
		then
			v9 = ContextInfoTypes.SchoolMemberList
		elseif v2 > 0 then
			v9 = ContextInfoTypes.MutualFriends
		elseif v7 == nil then
			if v4 then
				v9 = ContextInfoTypes.FollowingUser
			elseif v5 then
				v9 = ContextInfoTypes.FollowingMe
			end
		else
			v9 = ContextInfoTypes.FromExperience
		end

		local mutualFriendsCount

		if v9 == ContextInfoTypes.MutualFriends then
			mutualFriendsCount = v2
		end

		local contactName2

		if v9 == ContextInfoTypes.HaveContact then
			contactName2 = contactName
		end

		local sentFromExperienceName

		if v9 == ContextInfoTypes.FromExperience then
			sentFromExperienceName = v7
		end

		return {
			type = v9,
			mutualFriendsCount = mutualFriendsCount,
			contactName = contactName2,
			sentFromExperienceName = sentFromExperienceName
		}
	end, { v, contactName, originSourceType, v2, v7, v4, v5, v8 })
end

return useFriendRequestContextInfoSource
