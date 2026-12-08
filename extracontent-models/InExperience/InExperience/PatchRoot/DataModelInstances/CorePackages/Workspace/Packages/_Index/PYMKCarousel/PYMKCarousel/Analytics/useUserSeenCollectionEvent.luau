local HttpService = game:GetService("HttpService")
local parent = script.Parent.Parent
local Constants = require(parent.Common.Constants)
local dependencies = require(parent.dependencies)
local parent2 = parent.Parent

local react = dependencies.React
local useSelector = dependencies.Hooks.useSelector
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue

local formatRecommendationContextType = dependencies.SocialLuaAnalytics.Analytics.Formatters.formatRecommendationContextType
local buildUserSeenCollectionPayload = dependencies.SocialLuaAnalytics.Analytics.buildUserSeenCollectionPayload
local repeatValue = dependencies.SocialLuaAnalytics.Analytics.Formatters.repeatValue
local DataHydration = require(parent2.DataHydration)
local Impressions = require(parent2.Impressions)
local SharedFlags = require(parent2.SharedFlags)

local EventNames = require(script.Parent.EventNames)
local getFriendStatus = require(script.Parent.getFriendStatus)
local useBatchedImpressions = Impressions.useBatchedImpressions

local FFlagMigrateFriendshipStatusesPYMK = require(parent.Flags.FFlagMigrateFriendshipStatusesPYMK)
local FIntUserSeenCollectionBatchTimeMs = SharedFlags.FIntUserSeenCollectionBatchTimeMs
local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlags.FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local FFlagPYMKCarouselStableSelectors = require(parent.Flags.FFlagPYMKCarouselStableSelectors)
local FFlagPymkCarouselExtendProps = SharedFlags.FFlagPymkCarouselExtendProps

local frozen = table.freeze({})

local v = DataHydration.Presence.PresenceStore.get()
local v2

if FFlagMigrateFriendshipStatusesPYMK then
	v2 = DataHydration.Friends.FriendsStore.get()
else
	v2 = nil
end

local function getHydratedFriendshipStatus(p: string) -- 1 equivalent call inferred from this helper
	local friendshipStatus = v2.GetFriendshipStatus(p, { skipFetch = true })

	if friendshipStatus then
		return (friendshipStatus.data(false))
	end

	return nil
end

