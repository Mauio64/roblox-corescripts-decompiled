require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")

local analytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon").Analytics

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Constants")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Enums/MomentsFeedType")
local emitRecommendationImpression = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/emitRecommendationImpression")
local emitRecommendationAction = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/emitRecommendationAction")
local emitRecommendationPreference = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/emitRecommendationPreference")

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/SignalTracker")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
local fFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCreatorFollowPreference = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCreatorFollowPreference")
local fFlagMomentsAvatarRecommendationActions = SharedFlags.FFlagMomentsAvatarRecommendationActions

local v5 = {
	AddReaction = Constants.RecommendationActionType.AddReaction,
	RemoveReaction = Constants.RecommendationActionType.RemoveReaction,
	Share = Constants.RecommendationActionType.Share,
	Report = Constants.RecommendationActionType.Report,
	Join = Constants.RecommendationActionType.Play,
	Comment = 0,
	CommentDelete = 0,
	CommentSectionOpen = 0,
	AvatarOutfitTryOn = 0,
	AvatarOutfitBuyScreenOpen = 0,
	Purchase = 0
}
local v6 = if fFlagMomentsComments then Constants.RecommendationActionType.Comment else nil
v5.Comment = v6
local v7 = if fFlagMomentsComments then Constants.RecommendationActionType.CommentDelete else nil
v5.CommentDelete = v7
local v8 = if fFlagMomentsComments then Constants.RecommendationActionType.CommentSectionOpen else nil
v5.CommentSectionOpen = v8

local v9 = if fFlagMomentsAvatarRecommendationActions then Constants.RecommendationActionType.AvatarOutfitTryOn else nil
v5.AvatarOutfitTryOn = v9

local v10 = if fFlagMomentsAvatarRecommendationActions then Constants.RecommendationActionType.AvatarOutfitBuyScreenOpen else nil
v5.AvatarOutfitBuyScreenOpen = v10

local v11 = if fFlagMomentsAvatarRecommendationActions then Constants.RecommendationActionType.Purchase else nil
v5.Purchase = v11

local v12 = { AddFollow = true, RemoveFollow = true }

local v13 = {
	AddFollow = Constants.RecommendationPreferenceType.AddFollow,
	RemoveFollow = Constants.RecommendationPreferenceType.RemoveFollow
}

local v14 = {
	AddReaction = "reaction_add",
	RemoveReaction = "reaction_remove",
	Share = "share",
	Report = "report",
	Join = "join"
}

local function getSignalValue(p2, p3)
	if p2 == "AddReaction" or p2 == "RemoveReaction" then
		return p3.reactionType or ""
	end

	return ""
end

local function createRecommendationTelemetry(data)
	local getMomentsSessionId = data.getMomentsSessionId
	local signalTracker = data.signalTracker
	local feedType = data.feedType

	return {
		logView = function(data2, p2)
			emitRecommendationImpression({
				itemId = data2.itemId,
				tracingId = data2.tracingId or "",
				momentsSessionId = getMomentsSessionId(false),
				position = p2.itemPosition,
				durationSeconds = p2.durationSeconds,
				contentType = data2.contentType,
				feedType = feedType
			})

			if signalTracker then
				signalTracker:recordSignal(data2.itemId, "View", string.format("%.1f", p2.durationSeconds))
			end
		end,
		logAction = function(p2, data2, data3)
			local v15 = v5[p2]

			if v15 == nil then
				if signalTracker and v12[p2] then
					signalTracker:recordSignal(
						data2.itemId,
						p2,
						(p2 == "AddReaction" or p2 == "RemoveReaction") and data3.reactionType or ""
					)
				end

				return nil
			else
				local v16 = v14[p2]

				if v16 ~= nil then
					analytics.reportMomentsEngagement(v16)
				end

				local v18 = {
					itemId = data2.itemId,
					tracingId = data2.tracingId or "",
					momentsSessionId = 0,
					actionType = 0,
					reactionType = 0,
					destinationPlaceId = 0,
					commentText = 0,
					actionWeight = 0,
					contentType = 0,
					commentSectionOpenDurationSeconds = 0,
					avatarOutfitTryOnDurationSeconds = 0,
					avatarOutfitBuyScreenOpenDurationSeconds = 0,
					robuxSpent = 0,
					feedType = 0
				}
				local v19 = if fFlagMomentsComments and data3.momentsSessionId ~= nil then data3.momentsSessionId else getMomentsSessionId(false)
				v18.momentsSessionId = v19

				v18.actionType = v15
				v18.reactionType = data3.reactionType
				v18.destinationPlaceId = data3.destinationPlaceId
				v18.commentText = data3.commentText
				v18.actionWeight = data3.actionWeight
				v18.contentType = data2.contentType

				local v20 = if fFlagMomentsComments then data3.commentSectionOpenDurationSeconds else nil
				v18.commentSectionOpenDurationSeconds = v20

				local v21 = if fFlagMomentsAvatarRecommendationActions then data3.avatarOutfitTryOnDurationSeconds else nil
				v18.avatarOutfitTryOnDurationSeconds = v21

				local v22 = if fFlagMomentsAvatarRecommendationActions then data3.avatarOutfitBuyScreenOpenDurationSeconds else nil
				v18.avatarOutfitBuyScreenOpenDurationSeconds = v22

				local v23 = if fFlagMomentsAvatarRecommendationActions then data3.robuxSpent else nil
				v18.robuxSpent = v23
				v18.feedType = feedType
				local v24 = emitRecommendationAction(v18)

				if signalTracker then
					signalTracker:recordSignal(
						data2.itemId,
						p2,
						(p2 == "AddReaction" or p2 == "RemoveReaction") and data3.reactionType or ""
					)
				end

				return v24
			end
		end,
		logPreference = FFlagMomentsCreatorFollowPreference and function(p2, data2)
			emitRecommendationPreference({
				targetType = Constants.RecommendationPreferenceTargetType.User,
				targetId = data2.targetId,
				preferenceType = v13[p2],
				tracingId = data2.tracingId or "",
				itemId = data2.itemId
			})

			if signalTracker and data2.itemId ~= nil and data2.itemId ~= "" then
				signalTracker:recordSignal(data2.itemId, p2)
			end
		end or nil
	}
end

return createRecommendationTelemetry
