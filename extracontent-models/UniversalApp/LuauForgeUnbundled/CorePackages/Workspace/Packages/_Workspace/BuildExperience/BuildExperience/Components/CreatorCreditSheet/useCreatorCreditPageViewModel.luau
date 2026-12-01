local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration")
local CreatorCredit = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorCredit")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")

local CreatorCreditConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/CreatorCreditConfig")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/CreatorCreditPageView")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/DailyLimitBottomSheet")
local getHoursUntilReset = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/getHoursUntilReset")
local useOpenBuyRobuxWebView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/useOpenBuyRobuxWebView")
local useRefreshCreatorCreditOnUnhide = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/useRefreshCreatorCreditOnUnhide")
local FFlagBuildExperienceModelPicker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceModelPicker")
local FFlagBuildExperienceAdsAndRobuxTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAdsAndRobuxTelemetry")
local GetBuildCreatorCreditRefreshStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildCreatorCreditRefreshStore")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

local dataStatus = DataHydration.DataStatus

local function getIsInExperience(): string
	if game.GameId == 0 then
		return "false"
	end

	return "true"
end

local function getLimitParameters(value, p2)
	local limitParameters = {
		isInExperience = game.GameId == 0 and "false" or "true",
		limitType = value == nil and "none" or "custom"
	}

	if value ~= nil then
		limitParameters.dailyLimit = tostring(value)
	end

	if type(p2) ~= "table" then
		p2 = nil
	end

	local responseCode = if p2 ~= nil then tonumber(p2.responseCode) else nil
	local response = if not (p2 == nil or type(p2.response) ~= "table") then p2.response else nil

	local statusCode = if response ~= nil then tonumber(response.statusCode) else nil

	if responseCode ~= nil then
		limitParameters.errorCode = tostring(responseCode)
	end

	if statusCode ~= nil then
		limitParameters.httpStatus = tostring(statusCode)
	end

	return limitParameters
end

