local parent = script.Parent.Parent.Parent
local dependencies = require(parent.dependencies)
local parent2 = parent.Parent

local React = require(parent2.React)
local Impressions = require(parent2.Impressions)
local ImpressionsTagUtility = Impressions.ImpressionsTagUtility

local roduxFriends = dependencies.RoduxFriends
local useSelector = dependencies.Hooks.useSelector
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local usePrimaryCta = require(parent.Components.PYMKUser.usePrimaryCta)
local useContextualInfo = require(parent.Components.PYMKUser.useContextualInfo)
local useUserPresence = require(parent.Components.PYMKUser.useUserPresence)
local useOnActivatedTile = require(parent.Components.PYMKUser.useOnActivatedTile)
require(parent.Common.DirectRecommendationTypes)
require(parent.Analytics.AnalyticsTypes)
local FFlagPYMKViewProfileAfterAccept = require(parent.Flags.FFlagPYMKViewProfileAfterAccept)
local SharedFlags = require(parent2.SharedFlags)
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local SharedFlags2 = require(parent2.SharedFlags)
local FFlagPymkCarouselExtendProps = SharedFlags2.FFlagPymkCarouselExtendProps
local SharedFlags3 = require(parent2.SharedFlags)
local FFlagProfilePlatformSeededPymk = SharedFlags3.FFlagProfilePlatformSeededPymk

require(parent2.UserList)

return function(data)
	local id = tostring(data.entity.id)

	local ref = React.useRef(nil)
	React.useEffect(function()
		ImpressionsTagUtility.AddTag(ref, data.impressionsTag, data.absolutePosition)
		return function()
			ImpressionsTagUtility.RemoveTag(ref, data.impressionsTag, data.absolutePosition)
		end
	end, { data.impressionsTag, data.absolutePosition })
	local v

	if FFlagLuaAppEnableSduiHomePage then
		v = nil
	else
		v = useSelector(function(p)
			return (tostring(p.LocalUserId))
		end)
	end

	local hasIncomingFriendRequest, recommendation

	if FFlagLuaAppEnableSduiHomePage then
		if data.recommendation then
			hasIncomingFriendRequest = data.recommendation.hasIncomingFriendRequest
		end

		recommendation = data.recommendation or {}
	elseif FFlagPymkCarouselExtendProps then
		hasIncomingFriendRequest = useSelector(function(p)
			return getDeepValue(
				p,
				string.format("PYMKCarousel.Friends.recommendations.hasIncomingFriendRequest.%s", id)
			)
		end)

		recommendation = useSelector(function(p)
			return roduxFriends.Selectors.selectRecommendationsForUserId(p)(v)[id] or {}
		end)

		if data.recommendation then
			hasIncomingFriendRequest = data.recommendation.hasIncomingFriendRequest
			recommendation = data.recommendation
		end
	else
		hasIncomingFriendRequest = useSelector(function(p)
			return getDeepValue(
				p,
				string.format("PYMKCarousel.Friends.recommendations.hasIncomingFriendRequest.%s", id)
			)
		end)

		recommendation = useSelector(function(p)
			return roduxFriends.Selectors.selectRecommendationsForUserId(p)(v)[id] or {}
		end)
	end

	local friendshipStatus = useSelector(function(p)
		return roduxFriends.Selectors.selectFriendshipStatusesByUserIds(p)({ userId = id })[id] or nil
	end)
	local seedUserDisplayName

	if FFlagProfilePlatformSeededPymk then
		seedUserDisplayName = data.seedUserDisplayName
	end

	local contextualInfo = useContextualInfo({
		recommendation = recommendation,
		hasIncomingFriendRequest = hasIncomingFriendRequest,
		seedUserDisplayName = seedUserDisplayName
	})

	local loadingState = {
		subtitle = false,
		contextualInfo = recommendation.contextType == nil
	}

	local v2 = useUserPresence({
		userId = id,
		entityType = data.entity.type,
		forceFetchUserPresence = data.forceFetchUserPresence
	})

	local v3 = {
		userId = id,
		openProfilePeekView = data.openProfilePeekView,
		absolutePosition = data.absolutePosition,
		recommendation = recommendation,
		recommendationSessionId = data.recommendationSessionId,
		fireAnalyticsEvent = data.fireAnalyticsEvent,
		friendshipStatus = friendshipStatus,
		userPresenceType = v2,
		analyticsSurface = 0
	}
	local analyticsSurface

	if FFlagPymkCarouselExtendProps then
		analyticsSurface = data.analyticsSurface
	end

	v3.analyticsSurface = analyticsSurface
	local onRowActivated = useOnActivatedTile(v3)

	local v4 = {
		entityId = id,
		showToast = data.showToast,
		fireAnalyticsEvent = data.fireAnalyticsEvent,
		absolutePosition = data.absolutePosition,
		entityType = data.entity.type,
		onViewProfile = 0,
		recommendation = 0
	}
	local onViewProfile

	if FFlagPYMKViewProfileAfterAccept then
		onViewProfile = onRowActivated
	end

	v4.onViewProfile = onViewProfile
	local recommendation2

	if FFlagPymkCarouselExtendProps or FFlagLuaAppEnableSduiHomePage then
		recommendation2 = data.recommendation
	end

	v4.recommendation = recommendation2
	local primaryCta = usePrimaryCta(v4)

	local row = data.createRow({
		primaryCta = primaryCta,
		secondaryCta = nil,
		contextualInfo = contextualInfo,
		loadingState = loadingState,
		presence = v2,
		trailingContent = nil,
		onRowActivated = onRowActivated
	})

	if row then
		return React.cloneElement(row, { ref = ref })
	end

	return nil
end
