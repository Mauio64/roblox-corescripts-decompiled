local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local CreatorCredit = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorCredit")
local numberLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").NumberLocalization
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/CreatorCreditBalanceChip/CreatorCreditBalanceChipView")
local useOpenBuyRobuxWebView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/useOpenBuyRobuxWebView")
local FFlagBuildExperienceModelPicker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceModelPicker")
local FFlagBuildExperienceAdsAndRobuxTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAdsAndRobuxTelemetry")
local GetBuildCreatorCreditRefreshStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildCreatorCreditRefreshStore")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

local function formatBalance(p2)
	return numberLocalization.localize(
		string.format("%.0f", (math.floor(p2))),
		LocalizationService.RobloxLocaleId
	)
end

local function useCreatorCreditBalanceChipViewModel()
	local creatorCreditStore = CreatorCredit.getCreatorCreditStore(false)
	local v5 = React.useMemo(function()
		return creatorCreditStore.getQuotaSummary()
	end, { creatorCreditStore })
	local v6 = SignalsReact.useSignalState(v5.data)
	local v8 = useOpenBuyRobuxWebView((React.useCallback(function()
		if FFlagBuildExperienceModelPicker then
			GetBuildCreatorCreditRefreshStore(false).refresh()
		else
			creatorCreditStore.refreshQuotaSummary():catch(function() end)
		end
	end, { creatorCreditStore })))
	local v9

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v9 = React.useCallback(function()
			local guid = HttpService:GenerateGUID(false)
			sendBuildExperienceEvent("BUY_ROBUX_CLICK", {}, {
				context = "creator_credit_balance_chip",
				isInExperience = game.GameId == 0 and "false" or "true",
				buyRobuxAttemptId = guid
			})

			v8({ id = guid, context = "creator_credit_balance_chip" })
		end, { v8 })
	end

	local v11

	if v6 ~= nil then
		local robuxBalance = v6.robuxBalance
		v11 = numberLocalization.localize(
			string.format("%.0f", (math.floor(robuxBalance))),
			LocalizationService.RobloxLocaleId
		)
	end

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		if v9 == nil then
			v9 = v8
		end
	else
		v9 = v8
	end

	return { balanceText = v11, onActivated = v9 }
end

return useCreatorCreditBalanceChipViewModel
