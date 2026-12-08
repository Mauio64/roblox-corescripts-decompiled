local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local RoactAppExperiment = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RoactAppExperiment")
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SignalsReact").useSignalState
local unseenRequestsStore = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/DataHydration/FriendsRequests").UnseenRequestsStore
local fStringNewFriendRequestsBadgeLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FStringNewFriendRequestsBadgeLayer

local FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll")

return function()
	local v5 = FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll and true
		or RoactAppExperiment.useUserExperiment({ fStringNewFriendRequestsBadgeLayer }, function(p2)
			return (p2[fStringNewFriendRequestsBadgeLayer] or {}).showNewFriendRequestsBadge
		end)

	local v7 = useSignalState(React.useMemo(function()
		return unseenRequestsStore.get().getUnseenRequestCount()
	end, {}).data) or 0
	local v8 = v7 > 0
	local v9 = tostring(v7)

	if v5 and v8 then
		return v9
	end

	return nil
end