return function(callback, data)
	local v3

	if FFlagMigrateFriendshipStatusesPYMK then
		v3 = nil
	else
		v3 = useSelector(function(p)
			local v4 = getDeepValue(p, string.format("%s.Friends.friendshipStatus", Constants.RODUX_KEY))

			if v4 then
				return v4
			end

			if FFlagPYMKCarouselStableSelectors then
				return frozen
			end

			return {}
		end)
	end

	local v4

	if FFlagLuaAppEnableSduiHomePage then
		v4 = nil
	else
		v4 = useSelector(function(p)
			local v5 = getDeepValue(
				p,
				string.format("%s.Friends.recommendations.hasIncomingFriendRequest", Constants.RODUX_KEY)
			)

			if v5 then
				return v5
			end

			if FFlagPYMKCarouselStableSelectors then
				return frozen
			end

			return {}
		end)
	end

	local useCallback = react.useCallback
	local function fn(p, p2: number)
		local userSeenCollectionPayload = buildUserSeenCollectionPayload(p, p2)
		local userSeenCollection = EventNames.UserSeenCollection
		local v5 = {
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
		local contentType

		if FFlagLuaAppUserSeenCollectionUnifiedFields then
			contentType = userSeenCollectionPayload.contentType
		end

		v5.contentType = contentType
		local interactionUuid

		if FFlagLuaAppUserSeenCollectionUnifiedFields then
			interactionUuid = HttpService:GenerateGUID(false)
		end

		v5.interactionUuid = interactionUuid
		local collectionId

		if FFlagLuaAppUserSeenCollectionUnifiedFields and data then
			collectionId = data.collectionId
		end

		v5.collectionId = collectionId
		local collectionPosition

		if FFlagLuaAppUserSeenCollectionUnifiedFields and data then
			collectionPosition = data.collectionPosition
		end

		v5.collectionPosition = collectionPosition
		local positionsInRow

		if FFlagLuaAppUserSeenCollectionUnifiedFields then
			positionsInRow = userSeenCollectionPayload.absolutePositions
		end

		v5.positionsInRow = positionsInRow
		local rowNumbers

		if FFlagLuaAppUserSeenCollectionUnifiedFields then
			rowNumbers = repeatValue(1, userSeenCollectionPayload.tileCount)
		end

		v5.rowNumbers = rowNumbers
		local feedRowNumbers

		if FFlagLuaAppUserSeenCollectionUnifiedFields and data and data.feedRowNumber then
			feedRowNumbers = repeatValue(data.feedRowNumber, userSeenCollectionPayload.tileCount)
		end

		v5.feedRowNumbers = feedRowNumbers
		local totalNumberOfItems

		if FFlagLuaAppUserSeenCollectionUnifiedFields and data then
			totalNumberOfItems = data.totalNumberOfItems
		end

		v5.totalNumberOfItems = totalNumberOfItems
		callback(userSeenCollection, v5)
	end

	local collectionId

	if FFlagLuaAppUserSeenCollectionUnifiedFields and data then
		collectionId = data.collectionId
	end

	local collectionPosition

	if FFlagLuaAppUserSeenCollectionUnifiedFields and data then
		collectionPosition = data.collectionPosition
	end

	local feedRowNumber

	if FFlagLuaAppUserSeenCollectionUnifiedFields and data then
		feedRowNumber = data.feedRowNumber
	end

	local v5

	if FFlagLuaAppUserSeenCollectionUnifiedFields and data then
		v5 = data.totalNumberOfItems
	end

	local onFlush = useCallback(fn, {
		callback,
		collectionId,
		collectionPosition,
		feedRowNumber,
		v5
	})

	local useCallback2 = react.useCallback
	local function fn2(userId: string, p: number, data2)
		if not data2 or data2.isButtonTile or data2.isTooltip then
			return nil
		end

		local v6 = v.GetPresenceByUserId(tostring(userId), { skipFetch = true }).data(false) or {}
		local universeId = (v6.universeId == nil or tostring(v6.universeId) == "") and -1 or v6.universeId

		local v7 = {
			userId = userId,
			index = data2.absolutePosition or p,
			presence = v6.userPresenceType or "Offline",
			friendStatus = 0,
			recommendationContextType = 0,
			recommendationRank = 0,
			isRecommendation = true,
			universeId = 0
		}
		local v8

		if FFlagMigrateFriendshipStatusesPYMK then
			v8 = getHydratedFriendshipStatus(userId) -- inferred equivalent call
		else
			v8 = v3[userId]
		end

		local v9

		if FFlagPymkCarouselExtendProps then
			if FFlagLuaAppEnableSduiHomePage or data2.hasIncomingFriendRequest ~= nil then
				v9 = data2.hasIncomingFriendRequest
			else
				v9 = v4[userId]
			end
		elseif FFlagLuaAppEnableSduiHomePage then
			v9 = data2.hasIncomingFriendRequest
		else
			v9 = v4[userId]
		end

		v7.friendStatus = getFriendStatus(v8, v9)

		v7.recommendationContextType = not data2.recommendationContextType and "None"
			or formatRecommendationContextType(data2.recommendationContextType)

		v7.recommendationRank = data2.recommendationRank or -1

		v7.universeId = universeId
		return v7
	end

	local v6

	if not FFlagMigrateFriendshipStatusesPYMK then
		v6 = v3
	end

	local v7 = useBatchedImpressions({
		batchTimeMs = FIntUserSeenCollectionBatchTimeMs,
		mapItem = useCallback2(fn2, { v6, v4 }),
		onFlush = onFlush
	})

	return react.useMemo(function()
		return { addTileToCollection = v7.addImpression }
	end, { v7.addImpression })
end
