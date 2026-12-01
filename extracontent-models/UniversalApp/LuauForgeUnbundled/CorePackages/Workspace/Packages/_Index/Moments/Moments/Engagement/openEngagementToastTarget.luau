local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RobloxAppEnums").AppPage
local MomentsTypes = require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")
local RobloxAppEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RobloxAppEvents")

local GetDeepLinkStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetDeepLinkStore")

local shareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local function openEngagementToastTarget(data)
	local v5 = (data.kind == "comments" or data.kind == "likes" or data.kind == "rollup" and data.category == "commenter")
		and data.commentId ~= nil
	GetDeepLinkStore().setDeepLinkedMoment(
		data.feedItemId,
		shareLinkTargetIdType.FeedItemId,
		v5 and { commentId = data.commentId } or nil
	)

	RobloxAppEvents.ReloadPage:fire(appPage.Moments)
end

return openEngagementToastTarget
