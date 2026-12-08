local CreatorCredit = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorCredit")

local function getRobuxBalanceBucket(p2): string
	if p2 <= 0 then
		return "0"
	end

	if p2 < 100 then
		return "1-99"
	end

	if p2 < 500 then
		return "100-499"
	end

	return "500+"
end

local function toFlag(p2): string
	if p2 then
		return "true"
	end

	return "false"
end

local function getCreatorCreditUsageImpressionParameters(context)
	local creatorCreditUsageImpressionParameters = {}

	if context ~= nil then
		creatorCreditUsageImpressionParameters.context = context
	end

	local data = CreatorCredit.getCreatorCreditStore(false).getQuotaSummarySignals().data(false)

	if data == nil then
		return creatorCreditUsageImpressionParameters
	end

	local limitSettings = data.limitSettings

	if limitSettings ~= nil then
		creatorCreditUsageImpressionParameters.additionalUsageEnabled = limitSettings.additionalUsageEnabled == true
			and "true"
			or "false"
		creatorCreditUsageImpressionParameters.dailyLimitSet = limitSettings.dailyLimitSet == true
			and "true"
			or "false"
	end

	if type(data.freeTrialRemaining) == "number" then
		creatorCreditUsageImpressionParameters.freeTrialRemainingZero = data.freeTrialRemaining <= 0
			and "true"
			or "false"
	end

	if type(data.robuxBalance) == "number" then
		local robuxBalance = data.robuxBalance
		creatorCreditUsageImpressionParameters.robuxBalanceBucket = robuxBalance <= 0 and "0"
			or robuxBalance < 100 and "1-99"
			or robuxBalance < 500 and "100-499"
			or "500+"
	end

	return creatorCreditUsageImpressionParameters
end

return getCreatorCreditUsageImpressionParameters
