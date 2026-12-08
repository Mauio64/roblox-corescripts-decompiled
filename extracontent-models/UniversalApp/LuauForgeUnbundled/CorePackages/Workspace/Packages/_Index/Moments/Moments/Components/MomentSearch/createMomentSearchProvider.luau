local Players = game:GetService("Players")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")
local DataHydrationUtils = require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/DataHydrationUtils")
local GetModeratedItemsStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetModeratedItemsStore")
local GetDeletedMomentsStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetDeletedMomentsStore")
local GetMomentsStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore")
local v5 = if SharedFlags.FFlagMomentsComments then require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsGetMomentsCommentsStore") else nil

local MomentsCreateSearchStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsCreateSearchStore")
local MomentsGetMomentsTrendingStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsGetMomentsTrendingStore")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsStoreTypes")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchProvider")
local GetReactionsStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetReactionsStore")
local GetShareCountsStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetShareCountsStore")
local shouldShowMomentInFeed = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/shouldShowMomentInFeed")

local function createMomentSearchProvider(p2)
	local v6 = typeof(p2) ~= "table" and {} or typeof(p2.searchAsync) == "function" and {
		store = p2
	} or p2

	local store = v6.store or MomentsCreateSearchStore()
	local trendingStore = v6.trendingStore or MomentsGetMomentsTrendingStore(false)
	local getSessionId = v6.getSessionId or function()
		return GetMomentsStore().getMomentsSessionId(false)
	end

	local v7 = if v5 then v5(false) else nil

	local v8 = {}
	local count = 0
	local flag = false

	local function clearRecommendations()
		v8 = {}
		count += 1
	end

	local v9 = DataHydrationUtils.observeLocalPlayerUserId(function()
		v8 = {}
		count += 1
	end)

	local function isEligible(p3)
		local v10 = shouldShowMomentInFeed(p3) and not GetModeratedItemsStore(false).getIsModerated(p3.momentId)(false)

		if not v10 then
			return v10
		end

		if table.find(GetDeletedMomentsStore(false).getDeletedIds(false), p3.momentId) == nil then
			v10 = p3.postAsset == nil or p3.postAsset.isAvatar ~= true
		else
			v10 = false
		end

		return v10
	end

	return {
		searchAsync = function(p3, p4)
			local v10 = if v7 then v7.getOwnerGeneration(false) else nil
			local async = store.searchAsync(p3, p4)

			if v7 and v10 ~= nil and async.commentsByFeedItemId then
				v7.upsertMomentComments(async.commentsByFeedItemId, v10)
			end

			GetReactionsStore(false).setBatchReactionCounts(async.reactionsByMomentId or {})
			GetShareCountsStore(false).setBatchShareCounts(async.shareInfoByMomentId or {})
			local momentIds = {}

			for k, moment in async.moments do
				if isEligible(moment) then
					table.insert(momentIds, moment.momentId)
				end
			end

			return {
				momentIds = momentIds,
				nextCursor = async.nextCursor,
				reset = async.reset
			}
		end,
		fetchRecommendationsAsync = function()
			count += 1
			local v10 = count
			local userId = if Players.LocalPlayer then Players.LocalPlayer.UserId else nil
			local v11 = if SharedFlags.FFlagMomentsComments and v7 then v7.getOwnerGeneration(false) else nil

			local v12, v13 = trendingStore.getTrending(getSessionId(), nil):await()

			if flag or v10 ~= count then
				error("recommendations request superseded")
			end

			local v14 = if Players.LocalPlayer then Players.LocalPlayer.UserId else nil

			if userId ~= v14 then
				error("recommendations request owner changed")
			end

			if not v12 then
				error(v13)
			end

			GetReactionsStore(false).setBatchReactionCounts(v13.reactionsByMomentId or {})
			GetShareCountsStore(false).setBatchShareCounts(v13.shareInfoByMomentId or {})

			if SharedFlags.FFlagMomentsComments and v7 and v11 ~= nil and v13.commentsByFeedItemId then
				v7.upsertMomentComments(v13.commentsByFeedItemId, v11)
			end

			local momentsByMomentId = {}
			local momentIds = {}

			for k, moment in v13.moments do
				if not isEligible(moment) then
					continue
				end

				momentsByMomentId[moment.momentId] = moment
				table.insert(momentIds, moment.momentId)
			end

			v8 = momentsByMomentId
			return { momentIds = momentIds }
		end,
		getMoment = function(p3)
			local v10 = store.getMoment(p3) or v8[p3]

			if v10 == nil or not isEligible(v10) then
				return nil
			end

			return v10
		end,
		getReactionCount = function(p3)
			return GetReactionsStore(false).getTotalReactionCountForMoment(p3)(false)
		end,
		dispose = function()
			if flag then
				return
			end

			flag = true
			v8 = {}
			count += 1

			v9()
			store.dispose()
		end
	}
end

return createMomentSearchProvider
