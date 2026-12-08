require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsStoreTypes")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local fFlagMomentsRenderAvatarPostsInFeed = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags").FFlagMomentsRenderAvatarPostsInFeed

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local AvatarMomentPostHydration = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/AvatarMomentPostHydration")

local analytics = MomentsCommon.Analytics
local getAvatarPostPayload = AvatarMomentPostHydration.getAvatarPostPayload
local classifyPost = AvatarMomentPostHydration.classifyPost

local function hydrateAvatarMomentFeedItemsImpl(list, p2)
	local clone = table.clone(list)
	local v5 = {}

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
			local success, result = pcall(p2.getAndFetchPostAsset, postAssetId)

			if success then
				v5[k] = { item = item, postAssetId = postAssetId, result = result }
			else
				analytics.fireAnalyticsEvent(analytics.EventNames.AvatarMomentLoadFailed, {
					stage = "fetchPostAsset",
					momentId = item.moment.momentId,
					feedItemId = item.moment.recommendationMetadata.feedItemId,
					postAssetId = tostring(postAssetId)
				})
			end
		else
			analytics.fireAnalyticsEvent(analytics.EventNames.AvatarMomentLoadFailed, {
				stage = "validatePostAssetId",
				momentId = item.moment.momentId,
				feedItemId = item.moment.recommendationMetadata.feedItemId
			})
		end
	end

	for k, v6 in v5 do
		local item = v6.item
		local postAssetId = v6.postAssetId
		local result = v6.result
		local v7 = "loadPostAsset"
		local success, result2 = pcall(function()
			local v8 = result.status(false)

			while v8 == "NotReady" do
				task.wait()
				v8 = result.status(false)
			end

			local data = result.data(false)

			if data == nil then
				return nil
			end

			v7 = "extractAvatarPostPayload"
			local avatarPostPayload, v9 = getAvatarPostPayload(data)

			if avatarPostPayload == nil then
				v7 = "findInlineScene"
				return nil
			end

			if v9 == nil then
				v7 = "findOutfitAnnotation"
				return nil
			end

			v7 = "classifyAvatarPost"
			return classifyPost(item, data, avatarPostPayload, v9)
		end)

		if success and result2 ~= nil then
			clone[k] = result2
		else
			analytics.fireAnalyticsEvent(analytics.EventNames.AvatarMomentLoadFailed, {
				stage = v7,
				momentId = item.moment.momentId,
				feedItemId = item.moment.recommendationMetadata.feedItemId,
				postAssetId = tostring(postAssetId)
			})
		end
	end

	local result = {}

	for i = 1, #list do
		local v6 = clone[i]

		if v6 ~= nil then
			table.insert(result, v6)
		end
	end

	return result
end

local function hydrateAvatarMomentFeedItems(p2, p3)
	if fFlagMomentsRenderAvatarPostsInFeed then
		return hydrateAvatarMomentFeedItemsImpl(p2, p3)
	end

	return p2
end

return hydrateAvatarMomentFeedItems
