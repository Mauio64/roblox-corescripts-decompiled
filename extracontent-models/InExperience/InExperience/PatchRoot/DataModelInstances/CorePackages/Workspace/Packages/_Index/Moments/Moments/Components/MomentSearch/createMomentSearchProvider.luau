local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Players = game:GetService("Players")
local SharedFlags = require(parent.SharedFlags)
require(parent.MomentsTypes)
local DataHydrationUtils = require(parent.DataHydration.DataHydrationUtils)
local GetModeratedItemsStore = require(Moments.Stores.GetModeratedItemsStore)
local GetDeletedMomentsStore = require(Moments.Stores.GetDeletedMomentsStore)
local GetMomentsStore = require(Moments.Stores.GetMomentsStore)
local MomentsGetMomentsCommentsStore

if SharedFlags.FFlagMomentsComments then
	MomentsGetMomentsCommentsStore = require(parent.DataHydration.MomentsGetMomentsCommentsStore)
else
	MomentsGetMomentsCommentsStore = nil
end

local MomentsCreateSearchStore = require(parent.DataHydration.MomentsCreateSearchStore)
local MomentsGetMomentsTrendingStore = require(parent.DataHydration.MomentsGetMomentsTrendingStore)
require(parent.DataHydration.MomentsStoreTypes)
require(script.Parent.MomentSearchProvider)
local GetReactionsStore = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStore = require(Moments.Stores.GetShareCountsStore)
local shouldShowMomentInFeed = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)

local function createMomentSearchProvider(store2)
	local v = typeof(store2) ~= "table" and {}
		or typeof(store2.searchAsync) == "function" and { store = store2 }
		or store2

	local store = v.store or MomentsCreateSearchStore()
	local trendingStore = v.trendingStore or MomentsGetMomentsTrendingStore(false)
	local getSessionId = v.getSessionId or function()
		return GetMomentsStore().getMomentsSessionId(false)
	end
	local v2

	if MomentsGetMomentsCommentsStore then
		v2 = MomentsGetMomentsCommentsStore(false)
	else
		v2 = nil
	end

	local v3 = {}
	local count = 0
	local flag = false

	local function clearRecommendations() -- 2 equivalent calls inferred from this helper
		v3 = {}
		count += 1
	end

	local v4 = DataHydrationUtils.observeLocalPlayerUserId(function()
		clearRecommendations() -- inferred equivalent call
	end)

	local function isEligible(p)
		local v5 = shouldShowMomentInFeed(p) and not GetModeratedItemsStore(false).getIsModerated(p.momentId)(false)

		if not v5 then
			return v5
		end

		if table.find(GetDeletedMomentsStore(false).getDeletedIds(false), p.momentId) == nil then
			return p.postAsset == nil or p.postAsset.isAvatar ~= true
		end

		return false
	end

	return {
		searchAsync = function(p: string, p2: string?)
			local v5

			if v2 then
				v5 = v2.getOwnerGeneration(false)
			end

			local async = store.searchAsync(p, p2)

			if v2 and v5 ~= nil and async.commentsByFeedItemId then
				v2.upsertMomentComments(async.commentsByFeedItemId, v5)
			end

			GetReactionsStore(false).setBatchReactionCounts(async.reactionsByMomentId or {})
			GetShareCountsStore(false).setBatchShareCounts(async.shareInfoByMomentId or {})
			local momentIds = {}

			for _, moment in async.moments do
				if isEligible(moment) then
					table.insert(momentIds, moment.momentId)
				end
			end

			return { momentIds = momentIds, nextCursor = async.nextCursor, reset = async.reset }
		end,
		fetchRecommendationsAsync = function()
			count += 1
			local v5 = count
			local userId

			if Players.LocalPlayer then
				userId = Players.LocalPlayer.UserId
			end

			local v6

			if SharedFlags.FFlagMomentsComments and v2 then
				v6 = v2.getOwnerGeneration(false)
			end

			local v7, v8 = trendingStore.getTrending(getSessionId(), nil):await()

			if flag or v5 ~= count then
				error("recommendations request superseded")
			end

			local v9

			if Players.LocalPlayer then
				v9 = Players.LocalPlayer.UserId
			end

			if userId ~= v9 then
				error("recommendations request owner changed")
			end

			if not v7 then
				error(v8)
			end

			GetReactionsStore(false).setBatchReactionCounts(v8.reactionsByMomentId or {})
			GetShareCountsStore(false).setBatchShareCounts(v8.shareInfoByMomentId or {})

			if SharedFlags.FFlagMomentsComments and v2 and v6 ~= nil and v8.commentsByFeedItemId then
				v2.upsertMomentComments(v8.commentsByFeedItemId, v6)
			end

			local momentsByMomentId = {}
			local momentIds = {}

			for _, moment in v8.moments do
				if not isEligible(moment) then
					continue
				end

				momentsByMomentId[moment.momentId] = moment
				table.insert(momentIds, moment.momentId)
			end

			v3 = momentsByMomentId
			return { momentIds = momentIds }
		end,
		getMoment = function(p: string)
			local selected = store.getMoment(p) or v3[p]

			if selected == nil or not isEligible(selected) then
				return nil
			end

			return selected
		end,
		getReactionCount = function(p: string)
			return GetReactionsStore(false).getTotalReactionCountForMoment(p)(false)
		end,
		dispose = function()
			if flag then
				return
			end

			flag = true
			clearRecommendations() -- inferred equivalent call
			v4()
			store.dispose()
		end
	}
end

return createMomentSearchProvider
