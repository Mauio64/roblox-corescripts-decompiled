local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local DataHydration = require(parent.DataHydration)
local CreatorCredit = require(parent.DataHydration.CreatorCredit)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local CreatorCreditConfig = require(BuildExperience.CreatorCreditConfig)
require(script.Parent.CreatorCreditPageView)
require(script.Parent.DailyLimitBottomSheet)
local getHoursUntilReset = require(script.Parent.getHoursUntilReset)
local useOpenBuyRobuxWebView = require(script.Parent.useOpenBuyRobuxWebView)
local useRefreshCreatorCreditOnUnhide = require(script.Parent.useRefreshCreatorCreditOnUnhide)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local GetBuildCreatorCreditRefreshStore = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local DataStatus = DataHydration.DataStatus

local function getIsInExperience(): string -- 4 equivalent calls inferred from this helper
	return if game.GameId == 0 then "false" else "true"
end

local function getLimitParameters(value: number?, p)
	local limitParameters = {
		isInExperience = getIsInExperience(), -- inferred equivalent call
		limitType = value == nil and "none" or "custom"
	}

	if value ~= nil then
		limitParameters.dailyLimit = tostring(value)
	end

	if type(p) ~= "table" then
		p = nil
	end

	local responseCode

	if p ~= nil then
		responseCode = tonumber(p.responseCode)
	end

	local response

	if not (p == nil or type(p.response) ~= "table") then
		response = p.response
	end

	local statusCode

	if response ~= nil then
		statusCode = tonumber(response.statusCode)
	end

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

	local v = React.useMemo(function()
		return creatorCreditStore.getQuotaSummary()
	end, { creatorCreditStore })
	local v2 = React.useMemo(function()
		return creatorCreditStore.getDailyLimit()
	end, { creatorCreditStore })
	local v3 = SignalsReact.useSignalState(v.data)
	local v4 = SignalsReact.useSignalState(v2.data)
	local v5 = SignalsReact.useSignalState(v2.status)
	local v6

	if v4 then
		v6 = v4
	else
		v6 = if v3 then v3.limitSettings else nil
	end

	local robuxAvailable = not v3 and 0 or v3.robuxBalance
	local additionalUsed = not v3 and 0 or v3.robuxSpentToday
	local additionalEnabled

	if v6 then
		additionalEnabled = v6.additionalUsageEnabled
	else
		additionalEnabled = false
	end

	local dailyLimit

	if v6 and v6.dailyLimitSet then
		dailyLimit = v6.dailyLimit
	end

	local hasLimitConfigured = v6 ~= nil
	local v7

	if v5 == DataStatus.Ready then
		v7 = v4 ~= nil
	else
		v7 = false
	end

	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)
	local state3, setState3 = React.useState(false)
	local ref = React.useRef(0)

	local v8 = React.useCallback(function()
		ref.current += 1
		setState2(true)
		setState3(false)
		return ref.current
	end, {})
	local v9 = React.useCallback(function(p: number, flag: boolean)
		if ref.current ~= p then
			return
		end

		setState2(false)
		setState3(flag)
	end, {})

	local onToggleAdditional = React.useCallback(function(additionalUsageEnabled: boolean)
		if not v7 or state2 or v6 == nil then
			return
		end

		if FFlagBuildExperienceAdsAndRobuxTelemetry then
			sendBuildExperienceEvent("CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE", {}, {
				isInExperience = getIsInExperience(), -- inferred equivalent call
				enabled = additionalUsageEnabled and "true" or "false"
			})
		end

		local v10 = v8()

		creatorCreditStore.setDailyLimit({
			additionalUsageEnabled = additionalUsageEnabled,
			dailyLimitSet = v6.dailyLimitSet,
			dailyLimit = v6.dailyLimit
		}):andThen(function()
			v9(v10, false)
		end):catch(function()
			v9(v10, true)
		end)
	end, { v8, creatorCreditStore, v9, state2, v6, v7 })
	local onOpenLimitSheet = React.useCallback(function()
		if v7 and not state2 then
			setState3(false)
			setState(true)
		end
	end, { state2, v7 })
	local onConfirm = React.useCallback(function(value: number?)
		if not v7 or state2 or v6 == nil then
			return
		end

		local v10 = v8()

		creatorCreditStore.setDailyLimit({
			additionalUsageEnabled = v6.additionalUsageEnabled,
			dailyLimitSet = value ~= nil,
			dailyLimit = value or 0
		}):andThen(function()
			if FFlagBuildExperienceAdsAndRobuxTelemetry then
				local v11 = value
				local v12 = {
					isInExperience = getIsInExperience(), -- inferred equivalent call
					limitType = v11 == nil and "none" or "custom"
				}

				if v11 ~= nil then
					v12.dailyLimit = tostring(v11)
				end

				sendBuildExperienceEvent("CREATOR_CREDIT_LIMIT_SAVE_SUCCESS", {}, v12)
			end

			if ref.current == v10 then
				v9(v10, false)
				setState(false)
			end
		end):catch(function(p)
			if FFlagBuildExperienceAdsAndRobuxTelemetry then
				sendBuildExperienceEvent("CREATOR_CREDIT_LIMIT_SAVE_FAILURE", {}, getLimitParameters(value, p))
			end

			v9(v10, true)
		end)
	end, { v8, creatorCreditStore, v9, state2, v6, v7 })
	local onCancel = React.useCallback(function()
		setState(false)
	end, {})
	local v10 = React.useCallback(function()
		if FFlagBuildExperienceModelPicker then
			GetBuildCreatorCreditRefreshStore(false).refresh()
		else
			creatorCreditStore.refreshQuotaSummary():catch(function() end)
		end
	end, { creatorCreditStore })
	local v11 = useOpenBuyRobuxWebView(v10)
	local onOpenBuyRobux

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		onOpenBuyRobux = React.useCallback(function()
			sendBuildExperienceEvent("BUY_ROBUX_CLICK", {}, {
				context = "creator_credit_page",
				isInExperience = getIsInExperience() -- inferred equivalent call
			})

			v11()
		end, { v11 })
	end

	if FFlagBuildExperienceModelPicker then
		React.useEffect(function()
			return GetBuildCreatorCreditRefreshStore(false).acquire()
		end, {})
	else
		useRefreshCreatorCreditOnUnhide(v10)
	end

	local pageProps = {
		dailyPctUsed = not v3 and 0 or v3.freeTrialPctUsed,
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
	local resetHours

	if v3 then
		resetHours = getHoursUntilReset(v3.nextResetEligibleTime)
	end

	pageProps.resetHours = resetHours
	local resetPeriod

	if v3 then
		resetPeriod = v3.freeTrialResetPeriod
	end

	pageProps.resetPeriod = resetPeriod
	pageProps.additionalEnabled = additionalEnabled
	pageProps.dailyLimit = dailyLimit
	pageProps.hasLimitConfigured = hasLimitConfigured
	pageProps.additionalUsed = additionalUsed
	pageProps.robuxAvailable = robuxAvailable
	pageProps.settingsDisabled = not v7 or state2
	pageProps.settingsError = state3 or v5 == DataStatus.Failed
	pageProps.showBuyRobux = v3 ~= nil
		and v3.freeTrialRemaining <= 0
		and v3.robuxBalance < CreatorCreditConfig.FIntMinimumUsableRobuxBalance
	pageProps.onToggleAdditional = onToggleAdditional
	pageProps.onOpenLimitSheet = onOpenLimitSheet

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		if onOpenBuyRobux == nil then
			onOpenBuyRobux = v11
		end
	else
		onOpenBuyRobux = v11
	end

	pageProps.onOpenBuyRobux = onOpenBuyRobux
	return {
		pageProps = pageProps,
		limitSheetProps = {
			isOpen = state,
			initialValue = dailyLimit,
			initialIsNoLimit = hasLimitConfigured and dailyLimit == nil,
			additionalUsed = additionalUsed,
			isSaving = state2,
			saveError = state3,
			onConfirm = onConfirm,
			onCancel = onCancel
		}
	}
end

return useCreatorCreditPageViewModel
