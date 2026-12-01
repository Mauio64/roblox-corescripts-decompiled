local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local MomentsTypes = require(parent.MomentsTypes)
local RobloxAppEvents = require(parent.RobloxAppEvents)

local GetDeepLinkStore = require(Moments.Stores.GetDeepLinkStore)

local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local function openEngagementToastTarget(data)
	local v = (data.kind == "comments" or data.kind == "likes" or data.kind == "rollup" and data.category == "commenter")
		and data.commentId ~= nil
	GetDeepLinkStore().setDeepLinkedMoment(
		data.feedItemId,
		ShareLinkTargetIdType.FeedItemId,
		v and { commentId = data.commentId } or nil
	)

	RobloxAppEvents.ReloadPage:fire(AppPage.Moments)
end

return openEngagementToastTarget
