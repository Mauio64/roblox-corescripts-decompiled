local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local CreatorCredit = require(parent.DataHydration.CreatorCredit)
local Localization = require(parent.Localization)
local NumberLocalization = Localization.NumberLocalization
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

require(script.Parent.CreatorCreditBalanceChipView)
local useOpenBuyRobuxWebView = require(script.Parent.Parent.useOpenBuyRobuxWebView)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local GetBuildCreatorCreditRefreshStore = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function formatBalance(robuxBalance: number) -- 1 equivalent call inferred from this helper
	return NumberLocalization.localize(
		string.format("%.0f", (math.floor(robuxBalance))),
		LocalizationService.RobloxLocaleId
	)
end

local function useCreatorCreditBalanceChipViewModel()
	local creatorCreditStore = CreatorCredit.getCreatorCreditStore(false)
	local v = React.useMemo(function()
		return creatorCreditStore.getQuotaSummary()
	end, { creatorCreditStore })
	local v2 = SignalsReact.useSignalState(v.data)
	local v3 = useOpenBuyRobuxWebView((React.useCallback(function()
		if FFlagBuildExperienceModelPicker then
			GetBuildCreatorCreditRefreshStore(false).refresh()
		else
			creatorCreditStore.refreshQuotaSummary():catch(function() end)
		end
	end, { creatorCreditStore })))
	local onActivated

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		onActivated = React.useCallback(function()
			local guid = HttpService:GenerateGUID(false)
			sendBuildExperienceEvent("BUY_ROBUX_CLICK", {}, {
				context = "creator_credit_balance_chip",
				isInExperience = game.GameId == 0 and "false" or "true",
				buyRobuxAttemptId = guid
			})

			v3({ id = guid, context = "creator_credit_balance_chip" })
		end, { v3 })
	end

	local balanceText

	if v2 ~= nil then
		balanceText = formatBalance(v2.robuxBalance) -- inferred equivalent call
	end

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		if onActivated == nil then
			onActivated = v3
		end
	else
		onActivated = v3
	end

	return { balanceText = balanceText, onActivated = onActivated }
end

return useCreatorCreditBalanceChipViewModel
