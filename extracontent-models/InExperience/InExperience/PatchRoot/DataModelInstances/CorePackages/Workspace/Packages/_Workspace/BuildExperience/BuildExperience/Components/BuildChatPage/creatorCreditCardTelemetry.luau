local HttpService = game:GetService("HttpService")

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

require(BuildExperience.Components.CreatorCreditSheet.useOpenBuyRobuxWebView)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local v = { FreeTrialExhausted = true, DailyLimitReached = true, InsufficientRobuxBalance = true }

local v2 = {}

local function getContext(p) -- 2 equivalent calls inferred from this helper
	return if p == nil then "chat_card" else p.context
end

local function getGranularity(p) -- 2 equivalent calls inferred from this helper
	return if p == nil then v2 else p.granularity
end

local function getCardParameters(context: string, p: string?, value: string?, p2: number?)
	local cardParameters = {
		context = context,
		isInExperience = game.GameId == 0 and "false" or "true",
		reason = (p == nil or not v[p]) and "generic" or p,
		tier = value or "default"
	}

	if p2 ~= nil then
		cardParameters.requiredRobux = tostring(p2)
	end

	return cardParameters
end

local function withParameter(p, p2: string, p3: string) -- 4 equivalent calls inferred from this helper
	local clone = table.clone(p)
	clone[p2] = p3
	return clone
end

local CreatorCreditCardTelemetry = {}

function CreatorCreditCardTelemetry.useCardBuyRobux(p, p2: string?, p3: string?, p4: number?, callback)
	return React.useCallback(function()
		local context = getContext(p) -- inferred equivalent call
		local granularity = getGranularity(p) -- inferred equivalent call
		local guid = HttpService:GenerateGUID(false)
		sendBuildExperienceEvent(
			"BUY_ROBUX_CLICK",
			granularity,
			withParameter(getCardParameters(context, p2, p3, p4), "buyRobuxAttemptId", guid) -- inferred equivalent call
		)

		callback({ id = guid, context = context, granularity = granularity })
	end, { p, p2, p3, p4, callback })
end

function CreatorCreditCardTelemetry.useCardEvents(data)
	local telemetry = data.telemetry
	local context = getContext(telemetry) -- inferred equivalent call
	local granularity = getGranularity(telemetry) -- inferred equivalent call
	local v3 = data.isCardVisible and (telemetry == nil or telemetry.isSurfaceVisible ~= false)
	local reason = data.reason
	local v4 = React.useMemo(function()
		return getCardParameters(context, reason, data.namedTier, data.requiredRobux)
	end, { context, reason, data.namedTier, data.requiredRobux })
	local v5 = data.isPromptFailure and "prompt_failure" or "quota"

	local ref = React.useRef(nil)
	React.useEffect(function()
		if not v3 then
			ref.current = nil
			return
		end

		if ref.current == reason then
			return
		end

		ref.current = reason
		sendBuildExperienceEvent("CREATOR_CREDIT_CARD_IMPRESSION", granularity, withParameter(v4, "trigger", v5)) -- inferred equivalent call
	end, { v3, reason, v4, granularity, v5 })

	local primaryAction = data.primaryAction
	local onPrimaryAction = data.onPrimaryAction
	local secondaryAction = data.secondaryAction
	local onSecondaryAction = data.onSecondaryAction
	return {
		onPrimaryAction = React.useCallback(function()
			sendBuildExperienceEvent(
				"CREATOR_CREDIT_CARD_CLICK",
				granularity,
				withParameter(v4, "action", primaryAction) -- inferred equivalent call
			)

			onPrimaryAction()
		end, { granularity, v4, primaryAction, onPrimaryAction }),
		onSecondaryAction = React.useCallback(function()
			sendBuildExperienceEvent(
				"CREATOR_CREDIT_CARD_CLICK",
				granularity,
				withParameter(v4, "action", secondaryAction) -- inferred equivalent call
			)

			onSecondaryAction()
		end, { granularity, v4, secondaryAction, onSecondaryAction })
	}
end

return CreatorCreditCardTelemetry
