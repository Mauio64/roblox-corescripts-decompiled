local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

require(parent.DataHydration.MomentsStoreTypes)
local SharedFlags = require(parent.SharedFlags)
local MomentsGetMomentsUserStore = require(parent.DataHydration.MomentsGetMomentsUserStore)

local GetPostStatusCardStore = require(Moments.Stores.GetPostStatusCardStore)
require(Moments.Stores.GetPostStatusCardStore.createPostStatusCardStore)
local postLifecycleSubscription = require(Moments.Upload.postLifecycleSubscription)
require(script.Parent.sendrPostOutcomeToast)

local Loggers = require(parent.Loggers)
local v = Loggers.Logger:new("Moments.Upload")

local FFlagMomentsHidePostOutcomeToast = SharedFlags.FFlagMomentsHidePostOutcomeToast

local function logDecision(data, p: string, p2: string) -- 7 equivalent calls inferred from this helper
	v:debug(
		"event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}",
		data.outcome.status,
		p,
		p2,
		data.record.moment.momentId,
		data.outcome.correlationId,
		(tostring(data.matchedByCorrelationId))
	)
end

local function hideToastFor(data, p: string): boolean -- 4 equivalent calls inferred from this helper
	if data.hideToast() then
		logDecision(data, "hidden", p) -- inferred equivalent call
		return true
	end

	logDecision(data, "shown", "hide_flag_off") -- inferred equivalent call
	return false
end

local function handleSuccess(data)
	local momentId = data.record.moment.momentId
	local postStatusCardStore = GetPostStatusCardStore(false)

	if postStatusCardStore.hasHadLiveCard(momentId) then
		hideToastFor(data, "live_card_shown") -- inferred equivalent call
	else
		if not postStatusCardStore.isAwaitingLiveCard(momentId) then
			logDecision(data, "shown", "no_live_card_coming") -- inferred equivalent call
			return
		end

		local v2 = hideToastFor(data, "live_card_coming") -- inferred equivalent call

		if FFlagMomentsHidePostOutcomeToast and v2 and data.matchedByCorrelationId then
			postStatusCardStore.markToastHiddenFor(momentId)
		end

		postLifecycleSubscription.wake(data.userId)
	end
end

local function makeEndingCard(data, cardType)
	local record = data.record
	local momentId = record.moment.momentId
	local postStatusCardStore = GetPostStatusCardStore(false)

	if not data.matchedByCorrelationId then
		return nil, "uncertain_match"
	end

	if record.publishedMoment ~= nil then
		return nil, "already_live"
	end

	if record.status == "Moderated" then
		return nil, "already_moderated"
	end

	if postStatusCardStore.isUploading(momentId) then
		return nil, "still_uploading"
	end

	if not postStatusCardStore.isAwaitingLiveCard(momentId) then
		return nil, "no_card_coming"
	end

	local cardFields = postStatusCardStore.getCardFields(momentId)

	if cardFields == nil then
		return nil, "no_card_fields"
	end

	local clone = table.clone(cardFields)
	clone.cardType = cardType
	clone.publishedMoment = nil
	return clone, ""
end

local function handleModerated(data)
	local endingCard, v2 = makeEndingCard(data, "Moderated")

	if endingCard == nil then
		logDecision(data, "shown", v2) -- inferred equivalent call
		return
	end

	local momentId = data.record.moment.momentId

	if not MomentsGetMomentsUserStore(false).setPendingUserMomentStatus(data.userId, momentId, "Moderated") then
		logDecision(data, "shown", "record_final") -- inferred equivalent call
		return
	end

	hideToastFor(data, "moderated_card") -- inferred equivalent call
	GetPostStatusCardStore(false).add(endingCard)

	postLifecycleSubscription.wake(data.userId)
end

local function handleFailed(data)
	local endingCard, v2 = makeEndingCard(data, "UploadFailed")

	if endingCard == nil then
		logDecision(data, "shown", v2) -- inferred equivalent call
		return
	end

	hideToastFor(data, "failed_card") -- inferred equivalent call
	MomentsGetMomentsUserStore(false).removePendingUserMoment(data.userId, data.record.moment.momentId)
	GetPostStatusCardStore(false).add(endingCard)

	postLifecycleSubscription.wake(data.userId)
end

local v2 = { Success = handleSuccess, Moderated = handleModerated, Failed = handleFailed }

local function dispatchPostOutcome(data)
	local v3 = v2[data.outcome.status]

	if v3 == nil then
		logDecision(data, "shown", "unhandled_status") -- inferred equivalent call
	else
		v3(data)
	end
end

return dispatchPostOutcome
