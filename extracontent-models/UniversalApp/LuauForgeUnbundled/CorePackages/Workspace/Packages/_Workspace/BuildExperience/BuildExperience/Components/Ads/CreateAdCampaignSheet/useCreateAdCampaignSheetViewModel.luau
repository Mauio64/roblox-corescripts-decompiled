local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local CreatorCredit = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorCredit")
local CreatorAgentChat = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/FocusNavigationUtils")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/InputHandlers")
local numberLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").NumberLocalization
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/ReactFocusNavigation")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Responsive")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization
local useOpenWebView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/WebViewUtils").useOpenWebView

local FFlagEnablePaidAds = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagEnablePaidAds")
local FFlagBuildAdsManagerUniverseUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildAdsManagerUniverseUrl")
local fFlagBuildAdsFundedNotCreatedError = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagBuildAdsFundedNotCreatedError
local FFlagBuildExperienceAdsAndRobuxTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAdsAndRobuxTelemetry")
local getAdsManagerUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/getAdsManagerUrl")
local adCampaignEligibilityUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/adCampaignEligibilityUtils")
local adCampaignScheduleUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/adCampaignScheduleUtils")
local CreateAdCampaignSheetConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/CreateAdCampaignSheet/CreateAdCampaignSheetConfig")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/CreateAdCampaignSheet/CreateAdCampaignSheetView")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local useOpenBuyRobuxWebView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/useOpenBuyRobuxWebView")
local useOpenWebViewWithResumeRefresh = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/useOpenWebViewWithResumeRefresh")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

local dataStatus = DataHydration.DataStatus
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local iconName = Foundation.Enums.IconName
local campaignEndMs = adCampaignScheduleUtils.campaignEndMs
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local useFocusRoot = FocusNavigationUtils.useFocusRoot

local v5 = { Pending = "pending", Succeeded = "succeeded", Failed = "failed" }

local signal = Signals.createSignal({ status = "succeeded" })

local v6 = {
	isDismissed = false,
	isRetryPending = false,
	isSheetHiddenAfterRetry = false,
	markRetrying = function() end,
	markDismissed = function() end
}

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function formatNumber(p2)
	return numberLocalization.localize(
		string.format("%.0f", (math.floor(p2))),
		LocalizationService.RobloxLocaleId
	)
end

local function requireCampaignValue(p2, p3)
	if p2 == nil then
		error(`{p3} is required for the two-option ad campaign sheet`)
	end

	return p2
end

local function requireCampaignOffers(p2)
	if p2 == nil or p2.feedback == nil and p2.plays == nil then
		error("campaignOffers is required for the two-option ad campaign sheet")
	end

	return p2
end

local function getCampaignOffer(p2, p3)
	if p3 == "feedback" then
		return p2.feedback
	elseif p3 == "plays" then
		return p2.plays
	end

	return nil
end

local function toCampaignOption(data, p2, p3, p4, free)
	local v7 = data.fundingType == "free"
	local campaignOption = {
		value = data.campaignOption,
		title = p2,
		runDates = p3,
		description = p4,
		priceText = 0,
		originalPriceText = 0
	}

	if not v7 then
		local priceRobux = data.priceRobux
		free = numberLocalization.localize(
			string.format("%.0f", (math.floor(priceRobux))),
			LocalizationService.RobloxLocaleId
		)
	end

	campaignOption.priceText = free
	local v8

	if v7 then
		local priceRobux = data.priceRobux
		v8 = numberLocalization.localize(
			string.format("%.0f", (math.floor(priceRobux))),
			LocalizationService.RobloxLocaleId
		)
	end

	campaignOption.originalPriceText = v8
	return campaignOption
end

