local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local MomentItem = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/MomentItem")
local MomentItemSkeleton = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/MomentItemSkeleton")

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/createMomentStore")

local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local MomentsTypes = require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
local fFlagMomentsServeEDPVideos = SharedFlags.FFlagMomentsServeEDPVideos
local fFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local fFlagMomentsHideOfficialContentLabel = SharedFlags.FFlagMomentsHideOfficialContentLabel
local FStringMomentsOfficialContentCreatorIds = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FStringMomentsOfficialContentCreatorIds")
local parseUserAllowList = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Utils/parseUserAllowList")

local GetMomentsPreferencesStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsPreferencesStore")
local GetFFlagMomentsRenderPostAssets = require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsCommon/GetFFlagMomentsRenderPostAssets")
local fFlagMomentsAvatarLookTryOn = SharedFlags.FFlagMomentsAvatarLookTryOn
local makeRecommendationAttribution = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/makeRecommendationAttribution")
local FFlagMomentsRecommendationContentType = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsRecommendationContentType")
local toMediaItem = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Media/toMediaItem")
local Comments = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments")

local momentMediaView = MomentsCommon.Media.MomentMediaView

local function momentAttribution(moment)
	if moment == nil then
		return nil
	end

	local recommendationMetadata = moment.recommendationMetadata

	if not FFlagMomentsRecommendationContentType then
		moment = nil
	end

	return makeRecommendationAttribution(recommendationMetadata, moment)
end

local function createMediaSurface(p2)
	local v5 = toMediaItem({ kind = "moment", moment = p2 })

	if v5 == nil then
		return nil
	end

	return React.createElement(momentMediaView, {
		momentId = v5.momentId,
		posterContent = v5.posterContent,
		showLoadingSkeleton = v5.captureType == Enum.CaptureType.Video,
		suppressTapToToggle = true,
		getScaleType = GetMomentsPreferencesStore(false).getMediaScaleType
	})
end

return {
	{
		kind = "moment",
		getKey = function(p2)
			local moment = p2.moment
			local recommendationMetadata = moment.recommendationMetadata

			if
				recommendationMetadata
				and recommendationMetadata.feedItemId
				and recommendationMetadata.feedItemId ~= ""
			then
				return recommendationMetadata.feedItemId
			end

			return moment.momentId
		end,
		getAttribution = function(p2)
			return momentAttribution(p2.moment)
		end,
		render = function(p2, p3)
			local moment = p2.moment

			if moment == nil then
				return nil
			end

			local v5 = nil

			if not GetFFlagMomentsRenderPostAssets() then
				local v6 = toMediaItem(p2)

				if v6 ~= nil then
					v5 = React.createElement(momentMediaView, {
						momentId = v6.momentId,
						posterContent = v6.posterContent,
						showLoadingSkeleton = v6.captureType == Enum.CaptureType.Video,
						suppressTapToToggle = true,
						getScaleType = GetMomentsPreferencesStore(false).getMediaScaleType
					})
				end
			end

			local recommendationMetadata = moment.recommendationMetadata
			local v6

			if moment ~= nil then
				local recommendationMetadata2 = moment.recommendationMetadata
				local v8 = if FFlagMomentsRecommendationContentType then moment else nil
				v6 = makeRecommendationAttribution(recommendationMetadata2, v8)
			end

			local v7 = moment.metadata.partnerUploadType == "influencer"
			local v8 = {
				kind = "experience",
				momentId = moment.momentId,
				creatorId = moment.creatorId,
				placeId = moment.metadata.placeId or 0,
				universeId = moment.metadata.universeId or 0,
				outfitId = 0,
				isSponsored = 0,
				isOfficialContent = 0,
				description = 0,
				isModerated = 0,
				isPending = 0,
				commentCount = 0,
				feedItemId = 0,
				feedSessionId = 0,
				contentType = 0
			}
			local v9 = if fFlagMomentsAvatarLookTryOn then moment.metadata.outfitId else nil
			v8.outfitId = v9
			v8.isSponsored = v7
			local v10

			if fFlagMomentsHideOfficialContentLabel then
				v10 = not (moment.creatorId == nil) and parseUserAllowList(FStringMomentsOfficialContentCreatorIds, moment.creatorId)
			end

			v8.isOfficialContent = v10

			v8.description = moment.metadata.description
			v8.isModerated = moment.isModerated == true
			v8.isPending = fFlagMomentsOptimisticProfilePending
				and moment.status == MomentsTypes.Enums.MomentStatus.Pending
			local v11 = if SharedFlags.FFlagMomentsComments then Comments.getSeededCommentCount(moment.comments) else nil
			v8.commentCount = v11

			local v12 = if recommendationMetadata ~= nil then recommendationMetadata.feedItemId else nil
			v8.feedItemId = v12
			local v13 = if recommendationMetadata ~= nil then recommendationMetadata.tracingId else nil
			v8.feedSessionId = v13

			local v14 = if FFlagMomentsRecommendationContentType and v6 ~= nil then v6.contentType else nil
			v8.contentType = v14

			local createElement = React.createElement

			local v17 = if GetFFlagMomentsRenderPostAssets() then createMediaSurface else nil
			local element = createElement(MomentItem, {
				data = v8,
				mediaSurface = v5,
				renderMediaSurface = v17,
				moment = moment
			})

			if not fFlagMomentsServeEDPVideos or moment.entityType ~= "edpVideo" then
				return element
			end

			local EdpVideoEligibilityContainer = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/EdpVideoEligibility/EdpVideoEligibilityContainer")
			return React.createElement(EdpVideoEligibilityContainer, {
				momentId = moment.momentId,
				universeId = moment.metadata.universeId,
				content = element,
				loadingContent = React.createElement(MomentItemSkeleton)
			})
		end
	},
	{
		kind = "skeleton",
		getKey = function(p2): string
			return "__feed_skeleton__"
		end,
		getAttribution = function(p2): nil
			return nil
		end,
		render = function(p2, p3)
			return React.createElement(MomentItemSkeleton)
		end
	}
}
