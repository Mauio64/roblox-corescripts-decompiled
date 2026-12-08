require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsStoreTypes")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
local MomentsGetMomentsUserStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsGetMomentsUserStore")

local GetPostStatusCardStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetPostStatusCardStore")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetPostStatusCardStore/createPostStatusCardStore")
local postLifecycleSubscription = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Upload/postLifecycleSubscription")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostOutcome/sendrPostOutcomeToast")

local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Loggers").Logger:new("Moments.Upload")

local fFlagMomentsHidePostOutcomeToast = SharedFlags.FFlagMomentsHidePostOutcomeToast

local function logDecision(data, p2, p3)
	v5:debug(
		"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
		data.outcome.status,
		p2,
		p3,
		data.record.moment.momentId,
		data.outcome.correlationId,
		(tostring(data.matchedByCorrelationId))
	)
end

local function hideToastFor(data, p2): boolean
	if data.hideToast() then
		v5:debug(
			"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
			data.outcome.status,
			"hidden",
			p2,
			data.record.moment.momentId,
			data.outcome.correlationId,
			(tostring(data.matchedByCorrelationId))
		)

		return true
	end

	v5:debug(
		"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
		data.outcome.status,
		"shown",
		"hide_flag_off",
		data.record.moment.momentId,
		data.outcome.correlationId,
		(tostring(data.matchedByCorrelationId))
	)

	return false
end

local function handleSuccess(data)
	local momentId = data.record.moment.momentId
	local v6 = GetPostStatusCardStore(false)

	if v6.hasHadLiveCard(momentId) then
		if data.hideToast() then
			v5:debug(
				"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
				data.outcome.status,
				"hidden",
				"live_card_shown",
				data.record.moment.momentId,
				data.outcome.correlationId,
				(tostring(data.matchedByCorrelationId))
			)
		else
			v5:debug(
				"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
				data.outcome.status,
				"shown",
				"hide_flag_off",
				data.record.moment.momentId,
				data.outcome.correlationId,
				(tostring(data.matchedByCorrelationId))
			)
		end
	else
		if not v6.isAwaitingLiveCard(momentId) then
			v5:debug(
				"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
				data.outcome.status,
				"shown",
				"no_live_card_coming",
				data.record.moment.momentId,
				data.outcome.correlationId,
				(tostring(data.matchedByCorrelationId))
			)

			return
		end

		local v7

		if data.hideToast() then
			v5:debug(
				"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
				data.outcome.status,
				"hidden",
				"live_card_coming",
				data.record.moment.momentId,
				data.outcome.correlationId,
				(tostring(data.matchedByCorrelationId))
			)
			v7 = true
		else
			v5:debug(
				"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
				data.outcome.status,
				"shown",
				"hide_flag_off",
				data.record.moment.momentId,
				data.outcome.correlationId,
				(tostring(data.matchedByCorrelationId))
			)
			v7 = false
		end

		if fFlagMomentsHidePostOutcomeToast and v7 and data.matchedByCorrelationId then
			v6.markToastHiddenFor(momentId)
		end

		postLifecycleSubscription.wake(data.userId)
	end
end

local function makeEndingCard(data, cardType)
	local record = data.record
	local momentId = record.moment.momentId
	local v6 = GetPostStatusCardStore(false)

	if not data.matchedByCorrelationId then
		return nil, "uncertain_match"
	end

	if record.publishedMoment ~= nil then
		return nil, "already_live"
	end

	if record.status == "Moderated" then
		return nil, "already_moderated"
	end

	if v6.isUploading(momentId) then
		return nil, "still_uploading"
	end

	if not v6.isAwaitingLiveCard(momentId) then
		return nil, "no_card_coming"
	end

	local cardFields = v6.getCardFields(momentId)

	if cardFields == nil then
		return nil, "no_card_fields"
	end

	local clone = table.clone(cardFields)
	clone.cardType = cardType
	clone.publishedMoment = nil
	return clone, ""
end

local function handleModerated(data)
	local endingCard, v6 = makeEndingCard(data, "Moderated")

	if endingCard == nil then
		v5:debug(
			"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
			data.outcome.status,
			"shown",
			v6,
			data.record.moment.momentId,
			data.outcome.correlationId,
			(tostring(data.matchedByCorrelationId))
		)

		return
	end

	local momentId = data.record.moment.momentId

	if not MomentsGetMomentsUserStore(false).setPendingUserMomentStatus(data.userId, momentId, "Moderated") then
		v5:debug(
			"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
			data.outcome.status,
			"shown",
			"record_final",
			data.record.moment.momentId,
			data.outcome.correlationId,
			(tostring(data.matchedByCorrelationId))
		)

		return
	end

	if data.hideToast() then
		v5:debug(
			"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
			data.outcome.status,
			"hidden",
			"moderated_card",
			data.record.moment.momentId,
			data.outcome.correlationId,
			(tostring(data.matchedByCorrelationId))
		)
	else
		v5:debug(
			"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
			data.outcome.status,
			"shown",
			"hide_flag_off",
			data.record.moment.momentId,
			data.outcome.correlationId,
			(tostring(data.matchedByCorrelationId))
		)
	end

	GetPostStatusCardStore(false).add(endingCard)

	postLifecycleSubscription.wake(data.userId)
end

local function handleFailed(data)
	local endingCard, v6 = makeEndingCard(data, "UploadFailed")

	if endingCard == nil then
		v5:debug(
			"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
			data.outcome.status,
			"shown",
			v6,
			data.record.moment.momentId,
			data.outcome.correlationId,
			(tostring(data.matchedByCorrelationId))
		)

		return
	end

	if data.hideToast() then
		v5:debug(
			"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
			data.outcome.status,
			"hidden",
			"failed_card",
			data.record.moment.momentId,
			data.outcome.correlationId,
			(tostring(data.matchedByCorrelationId))
		)
	else
		v5:debug(
			"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
			data.outcome.status,
			"shown",
			"hide_flag_off",
			data.record.moment.momentId,
			data.outcome.correlationId,
			(tostring(data.matchedByCorrelationId))
		)
	end

	MomentsGetMomentsUserStore(false).removePendingUserMoment(data.userId, data.record.moment.momentId)
	GetPostStatusCardStore(false).add(endingCard)

	postLifecycleSubscription.wake(data.userId)
end

local v6 = {
	Success = handleSuccess,
	Moderated = handleModerated,
	Failed = handleFailed
}

local function dispatchPostOutcome(data)
	local v7 = v6[data.outcome.status]

	if v7 == nil then
		v5:debug(
			"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
			data.outcome.status,
			"shown",
			"unhandled_status",
			data.record.moment.momentId,
			data.outcome.correlationId,
			(tostring(data.matchedByCorrelationId))
		)
	else
		v7(data)
	end
end

return dispatchPostOutcome
