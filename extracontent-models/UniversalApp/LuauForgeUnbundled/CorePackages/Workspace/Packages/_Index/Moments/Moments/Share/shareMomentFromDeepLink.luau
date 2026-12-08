local MomentsTypes = require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")

local copyMomentShareLink = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Share/copyMomentShareLink")
local fetchMomentsByIds = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/fetchMomentsByIds")
local GetShareCountsStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetShareCountsStore")
local GetToastStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetToastStore")
local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Utils/getLocalUserId")
local FFlagMomentsLinkCopiedOnce = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsLinkCopiedOnce")
local FFlagMomentsLinkCopiedOnlyWhenCopied = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsLinkCopiedOnlyWhenCopied")

local momentStatus = MomentsTypes.Enums.MomentStatus
local shareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local v5 = {
	shareLinkTitle = "Feature.Moments.Label.ShareLinkTitle",
	linkCopied = "Feature.Moments.Label.LinkCopied",
	linkCopyFailed = "Feature.Moments.Label.LinkCopyFailed"
}

local function findShareableMoment(p2)
	local v6 = getLocalUserId()

	if v6 == nil then
		return nil
	end

	local success, result = pcall(function()
		return fetchMomentsByIds({ p2 }, shareLinkTargetIdType.FeedItemId):expect()
	end)

	if not success or type(result) ~= "table" or type(result.moments) ~= "table" then
		return nil
	end

	for k, moment in result.moments do
		local recommendationMetadata = moment.recommendationMetadata

		if
			recommendationMetadata ~= nil
			and type(recommendationMetadata.feedItemId) == "string"
			and string.lower(recommendationMetadata.feedItemId) == p2
			and moment.creatorId == v6
			and moment.isModerated ~= true
			and moment.status ~= momentStatus.Deleted
		then
			return moment
		end
	end

	return nil
end

local function dismissMomentsTabLinkCopied()
	local v6 = GetToastStore(false)

	for k, v7 in v6.getToasts(false) do
		if v7.data.replaceKey == "MomentsLinkCopied" then
			v6.dismissToast(v7.id)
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
			data.showAppToast(data.localize(v5.linkCopyFailed), false)

			return
		end

		local v6 = string.lower(feedItemId)

		local shareableMoment = findShareableMoment(v6)

		if shareableMoment == nil then
			data.showAppToast(data.localize(v5.linkCopyFailed), false)

			return
		end

		local v7 = copyMomentShareLink({
			momentId = shareableMoment.momentId,
			feedItemId = v6,
			description = shareableMoment.metadata.description,
			title = data.localize("Feature.Moments.Label.ShareLinkTitle")
		})

		if v7 == "Failed" then
			data.showAppToast(data.localize(v5.linkCopyFailed), false)

			return
		end

		GetShareCountsStore(false).markShared(shareableMoment.momentId)

		if not FFlagMomentsLinkCopiedOnlyWhenCopied or v7 == "Copied" then
			if FFlagMomentsLinkCopiedOnce then
				dismissMomentsTabLinkCopied()
			end

			data.showAppToast(data.localize("Feature.Moments.Label.LinkCopied"), FFlagMomentsLinkCopiedOnce)
		end
	end)
end

return shareMomentFromDeepLink
