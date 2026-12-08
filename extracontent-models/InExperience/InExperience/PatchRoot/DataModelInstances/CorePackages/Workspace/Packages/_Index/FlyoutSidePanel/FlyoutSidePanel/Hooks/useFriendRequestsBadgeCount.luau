local parent = script:FindFirstAncestor("FlyoutSidePanel").Parent

local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local FriendsRequests = require(parent.DataHydration.FriendsRequests)
local FriendsRequestsStore = FriendsRequests.FriendsRequestsStore

local function useFriendRequestsBadgeCount(p: number)
	local v = { (useSelector(function(p2)
			return p2.LocalUserId
		end)) }
	local v2 = useSignalState(React.useMemo(function()
		return (FriendsRequestsStore.get().getFriendsRequestCount({ skipFetch = true }))
	end, v).data)
	return if v2 == nil then p else v2
end

return useFriendRequestsBadgeCount
