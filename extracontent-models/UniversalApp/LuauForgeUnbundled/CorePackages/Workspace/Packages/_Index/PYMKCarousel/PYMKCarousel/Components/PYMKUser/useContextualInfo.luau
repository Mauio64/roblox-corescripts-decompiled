local react = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/dependencies").React
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/Localization").Hooks.useLocalization
local getRecommendationContextualInfoDisplay = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SocialCommon").Utils.getRecommendationContextualInfoDisplay
local FFlagShowClassmatesOnPYMK = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/SharedFlags/FFlagShowClassmatesOnPYMK")
local fFlagProfilePlatformSeededPymk = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagProfilePlatformSeededPymk

require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/UserList")

local function useContextualInfo(data)
	local v5 = useLocalization({
		singularMutualConnection = "Feature.Friends.Label.OneMutual",
		mutualConnections = {
			"Feature.Friends.Label.MultipleMutuals",
			numConnections = data.recommendation.mutualFriendsCount
		},
		frequents = "Feature.Friends.Label.Frequent",
		connectionRequests = "Feature.Friends.Label.Request",
		contacts = "Feature.Friends.Description.FromContacts",
		classmates = FFlagShowClassmatesOnPYMK and "Feature.Schools.Label.Classmates" or nil,
		friendOfSeed = fFlagProfilePlatformSeededPymk and data.seedUserDisplayName and {
			"Feature.Friends.Label.FriendOfUser",
			displayName = data.seedUserDisplayName
		} or nil
	})

	return react.useMemo(function()
		return getRecommendationContextualInfoDisplay({
			recommendation = {
				contextType = data.recommendation.contextType,
				mutualFriendsList = data.recommendation.mutualFriendsList,
				mutualFriendsCount = data.recommendation.mutualFriendsCount,
				hasIncomingFriendRequest = data.hasIncomingFriendRequest
			},
			localized = v5
		})
	end, {
		v5,
		data.recommendation.contextType,
		data.recommendation.mutualFriendsList,
		data.recommendation.mutualFriendsCount,
		data.hasIncomingFriendRequest
	})
end

return useContextualInfo
