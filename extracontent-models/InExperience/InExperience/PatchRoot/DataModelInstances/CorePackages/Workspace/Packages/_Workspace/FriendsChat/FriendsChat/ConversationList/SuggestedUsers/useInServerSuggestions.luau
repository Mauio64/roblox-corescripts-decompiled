local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent

local DataHydration = require(parent.DataHydration)
local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local GetInServerPlayersStore = require(FriendsChat.Stores.GetInServerPlayersStore)
require(script.Parent.SuggestedUserTypes)

local DataStatus = DataHydration.DataStatus

local set = {
	[Enum.FriendStatus.NotFriend] = true,
	[Enum.FriendStatus.FriendRequestSent] = true,
	[Enum.FriendStatus.FriendRequestReceived] = true
}

local function isSameEligibility(data, data2): boolean
	if data.isPending ~= data2.isPending or data.isEnabled ~= data2.isEnabled or #data.userIds ~= #data2.userIds then
		return false
	end

	for k, userId in data.userIds do
		if data2.userIds[k] ~= userId then
			return false
		end
	end

	return true
end

local function useInServerSuggestions(list, flag: boolean)
	local v = React.useMemo(function()
		local v = DataHydration.Friends.FriendsStore.get()
		local set2 = {}

		for _, item in list do
			set2[item] = true
		end

		return Signals.createComputed(function(p)
			if not flag then
				return { userIds = {}, isPending = false, isEnabled = false }
			end

			local count = 0
			local userIds = {}
			local isPending = false

			for _, v2 in GetInServerPlayersStore(false).getUserIds(p) do
				if count >= 25 then
					break
				end

				if set2[v2] then
					continue
				end

				count += 1
				local friendshipStatus = v.GetFriendshipStatus(v2)
				local data = friendshipStatus.data(p)

				if data == nil then
					isPending = isPending or friendshipStatus.status(p) == DataStatus.NotReady
				elseif set[data] then
					table.insert(userIds, v2)
				end
			end

			return { userIds = userIds, isPending = isPending, isEnabled = true }
		end, isSameEligibility)
	end, { table.concat(list, ","), flag })
	local v2 = SignalsReact.useSignalState(v)

	local ref = React.useRef(false)
	local isPending = not ref.current and (v2.isPending or v2.isEnabled ~= flag)
	React.useLayoutEffect(function()
		if not isPending and flag then
			ref.current = true
		end
	end, { isPending, flag })

	return React.useMemo(function()
		return { userIds = v2.userIds, isLoading = isPending }
	end, { v2, isPending })
end

return useInServerSuggestions
