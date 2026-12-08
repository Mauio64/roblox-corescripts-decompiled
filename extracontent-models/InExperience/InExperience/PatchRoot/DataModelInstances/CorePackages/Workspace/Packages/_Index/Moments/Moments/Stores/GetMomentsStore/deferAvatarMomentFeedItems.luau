local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Signals = require(parent.Signals)
local MomentsCommon = require(parent.MomentsCommon)
require(parent.DataHydration.MomentsStoreTypes)

require(Moments.Components.Feed.FeedTypes)
local AvatarMomentPostHydration = require(script.Parent.AvatarMomentPostHydration)

local Analytics = MomentsCommon.Analytics
local getAvatarPostPayload = AvatarMomentPostHydration.getAvatarPostPayload
local classifyPost = AvatarMomentPostHydration.classifyPost

local function hydrateAvatarMomentFeedItemFromPost(item, data, postAssetId: number)
	local stage = "extractAvatarPostPayload"
	local success, result = pcall(function()
		local avatarPostPayload, v = getAvatarPostPayload(data)

		if avatarPostPayload == nil then
			stage = "findInlineScene"
			return nil
		end

		if v == nil then
			stage = "findOutfitAnnotation"
			return nil
		end

		stage = "classifyAvatarPost"
		return classifyPost(item, data, avatarPostPayload, v)
	end)

	if success and result ~= nil then
		return result
	end

	Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
		stage = stage,
		momentId = item.moment.momentId,
		feedItemId = item.moment.recommendationMetadata.feedItemId,
		postAssetId = tostring(postAssetId)
	})

	return nil
end

local function deferAvatarMomentFeedItems(items, p)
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
			local v = { item = nil }
			local v2 = nil
			local v3 = v
			local cachedPostAsset = p.getCachedPostAsset(postAssetId)
			local signal, v4 = Signals.createSignal(false)
			local flag = false
			local function reportLoadFailure()
				if flag then
					return
				end

				flag = true
				Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
					stage = "loadPostAsset",
					momentId = item.moment.momentId,
					feedItemId = item.moment.recommendationMetadata.feedItemId,
					postAssetId = tostring(postAssetId)
				})
			end
			local getLoadResult = Signals.createComputed(function(p2)
				if not (signal(p2) and cachedPostAsset.status(p2) ~= "NotReady") then
					return nil
				end

				local data = cachedPostAsset.data(p2)

				if data == nil then
					reportLoadFailure()
					return v
				end

				if data ~= v2 then
					v2 = data
					v3 = {
						item = hydrateAvatarMomentFeedItemFromPost(item, data, postAssetId)
					}
				end

				return v3
			end)

			items[k] = {
				kind = "avatarMoment",
				moment = item.moment,
				deferred = {
					startLoading = function()
						if signal(false) then
							return
						end

						p.getAndFetchPostAsset(postAssetId)
						v4(true)
					end,
					getLoadResult = getLoadResult
				}
			}
		else
			Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
				stage = "validatePostAssetId",
				momentId = item.moment.momentId,
				feedItemId = item.moment.recommendationMetadata.feedItemId
			})
		end
	end
end

return deferAvatarMomentFeedItems
