local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local CreatorCredit = require(parent.DataHydration.CreatorCredit)
local CreatorAgentChat = require(parent.DataHydration.CreatorAgentChat)
local DataHydration = require(parent.DataHydration)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local InputHandlers = require(parent.InputHandlers)
local Localization = require(parent.Localization)
local NumberLocalization = Localization.NumberLocalization
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local Responsive = require(parent.Responsive)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local Localization2 = require(parent.Localization)
local useLocalization = Localization2.Hooks.useLocalization
local WebViewUtils = require(parent.WebViewUtils)
local useOpenWebView = WebViewUtils.useOpenWebView

local FFlagEnablePaidAds = require(BuildExperience.Flags.FFlagEnablePaidAds)
local FFlagBuildAdsManagerUniverseUrl = require(BuildExperience.Flags.FFlagBuildAdsManagerUniverseUrl)
local SharedFlags = require(parent.SharedFlags)
local FFlagBuildAdsFundedNotCreatedError = SharedFlags.FFlagBuildAdsFundedNotCreatedError
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local getAdsManagerUrl = require(script.Parent.Parent.getAdsManagerUrl)
local adCampaignEligibilityUtils = require(script.Parent.Parent.adCampaignEligibilityUtils)
local adCampaignScheduleUtils = require(script.Parent.Parent.adCampaignScheduleUtils)
local CreateAdCampaignSheetConfig = require(script.Parent.CreateAdCampaignSheetConfig)
require(script.Parent.CreateAdCampaignSheetView)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useOpenBuyRobuxWebView = require(BuildExperience.Components.CreatorCreditSheet.useOpenBuyRobuxWebView)
local useOpenWebViewWithResumeRefresh = require(BuildExperience.utils.useOpenWebViewWithResumeRefresh)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local DataStatus = DataHydration.DataStatus
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local IconName = Foundation.Enums.IconName
local campaignEndMs = adCampaignScheduleUtils.campaignEndMs
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local useFocusRoot = FocusNavigationUtils.useFocusRoot

local _ = { Pending = "pending", Succeeded = "succeeded", Failed = "failed" }

local signal = Signals.createSignal({ status = "succeeded" })

local v = {
	isDismissed = false,
	isRetryPending = false,
	isSheetHiddenAfterRetry = false,
	markRetrying = function() end,
	markDismissed = function() end
}

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function formatNumber(p: number) -- 4 equivalent calls inferred from this helper
	return NumberLocalization.localize(string.format("%.0f", (math.floor(p))), LocalizationService.RobloxLocaleId)
end

local function requireCampaignValue(runStartTimeMs: number?, p: string) -- 1 equivalent call inferred from this helper
	if runStartTimeMs == nil then
		error(`{p} is required for the two-option ad campaign sheet`)
	end

	return runStartTimeMs
end

local function requireCampaignOffers(campaignOffers) -- 1 equivalent call inferred from this helper
	if campaignOffers == nil or campaignOffers.feedback == nil and campaignOffers.plays == nil then
		error("campaignOffers is required for the two-option ad campaign sheet")
	end

	return campaignOffers
end

local function getCampaignOffer(p, p2: string?) -- 2 equivalent calls inferred from this helper
	if p2 == "feedback" then
		return p.feedback
	elseif p2 == "plays" then
		return p.plays
	end

	return nil
end

local function toCampaignOption(data, title: string, runDates: string, description: string, free: string)
	local v2 = data.fundingType == "free"
	local campaignOption = {
		value = data.campaignOption,
		title = title,
		runDates = runDates,
		description = description,
		priceText = 0,
		originalPriceText = 0
	}

	if not v2 then
		free = formatNumber(data.priceRobux) -- inferred equivalent call
	end

	campaignOption.priceText = free
	local originalPriceText

	if v2 then
		originalPriceText = formatNumber(data.priceRobux) -- inferred equivalent call
	end

	campaignOption.originalPriceText = originalPriceText
	return campaignOption
end

