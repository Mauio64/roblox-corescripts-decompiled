local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

require(parent.Signals)

local MomentsCommon = require(parent.MomentsCommon)
local Analytics = MomentsCommon.Analytics

local Constants = require(Moments.Constants)
require(Moments.Enums.MomentsFeedType)
local emitRecommendationImpression = require(Moments.Analytics.emitRecommendationImpression)
local emitRecommendationAction = require(Moments.Analytics.emitRecommendationAction)
local emitRecommendationPreference = require(Moments.Analytics.emitRecommendationPreference)

require(Moments.SignalTracker)
require(script.Parent.FeedTypes)
local SharedFlags = require(parent.SharedFlags)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCreatorFollowPreference = require(Moments.Flags.FFlagMomentsCreatorFollowPreference)
local FFlagMomentsAvatarRecommendationActions = SharedFlags.FFlagMomentsAvatarRecommendationActions

local v = {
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
local comment

if FFlagMomentsComments then
	comment = Constants.RecommendationActionType.Comment
end

v.Comment = comment
local commentDelete

if FFlagMomentsComments then
	commentDelete = Constants.RecommendationActionType.CommentDelete
end

v.CommentDelete = commentDelete
local commentSectionOpen

if FFlagMomentsComments then
	commentSectionOpen = Constants.RecommendationActionType.CommentSectionOpen
end

v.CommentSectionOpen = commentSectionOpen
local avatarOutfitTryOn

if FFlagMomentsAvatarRecommendationActions then
	avatarOutfitTryOn = Constants.RecommendationActionType.AvatarOutfitTryOn
end

v.AvatarOutfitTryOn = avatarOutfitTryOn
local avatarOutfitBuyScreenOpen

if FFlagMomentsAvatarRecommendationActions then
	avatarOutfitBuyScreenOpen = Constants.RecommendationActionType.AvatarOutfitBuyScreenOpen
end

v.AvatarOutfitBuyScreenOpen = avatarOutfitBuyScreenOpen
local purchase

if FFlagMomentsAvatarRecommendationActions then
	purchase = Constants.RecommendationActionType.Purchase
end

v.Purchase = purchase

local v2 = { AddFollow = true, RemoveFollow = true }

local v3 = {
	AddFollow = Constants.RecommendationPreferenceType.AddFollow,
	RemoveFollow = Constants.RecommendationPreferenceType.RemoveFollow
}

local v4 = {
	AddReaction = "reaction_add",
	RemoveReaction = "reaction_remove",
	Share = "share",
	Report = "report",
	Join = "join"
}

local function getSignalValue(p, p2)
	if p == "AddReaction" or p == "RemoveReaction" then
		return p2.reactionType or ""
	end

	return ""
end

local function createRecommendationTelemetry(data)
	local getMomentsSessionId = data.getMomentsSessionId
	local signalTracker = data.signalTracker
	local feedType = data.feedType

	return {
		logView = function(data2, p)
			emitRecommendationImpression({
				itemId = data2.itemId,
				tracingId = data2.tracingId or "",
				momentsSessionId = getMomentsSessionId(false),
				position = p.itemPosition,
				durationSeconds = p.durationSeconds,
				contentType = data2.contentType,
				feedType = feedType
			})

			if signalTracker then
				signalTracker:recordSignal(data2.itemId, "View", string.format("%.1f", p.durationSeconds))
			end
		end,
		logAction = function(p, data2, data3)
			local actionType = v[p]

			if actionType == nil then
				if signalTracker and v2[p] then
					signalTracker:recordSignal(
						data2.itemId,
						p,
						(p == "AddReaction" or p == "RemoveReaction") and data3.reactionType or ""
					)
				end

				return nil
			else
				local v5 = v4[p]

				if v5 ~= nil then
					Analytics.reportMomentsEngagement(v5)
				end

				local v6 = {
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
				local momentsSessionId

				if FFlagMomentsComments and data3.momentsSessionId ~= nil then
					momentsSessionId = data3.momentsSessionId
				else
					momentsSessionId = getMomentsSessionId(false)
				end

				v6.momentsSessionId = momentsSessionId

				v6.actionType = actionType
				v6.reactionType = data3.reactionType
				v6.destinationPlaceId = data3.destinationPlaceId
				v6.commentText = data3.commentText
				v6.actionWeight = data3.actionWeight
				v6.contentType = data2.contentType
				local commentSectionOpenDurationSeconds

				if FFlagMomentsComments then
					commentSectionOpenDurationSeconds = data3.commentSectionOpenDurationSeconds
				end

				v6.commentSectionOpenDurationSeconds = commentSectionOpenDurationSeconds
				local avatarOutfitTryOnDurationSeconds

				if FFlagMomentsAvatarRecommendationActions then
					avatarOutfitTryOnDurationSeconds = data3.avatarOutfitTryOnDurationSeconds
				end

				v6.avatarOutfitTryOnDurationSeconds = avatarOutfitTryOnDurationSeconds
				local avatarOutfitBuyScreenOpenDurationSeconds

				if FFlagMomentsAvatarRecommendationActions then
					avatarOutfitBuyScreenOpenDurationSeconds = data3.avatarOutfitBuyScreenOpenDurationSeconds
				end

				v6.avatarOutfitBuyScreenOpenDurationSeconds = avatarOutfitBuyScreenOpenDurationSeconds
				local robuxSpent

				if FFlagMomentsAvatarRecommendationActions then
					robuxSpent = data3.robuxSpent
				end

				v6.robuxSpent = robuxSpent
				v6.feedType = feedType
				local v7 = emitRecommendationAction(v6)

				if signalTracker then
					signalTracker:recordSignal(
						data2.itemId,
						p,
						(p == "AddReaction" or p == "RemoveReaction") and data3.reactionType or ""
					)
				end

				return v7
			end
		end,
		logPreference = FFlagMomentsCreatorFollowPreference and function(p, data2)
			emitRecommendationPreference({
				targetType = Constants.RecommendationPreferenceTargetType.User,
				targetId = data2.targetId,
				preferenceType = v3[p],
				tracingId = data2.tracingId or "",
				itemId = data2.itemId
			})

			if signalTracker and data2.itemId ~= nil and data2.itemId ~= "" then
				signalTracker:recordSignal(data2.itemId, p)
			end
		end or nil
	}
end

return createRecommendationTelemetry
