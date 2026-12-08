local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/SignalsReact")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/DataHydration")
local v5 = require("@game/CorePackages/Workspace/Packages/_Index/FriendRequests/DataHydration/FriendsRequests").FriendsRequestsStore.get()
local dataStatus = DataHydration.DataStatus

local v6 = { skipFetch = true }

local function useGetFriendRequestsList(p2)
	local v7 = not (p2 == nil) and p2.skipFetch == true
	local v8 = p2 == nil or p2.forceFetch == true

	local v9 = React.useMemo(function()
		return v5.getFriendsRequests(v6)
	end, {})

	React.useEffect(function()
		if not v7 then
			v5.getFriendsRequests({ forceFetch = v8 })
		end
	end, { v7, v8 })

	local v10 = React.useMemo(function()
		return Signals.createComputed(function(p3)
			local data = v9.data(p3)

			if data then
				return data.requests
			end

			return {}
		end)
	end, { v9 })

	local v11 = React.useMemo(function()
		return Signals.createComputed(function(p3): boolean
			return v9.status(p3) == dataStatus.NotReady
		end)
	end, { v9 })

	return SignalsReact.useSignalState(v10), SignalsReact.useSignalState(v11), (React.useCallback(function()
		v5.fetchMoreFriendsRequests()
	end, {}))
end

return useGetFriendRequestsList
