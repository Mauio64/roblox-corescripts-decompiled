local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/DataHydration")
require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/DataHydration/FriendsRequests")

local useCarouselVisibility = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Hooks/useCarouselVisibility")
local useFriendRequestPollTrigger = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Hooks/useFriendRequestPollTrigger")
local v5

if require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagShowRequestsInCarouselForAllUsers then
	v5 = DataHydration.Presence.PresenceStore.get()
else
	v5 = nil
end

local function useFriendRequestPresencePolling(current, p2, p3, p4)
	local v6 = useCarouselVisibility(#current > 0, p4)

	local ref = React.useRef(current)
	ref.current = current
	useFriendRequestPollTrigger(v6, React.useCallback(function()
		for k, v8 in ref.current do
			v5.RefreshPresenceByUserId((tostring(v8.id)))
		end
	end, {}), p2, p3)
end

return useFriendRequestPresencePolling
