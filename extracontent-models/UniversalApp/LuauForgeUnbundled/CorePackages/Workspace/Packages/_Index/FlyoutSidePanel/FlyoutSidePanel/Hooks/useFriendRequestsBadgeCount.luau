local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/React")
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RoactUtils").Hooks.RoactRodux.useSelector
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SignalsReact").useSignalState
local friendsRequestsStore = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/DataHydration/FriendsRequests").FriendsRequestsStore

local function useFriendRequestsBadgeCount(p2)
	local v5 = { (useSelector(function(p3)
			return p3.LocalUserId
		end)) }
	local v7 = useSignalState(React.useMemo(function()
		return (friendsRequestsStore.get().getFriendsRequestCount({ skipFetch = true }))
	end, v5).data)

	if v7 == nil then
		return p2
	end

	return v7
end

return useFriendRequestsBadgeCount