local function useCreatorCreditPageViewModel()
	local creatorCreditStore = CreatorCredit.getCreatorCreditStore(false)

	local v5 = React.useMemo(function()
		return creatorCreditStore.getQuotaSummary()
	end, { creatorCreditStore })
	local v6 = React.useMemo(function()
		return creatorCreditStore.getDailyLimit()
	end, { creatorCreditStore })
	local v7 = SignalsReact.useSignalState(v5.data)
	local v8 = SignalsReact.useSignalState(v6.data)
	local v9 = SignalsReact.useSignalState(v6.status)
	local v10 = if v8 then v8 elseif v7 then v7.limitSettings else nil
	local v11 = not v7 and 0 or v7.robuxBalance
	local v12 = not v7 and 0 or v7.robuxSpentToday
	local v13 = if v10 then v10.additionalUsageEnabled else false
	local dailyLimit = if v10 and v10.dailyLimitSet then v10.dailyLimit else nil
	local v14 = v10 ~= nil
	local v15 = v9 == dataStatus.Ready and v8 ~= nil

	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)
	local state3, setState3 = React.useState(false)
	local ref = React.useRef(0)

	local v16 = React.useCallback(function()
		ref.current += 1
		setState2(true)
		setState3(false)
		return ref.current
	end, {})
	local v17 = React.useCallback(function(p2, p3)
		if ref.current ~= p2 then
			return
		end

		setState2(false)
		setState3(p3)
	end, {})

	local v18 = React.useCallback(function(p2)
		if not v15 or state2 or v10 == nil then
			return
		end

		if FFlagBuildExperienceAdsAndRobuxTelemetry then
			sendBuildExperienceEvent("CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE", {}, {
				isInExperience = game.GameId == 0 and "false" or "true",
				enabled = p2 and "true" or "false"
			})
		end

		local v19 = v16()

		creatorCreditStore.setDailyLimit({
			additionalUsageEnabled = p2,
			dailyLimitSet = v10.dailyLimitSet,
			dailyLimit = v10.dailyLimit
		}):andThen(function()
			v17(v19, false)
		end):catch(function()
			v17(v19, true)
		end)
	end, { v16, creatorCreditStore, v17, state2, v10, v15 })
	local v19 = React.useCallback(function()
		if v15 and not state2 then
			setState3(false)
			setState(true)
		end
	end, { state2, v15 })
	local v20 = React.useCallback(function(value)
		if not v15 or state2 or v10 == nil then
			return
		end

		local v21 = v16()

		creatorCreditStore.setDailyLimit({
			additionalUsageEnabled = v10.additionalUsageEnabled,
			dailyLimitSet = value ~= nil,
			dailyLimit = value or 0
		}):andThen(function()
			if FFlagBuildExperienceAdsAndRobuxTelemetry then
				local v25 = value
				local v26 = {
					isInExperience = game.GameId == 0 and "false" or "true",
					limitType = v25 == nil and "none" or "custom"
				}

				if v25 ~= nil then
					v26.dailyLimit = tostring(v25)
				end

				sendBuildExperienceEvent("CREATOR_CREDIT_LIMIT_SAVE_SUCCESS", {}, v26)
			end

			if ref.current == v21 then
				v17(v21, false)
				setState(false)
			end
		end):catch(function(p2)
			if FFlagBuildExperienceAdsAndRobuxTelemetry then
				sendBuildExperienceEvent("CREATOR_CREDIT_LIMIT_SAVE_FAILURE", {}, getLimitParameters(value, p2))
			end

			v17(v21, true)
		end)
	end, { v16, creatorCreditStore, v17, state2, v10, v15 })
	local v21 = React.useCallback(function()
		setState(false)
	end, {})
	local v22 = React.useCallback(function()
		if FFlagBuildExperienceModelPicker then
			GetBuildCreatorCreditRefreshStore(false).refresh()
		else
			creatorCreditStore.refreshQuotaSummary():catch(function() end)
		end
	end, { creatorCreditStore })
	local v23 = useOpenBuyRobuxWebView(v22)
	local v24

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v24 = React.useCallback(function()
			sendBuildExperienceEvent("BUY_ROBUX_CLICK", {}, {
				context = "creator_credit_page",
				isInExperience = game.GameId == 0 and "false" or "true"
			})

			v23()
		end, { v23 })
	end

	if FFlagBuildExperienceModelPicker then
		React.useEffect(function()
			return GetBuildCreatorCreditRefreshStore(false).acquire()
		end, {})
	else
		useRefreshCreatorCreditOnUnhide(v22)
	end

	local v26 = {
		dailyPctUsed = not v7 and 0 or v7.freeTrialPctUsed,
		resetHours = 0,
		resetPeriod = 0,
		additionalEnabled = 0,
		dailyLimit = 0,
		hasLimitConfigured = 0,
		additionalUsed = 0,
		robuxAvailable = 0,
		settingsDisabled = 0,
		settingsError = 0,
		showBuyRobux = 0,
		onToggleAdditional = 0,
		onOpenLimitSheet = 0,
		onOpenBuyRobux = 0
	}
	local v27 = if v7 then getHoursUntilReset(v7.nextResetEligibleTime) else nil
	v26.resetHours = v27
	local v28 = if v7 then v7.freeTrialResetPeriod else nil
	v26.resetPeriod = v28
	v26.additionalEnabled = v13
	v26.dailyLimit = dailyLimit
	v26.hasLimitConfigured = v14
	v26.additionalUsed = v12
	v26.robuxAvailable = v11
	v26.settingsDisabled = not v15 or state2
	v26.settingsError = state3 or v9 == dataStatus.Failed
	v26.showBuyRobux = v7 ~= nil
		and v7.freeTrialRemaining <= 0
		and v7.robuxBalance < CreatorCreditConfig.FIntMinimumUsableRobuxBalance
	v26.onToggleAdditional = v18
	v26.onOpenLimitSheet = v19

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		if v24 == nil then
			v24 = v23
		end
	else
		v24 = v23
	end

	v26.onOpenBuyRobux = v24
	return {
		pageProps = v26,
		limitSheetProps = {
			isOpen = state,
			initialValue = dailyLimit,
			initialIsNoLimit = v14 and dailyLimit == nil,
			additionalUsed = v12,
			isSaving = state2,
			saveError = state3,
			onConfirm = v20,
			onCancel = v21
		}
	}
end

return useCreatorCreditPageViewModel
