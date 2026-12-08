local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsStoreTypes")

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local AvatarMomentPostHydration = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/AvatarMomentPostHydration")

local analytics = MomentsCommon.Analytics
local getAvatarPostPayload = AvatarMomentPostHydration.getAvatarPostPayload
local classifyPost = AvatarMomentPostHydration.classifyPost

local function hydrateAvatarMomentFeedItemFromPost(item, data, postAssetId)
	local v5 = "extractAvatarPostPayload"
	local success, result = pcall(function()
		local avatarPostPayload, v6 = getAvatarPostPayload(data)

		if avatarPostPayload == nil then
			v5 = "findInlineScene"
			return nil
		end

		if v6 == nil then
			v5 = "findOutfitAnnotation"
			return nil
		end

		v5 = "classifyAvatarPost"
		return classifyPost(item, data, avatarPostPayload, v6)
	end)

	if success and result ~= nil then
		return result
	end

	analytics.fireAnalyticsEvent(analytics.EventNames.AvatarMomentLoadFailed, {
		stage = v5,
		momentId = item.moment.momentId,
		feedItemId = item.moment.recommendationMetadata.feedItemId,
		postAssetId = tostring(postAssetId)
	})

	return nil
end

local function deferAvatarMomentFeedItems(items, p2)
	for k, item in items do
		if item.kind ~= "moment" then
			continue
		end

		local postAsset = item.moment.postAsset

		if not (postAsset ~= nil and postAsset.isAvatar == true) then
			continue
		end

		local postAssetId = postAsset.postAssetId

		if typeof(postAssetId) == "number" and not (postAssetId <= 0) then
			local v5 = { item = nil }
			local v6 = nil
			local v7 = v5
			local cachedPostAsset = p2.getCachedPostAsset(postAssetId)
			local signal, v8 = Signals.createSignal(false)
			local flag = false
			local function reportLoadFailure()
				if flag then
					return
				end

				flag = true
				analytics.fireAnalyticsEvent(analytics.EventNames.AvatarMomentLoadFailed, {
					stage = "loadPostAsset",
					momentId = item.moment.momentId,
					feedItemId = item.moment.recommendationMetadata.feedItemId,
					postAssetId = tostring(postAssetId)
				})
			end
			local computed = Signals.createComputed(function(p3)
				if not (signal(p3) and cachedPostAsset.status(p3) ~= "NotReady") then
					return nil
				end

				local data = cachedPostAsset.data(p3)

				if data == nil then
					reportLoadFailure()
					return v5
				end

				if data ~= v6 then
					v6 = data
					v7 = {
						item = hydrateAvatarMomentFeedItemFromPost(item, data, postAssetId)
					}
				end

				return v7
			end)

			items[k] = {
				kind = "avatarMoment",
				moment = item.moment,
				deferred = {
					startLoading = function()
						if signal(false) then
							return
						end

						p2.getAndFetchPostAsset(postAssetId)
						v8(true)
					end,
					getLoadResult = computed
				}
			}
		else
			analytics.fireAnalyticsEvent(analytics.EventNames.AvatarMomentLoadFailed, {
				stage = "validatePostAssetId",
				momentId = item.moment.momentId,
				feedItemId = item.moment.recommendationMetadata.feedItemId
			})
		end
	end
end

return deferAvatarMomentFeedItems
