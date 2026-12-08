local HttpService = game:GetService("HttpService")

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

local function addSaveFailureParameters(p2, p3)
	if type(p3) ~= "table" then
		p3 = nil
	end

	local responseCode = if p3 ~= nil then tonumber(p3.responseCode) else nil
	local response = if not (p3 == nil or type(p3.response) ~= "table") then p3.response else nil

	local statusCode = if response ~= nil then tonumber(response.statusCode) else nil

	if responseCode ~= nil then
		p2.errorCode = tostring(responseCode)
	end

	if statusCode ~= nil then
		p2.httpStatus = tostring(statusCode)
	end
end

local function getLimitParameters(value, p2, p3)
	local limitParameters = {
		isInExperience = game.GameId == 0 and "false" or "true",
		limitType = value == nil and "none" or "custom",
		previousLimitType = p2.dailyLimitSet and "custom" or "none"
	}

	if value ~= nil then
		limitParameters.dailyLimit = tostring(value)
	end

	if p2.dailyLimitSet then
		limitParameters.previousDailyLimit = tostring(p2.dailyLimit)
	end

	addSaveFailureParameters(limitParameters, p3)
	return limitParameters
end

local function getToggleParameters(p2, p3)
	local toggleParameters = {
		isInExperience = game.GameId == 0 and "false" or "true",
		enabled = p2 and "true" or "false"
	}

	addSaveFailureParameters(toggleParameters, p3)
	return toggleParameters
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
			if FFlagBuildExperienceAdsAndRobuxTelemetry then
				sendBuildExperienceEvent("CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE_SUCCESS", {}, {
					isInExperience = game.GameId == 0 and "false" or "true",
					enabled = p2 and "true" or "false"
				})
			end

			v17(v19, false)
		end):catch(function(p3)
			if FFlagBuildExperienceAdsAndRobuxTelemetry then
				local v22 = {
					isInExperience = game.GameId == 0 and "false" or "true",
					enabled = p2 and "true" or "false"
				}

				addSaveFailureParameters(v22, p3)

				sendBuildExperienceEvent("CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE_FAILURE", {}, v22)
			end

			v17(v19, true)
		end)
	end, { v16, creatorCreditStore, v17, state2, v10, v15 })

	local function fn()
		if v15 and not state2 then
			if FFlagBuildExperienceAdsAndRobuxTelemetry then
				sendBuildExperienceEvent("CREATOR_CREDIT_LIMIT_SHEET_OPEN", {}, {
					isInExperience = game.GameId == 0 and "false" or "true",
					mode = dailyLimit == nil and "set" or "manage"
				})
			end

			setState3(false)
			setState(true)
		end
	end

	local v21 = React.useCallback(fn, { state2, v15, if FFlagBuildExperienceAdsAndRobuxTelemetry then dailyLimit else nil })

	local v22 = React.useCallback(function(value)
		if not v15 or state2 or v10 == nil then
			return
		end

		local v23 = v10
		local v24 = v16()

		creatorCreditStore.setDailyLimit({
			additionalUsageEnabled = v10.additionalUsageEnabled,
			dailyLimitSet = value ~= nil,
			dailyLimit = value or 0
		}):andThen(function()
			if FFlagBuildExperienceAdsAndRobuxTelemetry then
				sendBuildExperienceEvent("CREATOR_CREDIT_LIMIT_SAVE_SUCCESS", {}, getLimitParameters(value, v23))
			end

			if ref.current == v24 then
				v17(v24, false)
				setState(false)
			end
		end):catch(function(p2)
			if FFlagBuildExperienceAdsAndRobuxTelemetry then
				sendBuildExperienceEvent("CREATOR_CREDIT_LIMIT_SAVE_FAILURE", {}, getLimitParameters(value, v23, p2))
			end

			v17(v24, true)
		end)
	end, { v16, creatorCreditStore, v17, state2, v10, v15 })
	local function fn2()
		if FFlagBuildExperienceAdsAndRobuxTelemetry and not state2 then
			sendBuildExperienceEvent("CREATOR_CREDIT_LIMIT_SHEET_CANCEL", {}, {
				isInExperience = game.GameId == 0 and "false" or "true"
			})
		end

		setState(false)
	end

	local v25 = React.useCallback(fn2, { if FFlagBuildExperienceAdsAndRobuxTelemetry then state2 else nil })
	local v26 = React.useCallback(function()
		if FFlagBuildExperienceModelPicker then
			GetBuildCreatorCreditRefreshStore(false).refresh()
		else
			creatorCreditStore.refreshQuotaSummary():catch(function() end)
		end
	end, { creatorCreditStore })
	local v27 = useOpenBuyRobuxWebView(v26)
	local v28

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v28 = React.useCallback(function()
			local guid = HttpService:GenerateGUID(false)
			sendBuildExperienceEvent("BUY_ROBUX_CLICK", {}, {
				context = "creator_credit_page",
				isInExperience = game.GameId == 0 and "false" or "true",
				buyRobuxAttemptId = guid
			})

			v27({ id = guid, context = "creator_credit_page" })
		end, { v27 })
	end

	if FFlagBuildExperienceModelPicker then
		React.useEffect(function()
			return GetBuildCreatorCreditRefreshStore(false).acquire()
		end, {})
	else
		useRefreshCreatorCreditOnUnhide(v26)
	end

	local v30 = {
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
	local v31 = if v7 then getHoursUntilReset(v7.nextResetEligibleTime) else nil
	v30.resetHours = v31
	local v32 = if v7 then v7.freeTrialResetPeriod else nil
	v30.resetPeriod = v32
	v30.additionalEnabled = v13
	v30.dailyLimit = dailyLimit
	v30.hasLimitConfigured = v14
	v30.additionalUsed = v12
	v30.robuxAvailable = v11
	v30.settingsDisabled = not v15 or state2
	v30.settingsError = state3 or v9 == dataStatus.Failed
	v30.showBuyRobux = v7 ~= nil
		and v7.freeTrialRemaining <= 0
		and v7.robuxBalance < CreatorCreditConfig.FIntMinimumUsableRobuxBalance
	v30.onToggleAdditional = v18
	v30.onOpenLimitSheet = v21

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		if v28 == nil then
			v28 = v27
		end
	else
		v28 = v27
	end

	v30.onOpenBuyRobux = v28
	return {
		pageProps = v30,
		limitSheetProps = {
			isOpen = state,
			initialValue = dailyLimit,
			initialIsNoLimit = v14 and dailyLimit == nil,
			additionalUsed = v12,
			isSaving = state2,
			saveError = state3,
			onConfirm = v22,
			onCancel = v25
		}
	}
end

return useCreatorCreditPageViewModel
