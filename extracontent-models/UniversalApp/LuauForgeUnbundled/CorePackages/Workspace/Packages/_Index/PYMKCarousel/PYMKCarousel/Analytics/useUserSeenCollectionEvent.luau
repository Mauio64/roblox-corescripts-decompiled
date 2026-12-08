local HttpService = game:GetService("HttpService")

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Common/Constants")
local dependencies = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/dependencies")

local react = dependencies.React
local useSelector = dependencies.Hooks.useSelector
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue

local formatRecommendationContextType = dependencies.SocialLuaAnalytics.Analytics.Formatters.formatRecommendationContextType
local buildUserSeenCollectionPayload = dependencies.SocialLuaAnalytics.Analytics.buildUserSeenCollectionPayload
local repeatValue = dependencies.SocialLuaAnalytics.Analytics.Formatters.repeatValue
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/DataHydration")
local Impressions = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/Impressions")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags")

local EventNames = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Analytics/EventNames")
local getFriendStatus = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Analytics/getFriendStatus")
local useBatchedImpressions = Impressions.useBatchedImpressions

local FFlagMigrateFriendshipStatusesPYMK = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Flags/FFlagMigrateFriendshipStatusesPYMK")
local fIntUserSeenCollectionBatchTimeMs = SharedFlags.FIntUserSeenCollectionBatchTimeMs
local fFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlags.FFlagLuaAppUserSeenCollectionUnifiedFields
local fFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local FFlagPYMKCarouselStableSelectors = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Flags/FFlagPYMKCarouselStableSelectors")
local fFlagPymkCarouselExtendProps = SharedFlags.FFlagPymkCarouselExtendProps

local frozen = table.freeze({})

local v5 = DataHydration.Presence.PresenceStore.get()

local v6 = if FFlagMigrateFriendshipStatusesPYMK then DataHydration.Friends.FriendsStore.get() else nil

local function getHydratedFriendshipStatus(p2)
	local friendshipStatus = v6.GetFriendshipStatus(p2, { skipFetch = true })

	if friendshipStatus then
		return (friendshipStatus.data(false))
	end

	return nil
end

