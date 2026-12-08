local parent = script:FindFirstAncestor("FriendRequests").Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local DataHydration = require(parent.DataHydration)
local FriendsRequests = require(parent.DataHydration.FriendsRequests)

local v = FriendsRequests.FriendsRequestsStore.get()
local DataStatus = DataHydration.DataStatus

local v2 = { skipFetch = true }

local function useGetFriendRequestsList(p)
	local v3

	if p == nil then
		v3 = false
	else
		v3 = p.skipFetch == true
	end

	local forceFetch = p == nil or p.forceFetch == true

	local v4 = React.useMemo(function()
		return v.getFriendsRequests(v2)
	end, {})

	React.useEffect(function()
		if not v3 then
			v.getFriendsRequests({ forceFetch = forceFetch })
		end
	end, { v3, forceFetch })

	local v5 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			local data = v4.data(p2)

			if data then
				return data.requests
			end

			return {}
		end)
	end, { v4 })

	local v6 = React.useMemo(function()
		return Signals.createComputed(function(p2): boolean
			return v4.status(p2) == DataStatus.NotReady
		end)
	end, { v4 })

	return SignalsReact.useSignalState(v5), SignalsReact.useSignalState(v6), (React.useCallback(function()
		v.fetchMoreFriendsRequests()
	end, {}))
end

return useGetFriendRequestsList