local function useTwoOptionsControls(p2, callback, callback2, p3, p4, p5, callback3, p6, p7, p8, p9, p10, p11, p12, p13)
	local v7 = Responsive.usePreferredInput()
	local adCampaignCheckFunds = CreatorAgentChat.getCreatorAgentChatStore(false).adCampaignCheckFunds
	local defaultOffer = adCampaignEligibilityUtils.getDefaultOffer(p3)
	local campaignOption = if p6 == nil then defaultOffer.campaignOption else p6.campaignOption
	local state, setState = React.useState(campaignOption)
	local ref = React.useRef(nil)

	local state2, setState2 = React.useState(nil)

	local useSignalState = SignalsReact.useSignalState
	local v8 = if state2 == nil then signal else state2.state
	local v9 = useSignalState(v8)
	local v10 = React.useCallback(function(p14)
		if p14 == nil or p14.fundingType ~= "paid" then
			setState2(nil)
		else
			setState2(adCampaignCheckFunds({ campaignOption = p14.campaignOption }))
		end
	end, { adCampaignCheckFunds })
	React.useEffect(function()
		if state2 == nil then
			return
		end

		return function()
			state2.dispose()
		end
	end, { state2 or false })

	React.useEffect(function()
		if p2 then
			setState(function(p14)
				if not (p4 or p5) then
					return campaignOption
				end

				local v11 = p3
				local v12 = if p14 == "feedback" then v11.feedback elseif p14 == "plays" then v11.plays else nil

				if v12 ~= nil then
					return p14
				end

				return campaignOption
			end)

			return
		end

		if not p5 then
			setState(campaignOption)
		end

		setState2(nil)
	end, { p2, p4, p5, campaignOption, p3 })
	local v11 = if state == "feedback" then p3.feedback elseif state == "plays" then p3.plays else nil

	local v12 = p5 and (ref.current == nil or ref.current == state)
	React.useEffect(function()
		if p2 and not (v12 or p4) then
			v10(v11)
		end
	end, { p2, p4, v12, v11, v10 })

	local v13 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					callback()
					object:cancel()
				end)
			}
		}
	end, { callback })
	local v14 = fFlagBuildAdsFundedNotCreatedError and p2 and (p9 and v12 or p10)
	local v15 = fFlagBuildAdsFundedNotCreatedError and (v14 or p11)
	local v17, v18 = useDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		isFocusable = p2 and not v15,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = v13
	})))
	local v19 = React.useCallback(function(p14)
		if fFlagBuildAdsFundedNotCreatedError and p12 then
			return
		end

		setState(p14)
	end, { p12 })
	local result = v9.result
	local v20 = not (v11 == nil) and v11.fundingType == "paid"

	local v21 = not p4 and not v12 and v20 and (state2 == nil or v9.status == "pending")

	local v22 = not p4 and not v12 and v20 and v9.status == "failed"

	local v23 = if v20 then v9.status == "succeeded" and result ~= nil and result.canFund else v20

	local v24 = not (p4 or v12)

	if v24 then
		v24 = if v20 then v9.status == "succeeded" and result ~= nil and not result.canFund else v20
	end

	local v25 = React.useCallback(function()
		callback3()

		if p2 and v20 then
			v10(v11)
		end
	end, { p2, v20, v11, v10, callback3 })
	local v26 = useOpenBuyRobuxWebView(v25)
	local v27

	if FFlagBuildAdsManagerUniverseUrl then
		v27 = useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getAdsManagerUrl(p8), p7, v25)
	else
		v27 = useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getDefaultAdsManagerUrl(), p7, v25)
	end

	local v28

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v28 = React.useCallback(function(p14, p15, buyRobuxAttemptId)
			local v29 = {
				context = p15,
				isInExperience = game.GameId == 0 and "false" or "true"
			}

			if state ~= nil then
				v29.campaignOption = state
			end

			if buyRobuxAttemptId ~= nil then
				v29.buyRobuxAttemptId = buyRobuxAttemptId
			end

			sendBuildExperienceEvent(p14, { universeId = p13 }, v29)
		end, { state, p13 })
	else
		v28 = nil
	end

	local v29

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v29 = React.useCallback(function(p14)
			local guid = HttpService:GenerateGUID(false)

			if v28 ~= nil then
				v28("BUY_ROBUX_CLICK", p14, guid)
			end

			v26({
				id = guid,
				context = p14,
				granularity = { universeId = p13 }
			})
		end, { v28, v26, p13 })
	else
		v29 = nil
	end

	local v30

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v30 = React.useCallback(function()
			if v29 ~= nil then
				v29("ad_campaign_balance")
			end
		end, { v29 })
	end

	local v31

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v31 = React.useCallback(function()
			if v28 ~= nil then
				v28("ADS_MANAGER_OPEN_CLICK", "ad_credits_callout")
			end

			v27()
		end, { v28, v27 })
	end

	local function fn()
		if v24 then
			if FFlagBuildExperienceAdsAndRobuxTelemetry and v29 ~= nil then
				v29("ad_campaign_primary")
			else
				v26()
			end
		else
			if v22 then
				v10(v11)
				return
			end

			if v20 and not (v12 or v23) or v11 == nil then
				return
			end

			ref.current = v11.campaignOption
			callback2({
				paymentType = v11.fundingType,
				campaignOption = v11.campaignOption
			})
		end
	end

	local v34 = React.useCallback(fn, {
		callback2,
		v11,
		v24,
		v26,
		v20,
		v12,
		v23,
		v22,
		v10,
		if FFlagBuildExperienceAdsAndRobuxTelemetry then v29 else nil
	})

	local v35 = {
		sheetRootRef = v18,
		defaultOptionRef = v17,
		selectedOption = state,
		showCloseButton = v7 ~= Responsive.Input.Directional,
		isFundingCheckPending = v21,
		isPrimaryActionDisabled = v11 == nil or not v12 and v20 and not v23 and not (v24 or v22),
		shouldBuyRobux = v24,
		showAdCreditsCallout = not p4 and v23 and result.fundingSource == "ad_credit",
		isErrorForSelectedOption = v12,
		isFundedErrorDialogOpen = v14,
		isSheetHidden = v15,
		onOptionChanged = v19,
		onOpenBuyRobux = 0,
		onOpenAdsManager = 0,
		onCreate = 0
	}

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		if v30 == nil then
			v30 = v26
		end
	else
		v30 = v26
	end

	v35.onOpenBuyRobux = v30

	if not FFlagBuildExperienceAdsAndRobuxTelemetry or v31 == nil then
		v31 = v27
	end

	v35.onOpenAdsManager = v31

	v35.onCreate = v34
	return v35
