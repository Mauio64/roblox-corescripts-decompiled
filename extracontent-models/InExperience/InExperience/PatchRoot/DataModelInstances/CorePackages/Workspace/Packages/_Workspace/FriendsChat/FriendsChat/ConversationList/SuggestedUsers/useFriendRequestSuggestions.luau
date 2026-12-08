local parent = script:FindFirstAncestor("FriendsChat").Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local DataHydration = require(parent.DataHydration)
local FriendRequests = require(parent.FriendRequests)

require(script.Parent.SuggestedUserTypes)

local useGetFriendRequestsList = FriendRequests.useGetFriendRequestsList

local v = DataHydration.Friends.FriendsStore.get()

local v2 = { skipFetch = true }

local function useFriendRequestSuggestions(p: number, flag: boolean)
	local v3

	if not flag then
		v3 = v2
	end

	local v4, isLoading = useGetFriendRequestsList(v3)

	local v5 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			local result = {}

			for _, v5 in v4 do
				local data = v.GetFriendshipStatus(v5.id, v2).data(p2)

				if data == nil or data == Enum.FriendStatus.FriendRequestReceived then
					table.insert(result, v5)
				end
			end

			return result
		end)
	end, { v4 })
	local v6 = SignalsReact.useSignalState(v5)

	return React.useMemo(function()
		local items = {}
		local ids = {}

		for k, request in v6 do
			if k <= p then
				table.insert(items, { userId = request.id, request = request })
			end

			table.insert(ids, request.id)
		end

		return { items = items, isLoading = isLoading, senderUserIds = ids }
	end, { v6, isLoading, p })
end

return useFriendRequestSuggestions
