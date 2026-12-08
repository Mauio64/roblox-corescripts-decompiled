local HttpService = game:GetService("HttpService")

local dependencies = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/dependencies")

local react = dependencies.React
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Common/Constants")
local SocialCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SocialCommon")
require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/UserList")
local recommendationContextType = dependencies.RoduxFriends.Enums.RecommendationContextType
local getRecommendationContextualInfoType = SocialCommon.Utils.getRecommendationContextualInfoType
local Analytics = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Analytics")
local getFriendStatus = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Analytics/getFriendStatus")
local eventNames = Analytics.EventNames
require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Analytics/AnalyticsTypes")
local fFlagPymkCarouselExtendProps = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagPymkCarouselExtendProps
local FFlagPYMKViewProfileAfterAccept = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Flags/FFlagPYMKViewProfileAfterAccept")
local useGetFriendshipStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/FriendsHydrationReact").useGetFriendshipStatus

local v5 = { skipFetch = true }

local function useOnActivatedTile(data)
	local v6 = data.friendshipStatus

	if FFlagPYMKViewProfileAfterAccept then
		v6 = useGetFriendshipStatus(data.userId, v5)
	end

	local v7 = react.useMemo(function()
		if data.recommendation.mutualFriendsCount then
			return data.recommendation.mutualFriendsCount
		end

		if data.recommendation.mutualFriendsList then
			return #data.recommendation.mutualFriendsList
		end

		return nil
	end, { data.recommendation.mutualFriendsCount, data.recommendation.mutualFriendsList })

	local useCallback = react.useCallback
	local function fn()
		local openProfilePeekView = data.openProfilePeekView
		local userId = data.userId
		local v8 = {
			absolutePosition = data.absolutePosition,
			source = 0,
			isRecommendation = true,
			mutualFriendsCount = 0,
			recommendationSessionId = 0,
			recommendationRank = 0,
			recommendationContextType = 0,
			contextualInfoType = 0,
			contactProps = 0,
			profileType = 0
		}
		local v9

		if fFlagPymkCarouselExtendProps then
			if data.analyticsSurface then
				v9 = data.analyticsSurface.source
			else
				v9 = Constants.HomepagePYMKCarouselSourceName
			end
		else
			v9 = Constants.HomepagePYMKCarouselSourceName
		end

		v8.source = v9

		v8.mutualFriendsCount = v7
		v8.recommendationSessionId = data.recommendationSessionId
		v8.recommendationRank = data.recommendation.rank
		v8.recommendationContextType = data.recommendation.contextType
			and data.recommendation.contextType.rawValue()
			or nil

		v8.contextualInfoType = getRecommendationContextualInfoType(data.recommendation)
		local v10

		if data.recommendation.contextType == recommendationContextType.Contacts then
			v10 = { contactId = data.userId, avatarImageUrl = 0, contactName = 0 }
			local v11 = if data.recommendation.thumbnailEntities then data.recommendation.thumbnailEntities.avatarImageUrl else nil
			v10.avatarImageUrl = v11

			v10.contactName = data.recommendation.entityDisplayName
		end

		v8.contactProps = v10

		v8.profileType = data.recommendation.contextType == recommendationContextType.Contacts
			and "FromContacts"
			or nil
		openProfilePeekView(userId, v8)
	end

	local openProfilePeekView = data.openProfilePeekView
	local userId = data.userId
	local absolutePosition = data.absolutePosition

	local recommendationSessionId = data.recommendationSessionId
	local recommendation = data.recommendation
	local v9 = if fFlagPymkCarouselExtendProps then data.analyticsSurface else nil
	local v10 = useCallback(fn, {
		openProfilePeekView,
		userId,
		absolutePosition,
		v7,
		recommendationSessionId,
		recommendation,
		v9
	})

	return (react.useCallback(function()
		v10()
		local fireAnalyticsEvent = data.fireAnalyticsEvent
		local userPressed = eventNames.UserPressed
		local v11 = {
			recommendationId = data.userId,
			friendStatus = getFriendStatus(v6, data.recommendation.hasIncomingFriendRequest),
			recommendationContextType = data.recommendation.contextType,
			recommendationRank = data.recommendation.rank,
			absolutePosition = data.absolutePosition,
			positionInRow = data.absolutePosition,
			contactId = 0,
			presence = 0,
			interactionUuid = 0
		}
		local v12 = if data.recommendation.contextType == recommendationContextType.Contacts then data.userId else nil
		v11.contactId = v12

		v11.presence = data.userPresenceType
		v11.interactionUuid = HttpService:GenerateGUID(false)
		fireAnalyticsEvent(userPressed, v11)
	end, {
		v10,
		data.fireAnalyticsEvent,
		data.userId,
		v6,
		data.absolutePosition,
		data.userPresenceType,
		data.recommendation.hasIncomingFriendRequest,
		data.recommendation.contextType,
		data.recommendation.rank
	}))
end

return useOnActivatedTile