end

local function useFundedErrorDialogFlow(isOpen, p2, p3)
	local state, setState = React.useState({
		wasCreatePending = p2,
		wasOpen = isOpen,
		isDismissed = false,
		isRetrying = false,
		isHiddenAfterRetry = false
	})

	if state.wasCreatePending ~= p2 or state.wasOpen ~= isOpen then
		local v7 = state.wasCreatePending and not p2
		state = {
			wasCreatePending = p2,
			wasOpen = isOpen,
			isDismissed = state.isDismissed and not v7,
			isRetrying = state.isRetrying and not v7,
			isHiddenAfterRetry = isOpen and (state.isHiddenAfterRetry or v7 and state.isRetrying and not p3)
		}

		setState(state)
	end

	return {
		isDismissed = state.isDismissed,
		isRetryPending = p2 and state.isRetrying,
		isSheetHiddenAfterRetry = state.isHiddenAfterRetry and not p2 and not p3,
		markRetrying = function()
			local clone = table.clone(state)
			clone.isRetrying = true
			setState(clone)
		end,
		markDismissed = function()
			local clone = table.clone(state)
			clone.isDismissed = true
			clone.isRetrying = false
			setState(clone)
		end
	}
end

local function useCloseWhileSheetShown(current, callback)
	local ref = React.useRef(current)

	ref.current = current
	return React.useCallback(function()
		if ref.current then
			return
		end

		callback()
	end, { callback })
end

