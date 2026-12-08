local HttpService = game:GetService("HttpService")
local parent = script.Parent.Parent.Parent
local dependencies = require(parent.dependencies)
local parent2 = parent.Parent

local react = dependencies.React
local Constants = require(parent.Common.Constants)
local SocialCommon = require(parent2.SocialCommon)
require(parent2.UserList)
local recommendationContextType = dependencies.RoduxFriends.Enums.RecommendationContextType
local getRecommendationContextualInfoType = SocialCommon.Utils.getRecommendationContextualInfoType
local Analytics = require(parent.Analytics)
local getFriendStatus = require(parent.Analytics.getFriendStatus)
local EventNames = Analytics.EventNames
require(parent.Analytics.AnalyticsTypes)
local SharedFlags = require(parent2.SharedFlags)
local FFlagPymkCarouselExtendProps = SharedFlags.FFlagPymkCarouselExtendProps
local FFlagPYMKViewProfileAfterAccept = require(parent.Flags.FFlagPYMKViewProfileAfterAccept)
local FriendsHydrationReact = require(parent2.FriendsHydrationReact)
local useGetFriendshipStatus = FriendsHydrationReact.useGetFriendshipStatus

local v = { skipFetch = true }

local function useOnActivatedTile(data)
	local v2 = data.friendshipStatus

	if FFlagPYMKViewProfileAfterAccept then
		v2 = useGetFriendshipStatus(data.userId, v)
	end

	local mutualFriendsCount = react.useMemo(function()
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
		local v3 = {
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
		local source

		if FFlagPymkCarouselExtendProps then
			if data.analyticsSurface then
				source = data.analyticsSurface.source
			else
				source = Constants.HomepagePYMKCarouselSourceName
			end
		else
			source = Constants.HomepagePYMKCarouselSourceName
		end

		v3.source = source

		v3.mutualFriendsCount = mutualFriendsCount
		v3.recommendationSessionId = data.recommendationSessionId
		v3.recommendationRank = data.recommendation.rank
		v3.recommendationContextType = data.recommendation.contextType and data.recommendation.contextType.rawValue()
			or nil

		v3.contextualInfoType = getRecommendationContextualInfoType(data.recommendation)
		local contactProps

		if data.recommendation.contextType == recommendationContextType.Contacts then
			contactProps = { contactId = data.userId, avatarImageUrl = 0, contactName = 0 }
			local avatarImageUrl

			if data.recommendation.thumbnailEntities then
				avatarImageUrl = data.recommendation.thumbnailEntities.avatarImageUrl
			end

			contactProps.avatarImageUrl = avatarImageUrl

			contactProps.contactName = data.recommendation.entityDisplayName
		end

		v3.contactProps = contactProps

		v3.profileType = data.recommendation.contextType == recommendationContextType.Contacts and "FromContacts" or nil
		openProfilePeekView(userId, v3)
	end

	local openProfilePeekView = data.openProfilePeekView
	local userId = data.userId
	local absolutePosition = data.absolutePosition

	local recommendationSessionId = data.recommendationSessionId
	local recommendation = data.recommendation
	local v3

	if FFlagPymkCarouselExtendProps then
		v3 = data.analyticsSurface
	end

	local v4 = useCallback(fn, {
		openProfilePeekView,
		userId,
		absolutePosition,
		mutualFriendsCount,
		recommendationSessionId,
		recommendation,
		v3
	})

	return (react.useCallback(function()
		v4()
		local fireAnalyticsEvent = data.fireAnalyticsEvent
		local userPressed = EventNames.UserPressed
		local v5 = {
			recommendationId = data.userId,
			friendStatus = getFriendStatus(v2, data.recommendation.hasIncomingFriendRequest),
			recommendationContextType = data.recommendation.contextType,
			recommendationRank = data.recommendation.rank,
			absolutePosition = data.absolutePosition,
			positionInRow = data.absolutePosition,
			contactId = 0,
			presence = 0,
			interactionUuid = 0
		}
		local contactId

		if data.recommendation.contextType == recommendationContextType.Contacts then
			contactId = data.userId
		end

		v5.contactId = contactId

		v5.presence = data.userPresenceType
		v5.interactionUuid = HttpService:GenerateGUID(false)
		fireAnalyticsEvent(userPressed, v5)
	end, {
		v4,
		data.fireAnalyticsEvent,
		data.userId,
		v2,
		data.absolutePosition,
		data.userPresenceType,
		data.recommendation.hasIncomingFriendRequest,
		data.recommendation.contextType,
		data.recommendation.rank
	}))
end

return useOnActivatedTile
