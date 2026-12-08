local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

require(parent.DataHydration.MomentsStoreTypes)
local MomentsCommon = require(parent.MomentsCommon)
local SharedFlags = require(parent.SharedFlags)
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed

require(Moments.Components.Feed.FeedTypes)
local AvatarMomentPostHydration = require(script.Parent.AvatarMomentPostHydration)

local Analytics = MomentsCommon.Analytics
local getAvatarPostPayload = AvatarMomentPostHydration.getAvatarPostPayload
local classifyPost = AvatarMomentPostHydration.classifyPost

local function hydrateAvatarMomentFeedItemsImpl(list, p)
	local clone = table.clone(list)
	local v = {}

	for k, item in list do
		if item.kind ~= "moment" then
			continue
		end

		local postAsset = item.moment.postAsset

		if not (postAsset ~= nil and postAsset.isAvatar == true) then
			continue
		end

		local postAssetId = postAsset.postAssetId

		if typeof(postAssetId) == "number" and not (postAssetId <= 0) then
			clone[k] = nil
			local success, result = pcall(p.getAndFetchPostAsset, postAssetId)

			if success then
				v[k] = { item = item, postAssetId = postAssetId, result = result }
			else
				Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
					stage = "fetchPostAsset",
					momentId = item.moment.momentId,
					feedItemId = item.moment.recommendationMetadata.feedItemId,
					postAssetId = tostring(postAssetId)
				})
			end
		else
			Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
				stage = "validatePostAssetId",
				momentId = item.moment.momentId,
				feedItemId = item.moment.recommendationMetadata.feedItemId
			})
		end
	end

	for k, v2 in v do
		local item = v2.item
		local postAssetId = v2.postAssetId
		local result = v2.result
		local stage = "loadPostAsset"
		local success, result2 = pcall(function()
			local v3 = result.status(false)

			while v3 == "NotReady" do
				task.wait()
				v3 = result.status(false)
			end

			local data = result.data(false)

			if data == nil then
				return nil
			end

			stage = "extractAvatarPostPayload"
			local avatarPostPayload, v4 = getAvatarPostPayload(data)

			if avatarPostPayload == nil then
				stage = "findInlineScene"
				return nil
			end

			if v4 == nil then
				stage = "findOutfitAnnotation"
				return nil
			end

			stage = "classifyAvatarPost"
			return classifyPost(item, data, avatarPostPayload, v4)
		end)

		if success and result2 ~= nil then
			clone[k] = result2
		else
			Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
				stage = stage,
				momentId = item.moment.momentId,
				feedItemId = item.moment.recommendationMetadata.feedItemId,
				postAssetId = tostring(postAssetId)
			})
		end
	end

	local result = {}

	for i = 1, #list do
		local v2 = clone[i]

		if v2 ~= nil then
			table.insert(result, v2)
		end
	end

	return result
end

local function hydrateAvatarMomentFeedItems(p, p2)
	if FFlagMomentsRenderAvatarPostsInFeed then
		return hydrateAvatarMomentFeedItemsImpl(p, p2)
	end

	return p
end

return hydrateAvatarMomentFeedItems