local function useCreateAdCampaignSheetViewModel(data)
	local creatorCreditStore = CreatorCredit.getCreatorCreditStore(false)
	local v7 = React.useMemo(function()
		return creatorCreditStore.getQuotaSummary()
	end, { creatorCreditStore })
	local v8 = SignalsReact.useSignalState(v7.data)
	local v9 = SignalsReact.useSignalState(v7.status)

	local v10 = useOpenWebView()
	local v11 = FFlagEnablePaidAds
	local campaignOffers

	if v11 then
		campaignOffers = data.campaignOffers

		if campaignOffers == nil or campaignOffers.feedback == nil and campaignOffers.plays == nil then
			error("campaignOffers is required for the two-option ad campaign sheet")
		end
	end

	local feedback = if campaignOffers ~= nil then campaignOffers.feedback else nil
	local plays = if campaignOffers ~= nil then campaignOffers.plays else nil
	local v12

	if v11 and feedback ~= nil then
		v12 = feedback.durationDays
	else
		v12 = data.campaignDurationDays or CreateAdCampaignSheetConfig.DEFAULT_CAMPAIGN_DURATION_DAYS
	end

	local v13

	if v11 and feedback ~= nil then
		v13 = feedback.priceRobux
	else
		v13 = data.estimatedPriceRobux or CreateAdCampaignSheetConfig.DEFAULT_ESTIMATED_PRICE_ROBUX
	end

	local runStartTimeMs

	if v11 then
		runStartTimeMs = data.runStartTimeMs

		if runStartTimeMs == nil then
			error("runStartTimeMs is required for the two-option ad campaign sheet")
		end
	else
		runStartTimeMs = data.runStartTimeMs or CreateAdCampaignSheetConfig.DEFAULT_RUN_START_TIME_MS
	end

	local v14

	if v11 then
		v14 = campaignEndMs(runStartTimeMs, v12)
	else
		v14 = if data.runEndTimeMs == nil then CreateAdCampaignSheetConfig.DEFAULT_RUN_END_TIME_MS else data.runEndTimeMs
	end

	local v15

	if data.useLocalRunDates == true then
		v15 = LocalizationStrings.formatAdCampaignSheetLocalDate
	else
		v15 = LocalizationStrings.formatAdCampaignSheetDate
	end

	local v16 = v15(runStartTimeMs)
	local v17 = v15(v14)
	local v18

	if v11 then
		v18 = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_TITLE
	else
		v18 = LocalizationStrings.AD_CAMPAIGN_SHEET_TITLE
	end

	local v19 = if v11 then LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_MODERATION_NOTICE else LocalizationStrings.AD_CAMPAIGN_SHEET_MODERATION_NOTICE
	local v20 = {
		title = v18,
		description = {
			LocalizationStrings.AD_CAMPAIGN_SHEET_DESCRIPTION,
			durationDays = v12
		},
		campaignTitle = {
			LocalizationStrings.AD_CAMPAIGN_SHEET_CAMPAIGN_TITLE,
			durationDays = v12
		},
		runDates = {
			LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
			startDate = v16,
			endDate = v17
		},
		free = LocalizationStrings.AD_CAMPAIGN_SHEET_FREE,
		earnedRobuxDisclaimer = LocalizationStrings.AD_CAMPAIGN_SHEET_EARNED_ROBUX_DISCLAIMER,
		includedTitle = LocalizationStrings.AD_CAMPAIGN_SHEET_INCLUDED_TITLE,
		maximizePlays = LocalizationStrings.AD_CAMPAIGN_SHEET_MAXIMIZE_PLAYS,
		targetPlayers = LocalizationStrings.AD_CAMPAIGN_SHEET_TARGET_PLAYERS,
		performanceReport = LocalizationStrings.AD_CAMPAIGN_SHEET_PERFORMANCE_REPORT,
		legal = {
			LocalizationStrings.AD_CAMPAIGN_SHEET_LEGAL,
			advertisingTermsStart = CreateAdCampaignSheetConfig.ADVERTISING_TERMS_START_MARKER,
			advertisingTermsEnd = CreateAdCampaignSheetConfig.ADVERTISING_TERMS_END_MARKER,
			advertisingStandardsStart = CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_START_MARKER,
			advertisingStandardsEnd = CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_END_MARKER
		},
		create = LocalizationStrings.AD_CAMPAIGN_SHEET_CREATE,
		moderationNotice = v19,
		createError = LocalizationStrings.AD_CAMPAIGN_SHEET_CREATE_ERROR
	}

	if v11 then
		v20.forbiddenError = LocalizationStrings.AD_CAMPAIGN_SHEET_FORBIDDEN_ERROR
		v20.insufficientFundsError = LocalizationStrings.AD_CAMPAIGN_SHEET_INSUFFICIENT_FUNDS_ERROR
		v20.internalError = LocalizationStrings.AD_CAMPAIGN_SHEET_INTERNAL_ERROR
		v20.missingThumbnailError = LocalizationStrings.AD_CAMPAIGN_SHEET_MISSING_THUMBNAIL_ERROR
		v20.introduction = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_INTRODUCTION
		v20.startCampaignTitle = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_CAMPAIGN_PICKER_TITLE

		if feedback ~= nil then
			v20.feedbackOptionTitle = {
				LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_OPTION_TITLE,
				durationDays = feedback.durationDays
			}

			v20.feedbackRunDates = {
				LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
				startDate = v16,
				endDate = v15(campaignEndMs(runStartTimeMs, feedback.durationDays))
			}

			v20.feedbackDescription = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_SHORT_DESCRIPTION
		end

		if plays ~= nil then
			v20.playsOptionTitle = {
				LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_OPTION_TITLE,
				durationDays = plays.durationDays
			}

			v20.playsRunDates = {
				LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
				startDate = v16,
				endDate = v15(campaignEndMs(runStartTimeMs, plays.durationDays))
			}

			v20.playsDescription = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_LONG_DESCRIPTION
		end

		v20.buyRobux = LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_BUTTON
		v20.adCreditsTitle = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_AD_CREDITS_TITLE
		v20.adCreditsAction = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_AD_CREDITS_ACTION
		v20.adsManager = LocalizationStrings.ADS_STATS_ADS_MANAGER

		if fFlagBuildAdsFundedNotCreatedError then
			v20.fundedNotCreatedTitle = LocalizationStrings.AD_CAMPAIGN_SHEET_FUNDED_NOT_CREATED_TITLE
			v20.fundedNotCreatedDescription = LocalizationStrings.AD_CAMPAIGN_SHEET_FUNDED_NOT_CREATED_DESCRIPTION
			v20.retry = LocalizationStrings.AD_CAMPAIGN_SHEET_RETRY
		end
	end

	local v21 = useLocalization(v20)

	local waitForCreateResult = data.waitForCreateResult == true
	local v22 = waitForCreateResult and data.isCreatePending == true
	local v23 = waitForCreateResult and data.hasCreateError == true

	local v24 = fFlagBuildAdsFundedNotCreatedError and v11 and data.createErrorKind == "funded_not_created"
	local v25 = v6

	if fFlagBuildAdsFundedNotCreatedError then
		v25 = useFundedErrorDialogFlow(data.isOpen, v22, v23)
	end

	local v26 = v21.createError

	if v11 and v23 then
		local createErrorKind = data.createErrorKind

		if createErrorKind == "payment_required" then
			v26 = v21.insufficientFundsError
		elseif createErrorKind == "ineligible" then
			v26 = v21.forbiddenError
		elseif createErrorKind == "missing_thumbnail" then
			v26 = v21.missingThumbnailError
		else
			v26 = v21.internalError
		end
	end

	if v24 then
		v26 = v21.fundedNotCreatedDescription
	end

	local v27 = v24 and not v25.isDismissed

	local v28 = v24 and v23

	local v29 = React.useCallback(function()
		if v22 then
			return
		end

		data.onClose()
	end, { data.onClose, v22 })

	local v30 = React.useCallback(function(p2)
		data.onCreate(p2)

		if not waitForCreateResult then
			v29()
		end
	end, { data.onCreate, v29, waitForCreateResult })
	local v31 = React.useCallback(function(p2)
		v10(CreateAdCampaignSheetConfig.ADVERTISING_TERMS_URL, p2)
	end, { v10 })
	local v32 = React.useCallback(function(p2)
		v10(CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_URL, p2)
	end, { v10 })
	local v33

	if FFlagEnablePaidAds then
		local v34 = React.useCallback(function()
			creatorCreditStore.refreshQuotaSummary():catch(function() end)
		end, { creatorCreditStore })

		local isOpen = data.isOpen

		local attemptedOption = data.attemptedOption
		local adsManager = v21.adsManager
		local universeId = if FFlagBuildAdsManagerUniverseUrl then data.universeId else nil

		local isRetryPending = v25.isRetryPending
		local isSheetHiddenAfterRetry = v25.isSheetHiddenAfterRetry

		local v36 = if FFlagBuildExperienceAdsAndRobuxTelemetry then data.universeId else nil
		v33 = useTwoOptionsControls(
			isOpen,
			v29,
			v30,
			campaignOffers,
			v22,
			v23,
			v34,
			attemptedOption,
			adsManager,
			universeId,
			v27,
			isRetryPending,
			isSheetHiddenAfterRetry,
			v28,
			v36
		)
	else
		v33 = nil
	end

	local v34

	if fFlagBuildAdsFundedNotCreatedError then
		local v36 = not (v33 == nil) and v33.isSheetHidden
		v34 = useCloseWhileSheetShown(v36, v29)
	else
		v34 = v29
	end

	local v35, v36

	if v8 == nil then
		if v9 == dataStatus.Failed then
			v35 = CreateAdCampaignSheetConfig.BALANCE_UNAVAILABLE
			v36 = "failed"
		else
			v35 = CreateAdCampaignSheetConfig.BALANCE_LOADING
			v36 = "loading"
		end
	else
		local robuxBalance = v8.robuxBalance
		v35 = numberLocalization.localize(
			string.format("%.0f", (math.floor(robuxBalance))),
			LocalizationService.RobloxLocaleId
		)
		v36 = "ready"
	end

	if not v11 then
		return {
			variant = "freeOptionOnly",
			isOpen = data.isOpen,
			title = v21.title,
			description = v21.description,
			campaignTitle = v21.campaignTitle,
			estimatedPriceText = numberLocalization.localize(
				string.format("%.0f", (math.floor(v13))),
				LocalizationService.RobloxLocaleId
			),
			freeText = v21.free,
			earnedRobuxDisclaimer = v21.earnedRobuxDisclaimer,
			includedTitle = v21.includedTitle,
			benefits = {
				{ icon = iconName.Calendar, text = v21.runDates },
				{ icon = iconName.CirclePlay, text = v21.maximizePlays },
				{ icon = iconName.ThreePeople, text = v21.targetPlayers },
				{ icon = iconName.ChartScatterPlot, text = v21.performanceReport }
			},
			legalText = v21.legal,
			createText = v21.create,
			moderationNotice = v21.moderationNotice,
			balanceState = v36,
			balanceText = v35,
			isCreatePending = v22,
			hasCreateError = v23,
			createErrorText = v26,
			onClose = v29,
			onCreate = v30,
			onAdvertisingTerms = v31,
			onAdvertisingStandards = v32
		}
	end

	local v37 = {}
	v37.variant = "twoOptions"
	v37.isOpen = data.isOpen and not v33.isSheetHidden
	v37.sheetRootRef = v33.sheetRootRef
	v37.title = v21.title
	v37.description = v21.introduction
	v37.startCampaignTitle = v21.startCampaignTitle
	v37.selectedOption = v33.selectedOption
	v37.defaultOptionRef = v33.defaultOptionRef

	local v38 = if feedback ~= nil then toCampaignOption(
		feedback,
		v21.feedbackOptionTitle,
		v21.feedbackRunDates,
		v21.feedbackDescription,
		v21.free
	) else nil
	v37.feedbackOption = v38

	local v39 = if plays ~= nil then toCampaignOption(
		plays,
		v21.playsOptionTitle,
		v21.playsRunDates,
		v21.playsDescription,
		v21.free
	) else nil
	v37.playsOption = v39

	v37.legalText = v21.legal
	local v40 = if v33.shouldBuyRobux then v21.buyRobux else v21.create
	v37.createText = v40
	v37.moderationNotice = v21.moderationNotice
	v37.isCreatePending = v22
	v37.isFundingCheckPending = v33.isFundingCheckPending
	v37.isCreateDisabled = v33.isPrimaryActionDisabled
	v37.showAdCreditsCallout = v33.showAdCreditsCallout
	v37.adCreditsTitle = v21.adCreditsTitle
	v37.adCreditsAction = v21.adCreditsAction
	v37.hasCreateError = v33.isErrorForSelectedOption and not v27
	v37.createErrorText = v26
	v37.fundedErrorDialog = v33.isFundedErrorDialogOpen and {
		title = v21.fundedNotCreatedTitle,
		description = v21.fundedNotCreatedDescription,
		retryText = v21.retry,
		isRetryPending = v22,
		onRetry = function()
			v25.markRetrying()
			v33.onCreate()
		end,
		onDismiss = function()
			if v22 then
				return
			end

			v25.markDismissed()
			v29()
		end
	} or nil

	if not fFlagBuildAdsFundedNotCreatedError then
		v28 = nil
	end

	v37.isOptionLocked = v28
	v37.balanceState = v36
	v37.balanceText = v35
	v37.showCloseButton = v33.showCloseButton
	v37.onOptionChanged = v33.onOptionChanged
	v37.onOpenBuyRobux = v33.onOpenBuyRobux
	v37.onOpenAdsManager = v33.onOpenAdsManager
	v37.onClose = v34
	v37.onCreate = v33.onCreate
	v37.onAdvertisingTerms = v31
	v37.onAdvertisingStandards = v32
	return v37
end

return useCreateAdCampaignSheetViewModel
