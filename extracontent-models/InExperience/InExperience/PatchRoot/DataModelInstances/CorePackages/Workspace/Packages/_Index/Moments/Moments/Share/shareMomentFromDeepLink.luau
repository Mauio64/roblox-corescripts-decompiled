local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local MomentsTypes = require(parent.MomentsTypes)

local copyMomentShareLink = require(script.Parent.copyMomentShareLink)
local fetchMomentsByIds = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local GetShareCountsStore = require(Moments.Stores.GetShareCountsStore)
local GetToastStore = require(Moments.Stores.GetToastStore)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local FFlagMomentsLinkCopiedOnce = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local FFlagMomentsLinkCopiedOnlyWhenCopied = require(Moments.Flags.FFlagMomentsLinkCopiedOnlyWhenCopied)

local MomentStatus = MomentsTypes.Enums.MomentStatus
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local v = {
	shareLinkTitle = "Feature.Moments.Label.ShareLinkTitle",
	linkCopied = "Feature.Moments.Label.LinkCopied",
	linkCopyFailed = "Feature.Moments.Label.LinkCopyFailed"
}

local function findShareableMoment(p: string)
	local localUserId = getLocalUserId()

	if localUserId == nil then
		return nil
	end

	local success, result = pcall(function()
		return fetchMomentsByIds({ p }, ShareLinkTargetIdType.FeedItemId):expect()
	end)

	if not success or type(result) ~= "table" or type(result.moments) ~= "table" then
		return nil
	end

	for _, moment in result.moments do
		local recommendationMetadata = moment.recommendationMetadata

		if
			recommendationMetadata ~= nil
			and type(recommendationMetadata.feedItemId) == "string"
			and string.lower(recommendationMetadata.feedItemId) == p
			and moment.creatorId == localUserId
			and moment.isModerated ~= true
			and moment.status ~= MomentStatus.Deleted
		then
			return moment
		end
	end

	return nil
end

local function dismissMomentsTabLinkCopied()
	local toastStore = GetToastStore(false)

	for _, v2 in toastStore.getToasts(false) do
		if v2.data.replaceKey == "MomentsLinkCopied" then
			toastStore.dismissToast(v2.id)
		end
	end
end

local function shareMomentFromDeepLink(data)
	task.spawn(function()
		local function notifyFailure()
			data.showAppToast(data.localize("Feature.Moments.Label.LinkCopyFailed"), false)
		end

		local feedItemId = data.feedItemId

		if feedItemId == nil or feedItemId == "" then
			data.showAppToast(data.localize(v.linkCopyFailed), false)

			return
		end

		local feedItemId2 = string.lower(feedItemId)

		local shareableMoment = findShareableMoment(feedItemId2)

		if shareableMoment == nil then
			data.showAppToast(data.localize(v.linkCopyFailed), false)

			return
		end

		local v2 = copyMomentShareLink({
			momentId = shareableMoment.momentId,
			feedItemId = feedItemId2,
			description = shareableMoment.metadata.description,
			title = data.localize("Feature.Moments.Label.ShareLinkTitle")
		})

		if v2 == "Failed" then
			data.showAppToast(data.localize(v.linkCopyFailed), false)

			return
		end

		GetShareCountsStore(false).markShared(shareableMoment.momentId)

		if not FFlagMomentsLinkCopiedOnlyWhenCopied or v2 == "Copied" then
			if FFlagMomentsLinkCopiedOnce then
				dismissMomentsTabLinkCopied()
			end

			data.showAppToast(data.localize("Feature.Moments.Label.LinkCopied"), FFlagMomentsLinkCopiedOnce)
		end
	end)
end

return shareMomentFromDeepLink
