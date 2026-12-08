local parent = script:FindFirstAncestor("BuildExperience").Parent

local CreatorCredit = require(parent.DataHydration.CreatorCredit)

local function getRobuxBalanceBucket(robuxBalance: number): string -- 1 equivalent call inferred from this helper
	if robuxBalance <= 0 then
		return "0"
	end

	if robuxBalance < 100 then
		return "1-99"
	end

	return if robuxBalance < 500 then "100-499" else "500+"
end

local function toFlag(flag: boolean): string -- 3 equivalent calls inferred from this helper
	return if flag then "true" else "false"
end

local function getCreatorCreditUsageImpressionParameters(context: string?)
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
		creatorCreditUsageImpressionParameters.additionalUsageEnabled = toFlag(limitSettings.additionalUsageEnabled == true) -- inferred equivalent call
		creatorCreditUsageImpressionParameters.dailyLimitSet = toFlag(limitSettings.dailyLimitSet == true) -- inferred equivalent call
	end

	if type(data.freeTrialRemaining) == "number" then
		creatorCreditUsageImpressionParameters.freeTrialRemainingZero = toFlag(data.freeTrialRemaining <= 0) -- inferred equivalent call
	end

	if type(data.robuxBalance) == "number" then
		creatorCreditUsageImpressionParameters.robuxBalanceBucket = getRobuxBalanceBucket(data.robuxBalance) -- inferred equivalent call
	end

	return creatorCreditUsageImpressionParameters
end

return getCreatorCreditUsageImpressionParameters
