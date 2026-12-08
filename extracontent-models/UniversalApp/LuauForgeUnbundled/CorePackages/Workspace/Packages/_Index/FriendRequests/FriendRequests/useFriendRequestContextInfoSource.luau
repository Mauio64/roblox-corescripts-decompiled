local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/SignalsReact")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/DataHydration")
local Following = require("@game/CorePackages/Workspace/Packages/_Index/FriendRequests/DataHydration/Following")
require("@game/CorePackages/Workspace/Packages/_Index/FriendRequests/DataHydration/FriendsRequests")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/SharedFlags")
local UserList = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/UserList")

local fFlagAddFriendsAcceptedRequestUx = SharedFlags.FFlagAddFriendsAcceptedRequestUx
local fFlagAddFriendsClassmateFriendRequestSource = SharedFlags.FFlagAddFriendsClassmateFriendRequestSource

local contextInfoTypes = UserList.Enums.ContextInfoTypes
local friendshipOriginSourceType = DataHydration.Friends.Enums.FriendshipOriginSourceType

local computed = Signals.createComputed(function(): nil
	return nil
end)

local function useFollowState(p2): (boolean, boolean)
	local v5 = React.useMemo(function()
		if p2 then
			return (Following.FollowingStore.get().GetIsFollowing(p2))
		end

		return nil
	end, { p2 })
	local v6 = React.useMemo(function()
		if p2 then
			return (Following.FollowingStore.get().GetIsFollowed(p2))
		end

		return nil
	end, { p2 })
	local useSignalState = SignalsReact.useSignalState
	local v7 = if v5 then v5.data else computed
	local v8 = useSignalState(v7)
	local useSignalState2 = SignalsReact.useSignalState
	local v9 = if v6 then v6.data else computed
	local v10 = useSignalState2(v9)
	return v8 == true, v10 == true
end

local function useSentFromExperienceName(p2)
	local v5 = if p2 and p2 ~= 0 then tostring(p2) else nil
	local v6 = React.useMemo(function()
		local v7

		if v5 then
			v7 = DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfo(v5, function(): boolean
				return true
			end)
		else
			v7 = nil
		end

		return Signals.createComputed(function(p3)
			if v7 then
				return (v7.data(p3))
			end

			return nil
		end)
	end, { v5 })
	local v7 = SignalsReact.useSignalState(v6)

	if v5 and v7 and not v7.isUnavailable and v7.name ~= nil and v7.name ~= "" then
		return v7.name
	end

	return nil
end

local function useFriendRequestContextInfoSource(data, p2)
	local v5 = data ~= nil
	local contactName = if data then data.contactName else nil
	local originSourceType = if data then data.originSourceType else nil
	local v6 = data and data.mutualFriendsIds and #data.mutualFriendsIds or 0
	local v8 = if data then data.id else nil
	local v9, v10 = useFollowState(v8)
	local v12 = if data then data.sourceUniverseId else nil
	local v13 = useSentFromExperienceName(v12)
	local v14 = fFlagAddFriendsAcceptedRequestUx and p2 == Enum.FriendStatus.Friend

	return React.useMemo(function()
		if not v5 then
			return nil
		end

		local v15 = nil

		if v14 then
			v15 = contextInfoTypes.NewFriend
		elseif contactName and contactName ~= "" then
			v15 = contextInfoTypes.HaveContact
		elseif originSourceType == friendshipOriginSourceType.PhoneContactImporter then
			v15 = contextInfoTypes.FromCI
		elseif originSourceType == friendshipOriginSourceType.QrCode then
			v15 = contextInfoTypes.FromQR
		elseif
			fFlagAddFriendsClassmateFriendRequestSource
			and originSourceType == friendshipOriginSourceType.SchoolMemberList
		then
			v15 = contextInfoTypes.SchoolMemberList
		elseif v6 > 0 then
			v15 = contextInfoTypes.MutualFriends
		elseif v13 == nil then
			if v9 then
				v15 = contextInfoTypes.FollowingUser
			elseif v10 then
				v15 = contextInfoTypes.FollowingMe
			end
		else
			v15 = contextInfoTypes.FromExperience
		end

		local v17 = if v15 == contextInfoTypes.MutualFriends then v6 else nil
		local v18 = if v15 == contextInfoTypes.HaveContact then contactName else nil
		local v19 = if v15 == contextInfoTypes.FromExperience then v13 else nil
		return {
			type = v15,
			mutualFriendsCount = v17,
			contactName = v18,
			sentFromExperienceName = v19
		}
	end, { v5, contactName, originSourceType, v6, v13, v9, v10, v14 })
end

return useFriendRequestContextInfoSource