return function(p2, data)
	local v7

	if FFlagMigrateFriendshipStatusesPYMK then
		v7 = nil
	else
		v7 = useSelector(function(p3)
			local v8 = getDeepValue(p3, string.format("%s.Friends.friendshipStatus", Constants.RODUX_KEY))

			if v8 then
				return v8
			end

			if FFlagPYMKCarouselStableSelectors then
				return frozen
			end

			v8 = {}
			return v8
		end)
	end

	local v8

	if fFlagLuaAppEnableSduiHomePage then
		v8 = nil
	else
		v8 = useSelector(function(p3)
			local v9 = getDeepValue(
				p3,
				string.format("%s.Friends.recommendations.hasIncomingFriendRequest", Constants.RODUX_KEY)
			)

			if v9 then
				return v9
			end

			if FFlagPYMKCarouselStableSelectors then
				return frozen
			end

			v9 = {}
			return v9
		end)
	end

	local useCallback = react.useCallback
	local function fn(p3, p4)
		local userSeenCollectionPayload = buildUserSeenCollectionPayload(p3, p4)
		local userSeenCollection = EventNames.UserSeenCollection
		local v10 = {
			userId = userSeenCollectionPayload.userIds,
			absolutePosition = userSeenCollectionPayload.absolutePositions,
			presence = userSeenCollectionPayload.presences,
			recommendationRank = userSeenCollectionPayload.recommendationRanks,
			friendStatus = userSeenCollectionPayload.friendStatuses,
			recommendationContextType = userSeenCollectionPayload.recommendationContextTypes,
			isRecommendation = userSeenCollectionPayload.isRecommendations,
			universeId = userSeenCollectionPayload.universeIds,
			tileCount = userSeenCollectionPayload.tileCount,
			sessionEventCount = userSeenCollectionPayload.sessionEventCount,
			contentType = 0,
			interactionUuid = 0,
			collectionId = 0,
			collectionPosition = 0,
			positionsInRow = 0,
			rowNumbers = 0,
			feedRowNumbers = 0,
			totalNumberOfItems = 0
		}
		local v11 = if fFlagLuaAppUserSeenCollectionUnifiedFields then userSeenCollectionPayload.contentType else nil
		v10.contentType = v11

		local v12 = if fFlagLuaAppUserSeenCollectionUnifiedFields then HttpService:GenerateGUID(false) else nil
		v10.interactionUuid = v12

		local v13 = if fFlagLuaAppUserSeenCollectionUnifiedFields and data then data.collectionId else nil
		v10.collectionId = v13

		local v14 = if fFlagLuaAppUserSeenCollectionUnifiedFields and data then data.collectionPosition else nil
		v10.collectionPosition = v14

		local v15 = if fFlagLuaAppUserSeenCollectionUnifiedFields then userSeenCollectionPayload.absolutePositions else nil
		v10.positionsInRow = v15

		local v16 = if fFlagLuaAppUserSeenCollectionUnifiedFields then repeatValue(1, userSeenCollectionPayload.tileCount) else nil
		v10.rowNumbers = v16

		local v17 = if fFlagLuaAppUserSeenCollectionUnifiedFields and data and data.feedRowNumber then repeatValue(
			data.feedRowNumber,
			userSeenCollectionPayload.tileCount
		) else nil
		v10.feedRowNumbers = v17

		local v18 = if fFlagLuaAppUserSeenCollectionUnifiedFields and data then data.totalNumberOfItems else nil
		v10.totalNumberOfItems = v18
		p2(userSeenCollection, v10)
	end

	local collectionId = if fFlagLuaAppUserSeenCollectionUnifiedFields and data then data.collectionId else nil
	local collectionPosition

	if fFlagLuaAppUserSeenCollectionUnifiedFields and data then
		collectionPosition = data.collectionPosition
	end

	local feedRowNumber = if fFlagLuaAppUserSeenCollectionUnifiedFields and data then data.feedRowNumber else nil
	local v10 = if fFlagLuaAppUserSeenCollectionUnifiedFields and data then data.totalNumberOfItems else nil
	local v11 = useCallback(fn, {
		p2,
		collectionId,
		collectionPosition,
		feedRowNumber,
		v10
	})

	local function fn2(p3, p4, data2)
		if not data2 or data2.isButtonTile or data2.isTooltip then
			return nil
		end

		local v12 = v5.GetPresenceByUserId(tostring(p3), { skipFetch = true }).data(false) or {}
		local v13 = (v12.universeId == nil or tostring(v12.universeId) == "") and -1 or v12.universeId

		local v14 = {
			userId = p3,
			index = data2.absolutePosition or p4,
			presence = v12.userPresenceType or "Offline",
			friendStatus = 0,
			recommendationContextType = 0,
			recommendationRank = 0,
			isRecommendation = true,
			universeId = 0
		}
		local v16

		if FFlagMigrateFriendshipStatusesPYMK then
			local friendshipStatus = v6.GetFriendshipStatus(p3, { skipFetch = true })

			if friendshipStatus then
				v16 = friendshipStatus.data(false)
			end
		else
			v16 = v7[p3]
		end

		local v17

		if fFlagPymkCarouselExtendProps then
			if fFlagLuaAppEnableSduiHomePage or data2.hasIncomingFriendRequest ~= nil then
				v17 = data2.hasIncomingFriendRequest
			else
				v17 = v8[p3]
			end
		else
			v17 = if fFlagLuaAppEnableSduiHomePage then data2.hasIncomingFriendRequest else v8[p3]
		end

		v14.friendStatus = getFriendStatus(v16, v17)

		v14.recommendationContextType = not data2.recommendationContextType and "None"
			or formatRecommendationContextType(data2.recommendationContextType)

		v14.recommendationRank = data2.recommendationRank or -1

		v14.universeId = v13
		return v14
	end

	local v15 = useBatchedImpressions({
		batchTimeMs = fIntUserSeenCollectionBatchTimeMs,
		mapItem = react.useCallback(fn2, { if not FFlagMigrateFriendshipStatusesPYMK then v7 else nil, v8 }),
		onFlush = v11
	})

	return react.useMemo(function()
		return { addTileToCollection = v15.addImpression }
	end, { v15.addImpression })
end