local function useTwoOptionsControls(isOpen: boolean, callback, callback2, campaignOffers, flag: boolean, flag2: boolean, callback3, attemptedOption, adsManager: string, universeId: number?, flag3: boolean, isRetryPending: boolean, isSheetHiddenAfterRetry: boolean, flag4: boolean, universeId2: number?)
	local v2 = Responsive.usePreferredInput()
	local adCampaignCheckFunds = CreatorAgentChat.getCreatorAgentChatStore(false).adCampaignCheckFunds
	local defaultOffer = adCampaignEligibilityUtils.getDefaultOffer(campaignOffers)
	local campaignOption

	if attemptedOption == nil then
		campaignOption = defaultOffer.campaignOption
	else
		campaignOption = attemptedOption.campaignOption
	end

	local state, setState = React.useState(campaignOption)
	local ref = React.useRef(nil)

	local state2, setState2 = React.useState(nil)

	local useSignalState = SignalsReact.useSignalState
	local v3 = if state2 == nil then signal else state2.state
	local v4 = useSignalState(v3)
	local v5 = React.useCallback(function(p)
		if p == nil or p.fundingType ~= "paid" then
			setState2(nil)
		else
			setState2(adCampaignCheckFunds({ campaignOption = p.campaignOption }))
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
		if isOpen then
			setState(function(p)
				if (flag or flag2) and getCampaignOffer(campaignOffers, p) ~= nil then -- inferred equivalent call
					return p
				end

				return campaignOption
			end)

			return
		end

		if not flag2 then
			setState(campaignOption)
		end

		setState2(nil)
	end, { isOpen, flag, flag2, campaignOption, campaignOffers })
	local campaignOffer = getCampaignOffer(campaignOffers, state) -- inferred equivalent call
	local isErrorForSelectedOption = flag2 and (ref.current == nil or ref.current == state)
	React.useEffect(function()
		if isOpen and not (isErrorForSelectedOption or flag) then
			v5(campaignOffer)
		end
	end, { isOpen, flag, isErrorForSelectedOption, campaignOffer, v5 })

	local eventHandlers = React.useMemo(function()
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					callback()
					object:cancel()
				end)
			}
		}
	end, { callback })
	local isFundedErrorDialogOpen = FFlagBuildAdsFundedNotCreatedError
		and isOpen
		and (flag3 and isErrorForSelectedOption or isRetryPending)
	local isSheetHidden = FFlagBuildAdsFundedNotCreatedError and (isFundedErrorDialogOpen or isSheetHiddenAfterRetry)
	local defaultOptionRef, sheetRootRef = useDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		isFocusable = isOpen and not isSheetHidden,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})))
	local onOptionChanged = React.useCallback(function(p: string)
		if FFlagBuildAdsFundedNotCreatedError and flag4 then
			return
		end

		setState(p)
	end, { flag4 })
	local result = v4.result
	local v6

	if campaignOffer == nil then
		v6 = false
	else
		v6 = campaignOffer.fundingType == "paid"
	end

	local isFundingCheckPending = not flag
		and not isErrorForSelectedOption
		and v6
		and (state2 == nil or v4.status == "pending")

	local v7 = not flag and not isErrorForSelectedOption and v6 and v4.status == "failed"
	local v8

	if v6 then
		if v4.status == "succeeded" and result ~= nil then
			v8 = result.canFund
		else
			v8 = false
		end
	else
		v8 = v6
	end

	local shouldBuyRobux = not (flag or isErrorForSelectedOption)

	if shouldBuyRobux then
		if v6 then
			if v4.status == "succeeded" and result ~= nil then
				shouldBuyRobux = not result.canFund
			else
				shouldBuyRobux = false
			end
		else
			shouldBuyRobux = v6
		end
	end

	local v9 = React.useCallback(function()
		callback3()

		if isOpen and v6 then
			v5(campaignOffer)
		end
	end, { isOpen, v6, campaignOffer, v5, callback3 })
	local v10 = useOpenBuyRobuxWebView(v9)
	local v11

	if FFlagBuildAdsManagerUniverseUrl then
		v11 = useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getAdsManagerUrl(universeId), adsManager, v9)
	else
		v11 = useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getDefaultAdsManagerUrl(), adsManager, v9)
	end

	local v12

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v12 = React.useCallback(function(p, context: string, buyRobuxAttemptId: string?)
			local v13 = {
				context = context,
				isInExperience = game.GameId == 0 and "false" or "true"
			}

			if state ~= nil then
				v13.campaignOption = state
			end

			if buyRobuxAttemptId ~= nil then
				v13.buyRobuxAttemptId = buyRobuxAttemptId
			end

			sendBuildExperienceEvent(p, { universeId = universeId2 }, v13)
		end, { state, universeId2 })
	else
		v12 = nil
	end

	local v13

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v13 = React.useCallback(function(context: string)
			local guid = HttpService:GenerateGUID(false)

			if v12 ~= nil then
				v12("BUY_ROBUX_CLICK", context, guid)
			end

			v10({
				id = guid,
				context = context,
				granularity = { universeId = universeId2 }
			})
		end, { v12, v10, universeId2 })
	else
		v13 = nil
	end

	local onOpenBuyRobux

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		onOpenBuyRobux = React.useCallback(function()
			if v13 ~= nil then
				v13("ad_campaign_balance")
			end
		end, { v13 })
	end

	local onOpenAdsManager

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		onOpenAdsManager = React.useCallback(function()
			if v12 ~= nil then
				v12("ADS_MANAGER_OPEN_CLICK", "ad_credits_callout")
			end

			v11()
		end, { v12, v11 })
	end

	local useCallback = React.useCallback
	local function fn()
		if shouldBuyRobux then
			if FFlagBuildExperienceAdsAndRobuxTelemetry and v13 ~= nil then
				v13("ad_campaign_primary")
			else
				v10()
			end
		else
			if v7 then
				v5(campaignOffer)
				return
			end

			if v6 and not (isErrorForSelectedOption or v8) or campaignOffer == nil then
				return
			end

			ref.current = campaignOffer.campaignOption
			callback2({
				paymentType = campaignOffer.fundingType,
				campaignOption = campaignOffer.campaignOption
			})
		end
	end

	local v14

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v14 = v13
	end

	local onCreate = useCallback(fn, {
		callback2,
		campaignOffer,
		shouldBuyRobux,
		v10,
		v6,
		isErrorForSelectedOption,
		v8,
		v7,
		v5,
		v14
	})

	local v15 = {
		sheetRootRef = sheetRootRef,
		defaultOptionRef = defaultOptionRef,
		selectedOption = state,
		showCloseButton = v2 ~= Responsive.Input.Directional,
		isFundingCheckPending = isFundingCheckPending,
		isPrimaryActionDisabled = campaignOffer == nil or not isErrorForSelectedOption and v6 and not v8 and not (shouldBuyRobux or v7),
		shouldBuyRobux = shouldBuyRobux,
		showAdCreditsCallout = not flag and v8 and result.fundingSource == "ad_credit",
		isErrorForSelectedOption = isErrorForSelectedOption,
		isFundedErrorDialogOpen = isFundedErrorDialogOpen,
		isSheetHidden = isSheetHidden,
		onOptionChanged = onOptionChanged,
		onOpenBuyRobux = 0,
		onOpenAdsManager = 0,
		onCreate = 0
	}

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		if onOpenBuyRobux == nil then
			onOpenBuyRobux = v10
		end
	else
		onOpenBuyRobux = v10
	end

	v15.onOpenBuyRobux = onOpenBuyRobux

	if not FFlagBuildExperienceAdsAndRobuxTelemetry or onOpenAdsManager == nil then
		onOpenAdsManager = v11
	end

	v15.onOpenAdsManager = onOpenAdsManager

	v15.onCreate = onCreate
	return v15
