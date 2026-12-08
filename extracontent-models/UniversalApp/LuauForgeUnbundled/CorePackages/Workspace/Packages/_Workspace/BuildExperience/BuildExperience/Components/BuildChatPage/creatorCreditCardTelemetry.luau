local HttpService = game:GetService("HttpService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/useOpenBuyRobuxWebView")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

local v5 = {
	FreeTrialExhausted = true,
	DailyLimitReached = true,
	InsufficientRobuxBalance = true
}

local v6 = {}

local function getContext(p2)
	if p2 == nil then
		return "chat_card"
	end

	return p2.context
end

local function getGranularity(p2)
	if p2 == nil then
		return v6
	end

	return p2.granularity
end

local function getCardParameters(p2, p3, value, p4)
	local cardParameters = {
		context = p2,
		isInExperience = game.GameId == 0 and "false" or "true",
		reason = (p3 == nil or not v5[p3]) and "generic" or p3,
		tier = value or "default"
	}

	if p4 ~= nil then
		cardParameters.requiredRobux = tostring(p4)
	end

	return cardParameters
end

local function withParameter(p2, p3, p4)
	local clone = table.clone(p2)
	clone[p3] = p4
	return clone
end

return {
	useCardBuyRobux = function(p2, p3, p4, p5, callback)
		return React.useCallback(function()
			local v8 = p2 == nil and "chat_card" or p2.context

			local v9 = p2
			local v10 = if v9 == nil then v6 else v9.granularity

			local guid = HttpService:GenerateGUID(false)

			local cardParameters = getCardParameters(v8, p3, p4, p5)
			local clone = table.clone(cardParameters)
			clone.buyRobuxAttemptId = guid

			sendBuildExperienceEvent("BUY_ROBUX_CLICK", v10, clone)

			callback({ id = guid, context = v8, granularity = v10 })
		end, { p2, p3, p4, p5, callback })
	end,
	useCardEvents = function(data)
		local telemetry = data.telemetry
		local v7 = telemetry == nil and "chat_card" or telemetry.context

		local v8 = if telemetry == nil then v6 else telemetry.granularity

		local v9 = data.isCardVisible and (telemetry == nil or telemetry.isSurfaceVisible ~= false)
		local reason = data.reason
		local v10 = React.useMemo(function()
			return getCardParameters(v7, reason, data.namedTier, data.requiredRobux)
		end, { v7, reason, data.namedTier, data.requiredRobux })
		local v11 = data.isPromptFailure and "prompt_failure" or "quota"

		local ref = React.useRef(nil)
		React.useEffect(function()
			if not v9 then
				ref.current = nil
				return
			end

			if ref.current == reason then
				return
			end

			ref.current = reason
			local clone = table.clone(v10)
			clone.trigger = v11

			sendBuildExperienceEvent("CREATOR_CREDIT_CARD_IMPRESSION", v8, clone)
		end, { v9, reason, v10, v8, v11 })

		local primaryAction = data.primaryAction
		local onPrimaryAction = data.onPrimaryAction
		local secondaryAction = data.secondaryAction
		local onSecondaryAction = data.onSecondaryAction
		return {
			onPrimaryAction = React.useCallback(function()
				local clone = table.clone(v10)
				clone.action = primaryAction

				sendBuildExperienceEvent("CREATOR_CREDIT_CARD_CLICK", v8, clone)

				onPrimaryAction()
			end, { v8, v10, primaryAction, onPrimaryAction }),
			onSecondaryAction = React.useCallback(function()
				local clone = table.clone(v10)
				clone.action = secondaryAction

				sendBuildExperienceEvent("CREATOR_CREDIT_CARD_CLICK", v8, clone)

				onSecondaryAction()
			end, { v8, v10, secondaryAction, onSecondaryAction })
		}
	end
}