end

local function useFundedErrorDialogFlow(isOpen: boolean, wasCreatePending: boolean, flag: boolean)
	local state, setState = React.useState({
		wasCreatePending = wasCreatePending,
		wasOpen = isOpen,
		isDismissed = false,
		isRetrying = false,
		isHiddenAfterRetry = false
	})

	if state.wasCreatePending ~= wasCreatePending or state.wasOpen ~= isOpen then
		local v2 = state.wasCreatePending and not wasCreatePending
		state = {
			wasCreatePending = wasCreatePending,
			wasOpen = isOpen,
			isDismissed = state.isDismissed and not v2,
			isRetrying = state.isRetrying and not v2,
			isHiddenAfterRetry = isOpen and (state.isHiddenAfterRetry or v2 and state.isRetrying and not flag)
		}

		setState(state)
	end

	return {
		isDismissed = state.isDismissed,
		isRetryPending = wasCreatePending and state.isRetrying,
		isSheetHiddenAfterRetry = state.isHiddenAfterRetry and not wasCreatePending and not flag,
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

local function useCloseWhileSheetShown(current: boolean, callback)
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
	local v2 = React.useMemo(function()
		return creatorCreditStore.getQuotaSummary()
	end, { creatorCreditStore })
	local v3 = SignalsReact.useSignalState(v2.data)
	local v4 = SignalsReact.useSignalState(v2.status)

	local v5 = useOpenWebView()
	local v6 = FFlagEnablePaidAds
	local campaignOffers

	if v6 then
		campaignOffers = data.campaignOffers
		requireCampaignOffers(campaignOffers) -- inferred equivalent call
	end

	local feedback

	if campaignOffers ~= nil then
		feedback = campaignOffers.feedback
	end

	local plays

	if campaignOffers ~= nil then
		plays = campaignOffers.plays
	end

	local durationDays

	if v6 and feedback ~= nil then
		durationDays = feedback.durationDays
	else
		durationDays = data.campaignDurationDays or CreateAdCampaignSheetConfig.DEFAULT_CAMPAIGN_DURATION_DAYS
	end

	local v7

	if v6 and feedback ~= nil then
		v7 = feedback.priceRobux
	else
		v7 = data.estimatedPriceRobux or CreateAdCampaignSheetConfig.DEFAULT_ESTIMATED_PRICE_ROBUX
	end

	local runStartTimeMs

	if v6 then
		runStartTimeMs = data.runStartTimeMs
		requireCampaignValue(runStartTimeMs, "runStartTimeMs") -- inferred equivalent call
	else
		runStartTimeMs = data.runStartTimeMs or CreateAdCampaignSheetConfig.DEFAULT_RUN_START_TIME_MS
	end

	local v8

	if v6 then
		v8 = campaignEndMs(runStartTimeMs, durationDays)
	elseif data.runEndTimeMs == nil then
		v8 = CreateAdCampaignSheetConfig.DEFAULT_RUN_END_TIME_MS
	else
		v8 = data.runEndTimeMs
	end

	local v9

	if data.useLocalRunDates == true then
		v9 = LocalizationStrings.formatAdCampaignSheetLocalDate
	else
		v9 = LocalizationStrings.formatAdCampaignSheetDate
	end

	local startDate = v9(runStartTimeMs)
	local endDate = v9(v8)
	local title

	if v6 then
		title = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_TITLE
	else
		title = LocalizationStrings.AD_CAMPAIGN_SHEET_TITLE
	end

	local moderationNotice

	if v6 then
		moderationNotice = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_MODERATION_NOTICE
	else
		moderationNotice = LocalizationStrings.AD_CAMPAIGN_SHEET_MODERATION_NOTICE
	end

	local v10 = {
		title = title,
		description = {
			LocalizationStrings.AD_CAMPAIGN_SHEET_DESCRIPTION,
			durationDays = durationDays
		},
		campaignTitle = {
			LocalizationStrings.AD_CAMPAIGN_SHEET_CAMPAIGN_TITLE,
			durationDays = durationDays
		},
		runDates = {
			LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
			startDate = startDate,
			endDate = endDate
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
		moderationNotice = moderationNotice,
		createError = LocalizationStrings.AD_CAMPAIGN_SHEET_CREATE_ERROR
	}

	if v6 then
		v10.forbiddenError = LocalizationStrings.AD_CAMPAIGN_SHEET_FORBIDDEN_ERROR
		v10.insufficientFundsError = LocalizationStrings.AD_CAMPAIGN_SHEET_INSUFFICIENT_FUNDS_ERROR
		v10.internalError = LocalizationStrings.AD_CAMPAIGN_SHEET_INTERNAL_ERROR
		v10.missingThumbnailError = LocalizationStrings.AD_CAMPAIGN_SHEET_MISSING_THUMBNAIL_ERROR
		v10.introduction = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_INTRODUCTION
		v10.startCampaignTitle = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_CAMPAIGN_PICKER_TITLE

		if feedback ~= nil then
			v10.feedbackOptionTitle = {
				LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_OPTION_TITLE,
				durationDays = feedback.durationDays
			}

			v10.feedbackRunDates = {
				LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
				startDate = startDate,
				endDate = v9(campaignEndMs(runStartTimeMs, feedback.durationDays))
			}

			v10.feedbackDescription = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_SHORT_DESCRIPTION
		end

		if plays ~= nil then
			v10.playsOptionTitle = {
				LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_OPTION_TITLE,
				durationDays = plays.durationDays
			}

			v10.playsRunDates = {
				LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
				startDate = startDate,
				endDate = v9(campaignEndMs(runStartTimeMs, plays.durationDays))
			}

			v10.playsDescription = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_LONG_DESCRIPTION
		end

		v10.buyRobux = LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_BUTTON
		v10.adCreditsTitle = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_AD_CREDITS_TITLE
		v10.adCreditsAction = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_AD_CREDITS_ACTION
		v10.adsManager = LocalizationStrings.ADS_STATS_ADS_MANAGER

		if FFlagBuildAdsFundedNotCreatedError then
			v10.fundedNotCreatedTitle = LocalizationStrings.AD_CAMPAIGN_SHEET_FUNDED_NOT_CREATED_TITLE
			v10.fundedNotCreatedDescription = LocalizationStrings.AD_CAMPAIGN_SHEET_FUNDED_NOT_CREATED_DESCRIPTION
			v10.retry = LocalizationStrings.AD_CAMPAIGN_SHEET_RETRY
		end
	end

	local v11 = useLocalization(v10)

	local waitForCreateResult = data.waitForCreateResult == true
	local v12 = waitForCreateResult and data.isCreatePending == true
	local hasCreateError = waitForCreateResult and data.hasCreateError == true

	local v13 = FFlagBuildAdsFundedNotCreatedError and v6 and data.createErrorKind == "funded_not_created"
	local v14 = v

	if FFlagBuildAdsFundedNotCreatedError then
		v14 = useFundedErrorDialogFlow(data.isOpen, v12, hasCreateError)
	end

	local createErrorText = v11.createError

	if v6 and hasCreateError then
		local createErrorKind = data.createErrorKind

		if createErrorKind == "payment_required" then
			createErrorText = v11.insufficientFundsError
		elseif createErrorKind == "ineligible" then
			createErrorText = v11.forbiddenError
		elseif createErrorKind == "missing_thumbnail" then
			createErrorText = v11.missingThumbnailError
		else
			createErrorText = v11.internalError
		end
	end

	if v13 then
		createErrorText = v11.fundedNotCreatedDescription
	end

	local v15 = v13 and not v14.isDismissed

	local isOptionLocked = v13 and hasCreateError

	local onClose = React.useCallback(function()
		if v12 then
			return
		end

		data.onClose()
	end, { data.onClose, v12 })

	local onCreate = React.useCallback(function(p)
		data.onCreate(p)

		if not waitForCreateResult then
			onClose()
		end
	end, { data.onCreate, onClose, waitForCreateResult })
	local onAdvertisingTerms = React.useCallback(function(p: string)
		v5(CreateAdCampaignSheetConfig.ADVERTISING_TERMS_URL, p)
	end, { v5 })
	local onAdvertisingStandards = React.useCallback(function(p: string)
		v5(CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_URL, p)
	end, { v5 })
	local v16

	if FFlagEnablePaidAds then
		local v17 = React.useCallback(function()
			creatorCreditStore.refreshQuotaSummary():catch(function() end)
		end, { creatorCreditStore })

		local isOpen = data.isOpen

		local attemptedOption = data.attemptedOption
		local adsManager = v11.adsManager
		local universeId

		if FFlagBuildAdsManagerUniverseUrl then
			universeId = data.universeId
		end

		local isRetryPending = v14.isRetryPending
		local isSheetHiddenAfterRetry = v14.isSheetHiddenAfterRetry
		local v18

		if FFlagBuildExperienceAdsAndRobuxTelemetry then
			v18 = data.universeId
		end

		v16 = useTwoOptionsControls(
			isOpen,
			onClose,
			onCreate,
			campaignOffers,
			v12,
			hasCreateError,
			v17,
			attemptedOption,
			adsManager,
			universeId,
			v15,
			isRetryPending,
			isSheetHiddenAfterRetry,
			isOptionLocked,
			v18
		)
	else
		v16 = nil
	end

	local onClose2

	if FFlagBuildAdsFundedNotCreatedError then
		local v17 = not (v16 == nil) and v16.isSheetHidden
		onClose2 = useCloseWhileSheetShown(v17, onClose)
	else
		onClose2 = onClose
	end

	local balanceText, balanceState

	if v3 == nil then
		if v4 == DataStatus.Failed then
			balanceText = CreateAdCampaignSheetConfig.BALANCE_UNAVAILABLE
			balanceState = "failed"
		else
			balanceText = CreateAdCampaignSheetConfig.BALANCE_LOADING
			balanceState = "loading"
		end
	else
		balanceText = formatNumber(v3.robuxBalance) -- inferred equivalent call
		balanceState = "ready"
	end

	if not v6 then
		return {
			variant = "freeOptionOnly",
			isOpen = data.isOpen,
			title = v11.title,
			description = v11.description,
			campaignTitle = v11.campaignTitle,
			estimatedPriceText = formatNumber(v7), -- inferred equivalent call
			freeText = v11.free,
			earnedRobuxDisclaimer = v11.earnedRobuxDisclaimer,
			includedTitle = v11.includedTitle,
			benefits = {
				{ icon = IconName.Calendar, text = v11.runDates },
				{ icon = IconName.CirclePlay, text = v11.maximizePlays },
				{ icon = IconName.ThreePeople, text = v11.targetPlayers },
				{ icon = IconName.ChartScatterPlot, text = v11.performanceReport }
			},
			legalText = v11.legal,
			createText = v11.create,
			moderationNotice = v11.moderationNotice,
			balanceState = balanceState,
			balanceText = balanceText,
			isCreatePending = v12,
			hasCreateError = hasCreateError,
			createErrorText = createErrorText,
			onClose = onClose,
			onCreate = onCreate,
			onAdvertisingTerms = onAdvertisingTerms,
			onAdvertisingStandards = onAdvertisingStandards
		}
	end

	local v17 = {}
	v17.variant = "twoOptions"
	v17.isOpen = data.isOpen and not v16.isSheetHidden
	v17.sheetRootRef = v16.sheetRootRef
	v17.title = v11.title
	v17.description = v11.introduction
	v17.startCampaignTitle = v11.startCampaignTitle
	v17.selectedOption = v16.selectedOption
	v17.defaultOptionRef = v16.defaultOptionRef
	local feedbackOption

	if feedback ~= nil then
		feedbackOption = toCampaignOption(
			feedback,
			v11.feedbackOptionTitle,
			v11.feedbackRunDates,
			v11.feedbackDescription,
			v11.free
		)
	end

	v17.feedbackOption = feedbackOption
	local playsOption

	if plays ~= nil then
		playsOption = toCampaignOption(plays, v11.playsOptionTitle, v11.playsRunDates, v11.playsDescription, v11.free)
	end

	v17.playsOption = playsOption

	v17.legalText = v11.legal
	local createText

	if v16.shouldBuyRobux then
		createText = v11.buyRobux
	else
		createText = v11.create
	end

	v17.createText = createText
	v17.moderationNotice = v11.moderationNotice
	v17.isCreatePending = v12
	v17.isFundingCheckPending = v16.isFundingCheckPending
	v17.isCreateDisabled = v16.isPrimaryActionDisabled
	v17.showAdCreditsCallout = v16.showAdCreditsCallout
	v17.adCreditsTitle = v11.adCreditsTitle
	v17.adCreditsAction = v11.adCreditsAction
	v17.hasCreateError = v16.isErrorForSelectedOption and not v15
	v17.createErrorText = createErrorText
	v17.fundedErrorDialog = v16.isFundedErrorDialogOpen and {
		title = v11.fundedNotCreatedTitle,
		description = v11.fundedNotCreatedDescription,
		retryText = v11.retry,
		isRetryPending = v12,
		onRetry = function()
			v14.markRetrying()
			v16.onCreate()
		end,
		onDismiss = function()
			if v12 then
				return
			end

			v14.markDismissed()
			onClose()
		end
	} or nil

	if not FFlagBuildAdsFundedNotCreatedError then
		isOptionLocked = nil
	end

	v17.isOptionLocked = isOptionLocked
	v17.balanceState = balanceState
	v17.balanceText = balanceText
	v17.showCloseButton = v16.showCloseButton
	v17.onOptionChanged = v16.onOptionChanged
	v17.onOpenBuyRobux = v16.onOpenBuyRobux
	v17.onOpenAdsManager = v16.onOpenAdsManager
	v17.onClose = onClose2
	v17.onCreate = v16.onCreate
	v17.onAdvertisingTerms = onAdvertisingTerms
	v17.onAdvertisingStandards = onAdvertisingStandards
	return v17
end

return useCreateAdCampaignSheetViewModel
