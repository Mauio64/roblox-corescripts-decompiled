require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ModelPicker/ModelPickerTypes")
local FFlagBuildExperienceModelPicker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceModelPicker")
local FFlagBuildChatPasteAsAttachment = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatPasteAsAttachment")
local useBuildModelSelection = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useBuildModelSelection")
local GetBuildModelSelectionStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildModelSelectionStore")

local GuiService = game:GetService("GuiService")
local MessageBusService = game:GetService("MessageBusService")
local UserInputService = game:GetService("UserInputService")

local CreatorAgentChat = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")
local UniverseConfiguration = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/UniverseConfiguration")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local useChatPlaytestFooter = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useChatPlaytestFooter")
local FFlagBuildExperienceMonetizationNativeUI = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMonetizationNativeUI")

local FFlagBuildExperienceDeveloperProductContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceDeveloperProductContext")
local FFlagBuildRequestPromptChipsOnEdit = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildRequestPromptChipsOnEdit")
local FFlagBuildPublishSheetReturnOnBack = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildPublishSheetReturnOnBack")
local useBuildPromptChipRequests = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useBuildPromptChipRequests")
local useBuildPromptDraft = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useBuildPromptDraft")
local useChatSessionCore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useChatSessionCore")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/getCreatorCreditUsageImpressionParameters")
local FFlagBuildExperienceChatOpenId = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatOpenId")
local FFlagBuildExperienceClickEventIds = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceClickEventIds")
local GetBuildPromptChipsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildPromptChipsStore")
local GetBuildOverflowMenuStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildOverflowMenuStore")
local GetCreatorAgentResumeStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetCreatorAgentResumeStore")
local promptChipsStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildPromptChipsStore/promptChipsStatus")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildChatPage/BuildChatPageView")
local FFlagBuildExperienceAnswerForm = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAnswerForm")
local FFlagBuildEnableFTUXChips = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildEnableFTUXChips")
local FFlagBuildExperienceFTUXChipSendGuidance = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipSendGuidance")

local FFlagBuildExperienceFTUXChipConversationIdTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipConversationIdTelemetry")

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipExhaustedTelemetry")
local FFlagBuildFTUXChipInfiniteScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildFTUXChipInfiniteScroll")
local useCreatorCreditChatUpsellViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildChatPage/useCreatorCreditChatUpsellViewModel")
local fFlagBuildExperienceLibrary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagBuildExperienceLibrary
local fFlagBuildExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagBuildExperienceAnalytics
local FFlagBuildExperienceUnreadService = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceUnreadService")
local fFlagBuildAdsFundedNotCreatedError = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagBuildAdsFundedNotCreatedError
local FFlagBuildAdUpsell = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildAdUpsell")
local FFlagBuildExperienceAdsAndRobuxTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAdsAndRobuxTelemetry")
local FFlagBuildAgentAdCampaignCard = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildAgentAdCampaignCard")

local v5 = if FFlagBuildAgentAdCampaignCard then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildChatPage/useAgentAdCampaignChatViewModel") else nil

local FFlagEnableBuildAdPromotion = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagEnableBuildAdPromotion")

local v6 = if FFlagBuildAdUpsell then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetAdUpsellEventStore") else nil

local v7 = if FFlagBuildAdUpsell or FFlagEnableBuildAdPromotion then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/GameConfigurationLabels") else nil

local v8 = if FFlagBuildAdUpsell then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildChatPage/useAdUpsellChatViewModel") else nil

local FFlagBuildCheckGamePermissions = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildCheckGamePermissions")
local useGamePermissions = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/useGamePermissions")

local FFlagBuildExperiencePlaytestCardPublishCta = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePlaytestCardPublishCta")
local FFlagBuildExperienceManageDevProduct = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceManageDevProduct")
local FFlagBuildInspirationTab = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildInspirationTab")
local engineFeature = game:GetEngineFeature("BuildAppStorageKey")

local v9 = if engineFeature then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Storage/BuildAppStorage") else nil

local default = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/LinkingProtocol").LinkingProtocol.default
local permissionsProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/PermissionsProtocol").PermissionsProtocol
local useTokens = Foundation.Hooks.useTokens

local messageId = MessageBusService:GetMessageId("Realtime", "appResume")

local v10 = { groups = {}, allComplete = false }

local v11 = {
	"1 of 4: What type of game do you want to create",
	"2 of 4: Pick a style",
	"3 of 4: Pick a location",
	"4 of 4: What do players do?",
	"Looks fun! Hit send"
}

local function neverGateSend(): boolean
	return false
end

local v12 = {
	adUpsellCards = {},
	adUpsellCongratsAnchorIndex = nil,
	adUpsellFreePromotionsRemaining = 0,
	isAdUpsellCreatePending = false,
	isAdCampaignSheetOpen = false,
	hasAdCampaignCreateError = false,
	adCampaignCreateErrorKind = nil,
	adCampaignAttemptedOption = nil,
	adCampaignDurationDays = nil,
	adCampaignEstimatedPriceRobux = nil,
	adCampaignOffers = nil,
	adCampaignRunStartTimeMs = nil,
	adCampaignRunEndTimeMs = nil,
	isAdCampaignCreatedToastVisible = false,
	onAdCampaignCreatedToastDismiss = function() end,
	onAdUpsellCreate = function() end,
	onAdUpsellDismiss = function() end,
	onAdUpsellImpression = function() end,
	onAdCampaignSheetClose = function() end,
	onAdCampaignSheetCreate = function() end
}

local v13 = {
	isSheetOpen = false,
	isCreatePending = false,
	hasCreateError = false,
	createErrorKind = nil,
	campaignOffers = nil,
	runStartTimeMs = nil,
	onOfferSelected = function() end,
	isCreateDisabled = function(): boolean
		return true
	end,
	getCardState = function(): nil
		return nil
	end,
	onSheetClose = function() end,
	onSheetCreate = function() end
}

local function getKeyboardTop()
	if not UserInputService.OnScreenKeyboardVisible then
		return 0
	end

	local guiInset = GuiService:GetGuiInset()
	return (math.max(0, UserInputService.OnScreenKeyboardPosition.Y - guiInset.Y))
end

local function useUniverseSummary(universeId)
	local universeConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore()
	local v14 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			if universeId == nil or universeId == 0 then
				return nil
			end

			return universeConfigurationStore.getAndFetchSummary(universeId).data(p2)
		end)
	end, { universeConfigurationStore, universeId })

	return SignalsReact.useSignalState(v14)
end

local function fetchCachedUniverseSummary(p2)
	local universeConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore()

	if universeConfigurationStore.getSummary(p2).data(false) ~= nil then
		universeConfigurationStore.fetchSummary(p2)
	end
end

local function getResolvedSessionId(messages, sessionId, universeId)
	if sessionId ~= nil and sessionId ~= "" then
		return sessionId
	end

	for i = #messages, 1, -1 do
		local item = messages[i]

		if
			item.kind == "assistant_turn"
			and item.sessionId ~= nil
			and (universeId == nil or item.universeId == universeId)
		then
			return item.sessionId
		end
	end

	return nil
end

local function getHydratedExperienceName(p2, p3)
	local name = if p3 ~= nil then p3.name else nil

	if typeof(name) == "string" and name ~= "" then
		return name
	end

	return p2
end

local function hasUserMessage(items): boolean
	for k, item in items do
		if item.kind == "user_message" then
			return true
		end
	end

	return false
end

local function usePromptChipViewModel(data, target, p2)
	local v14 = {}
	local v15 = false
	local function onPromptChipActivated() end
	local onChipExhausted = nil
	local v16 = data.setComposerText
	local v17 = data.setPrefilledComposerText
	local v18 = nil
	local v19 = false
	local v20 = neverGateSend

	if not (FFlagBuildEnableFTUXChips or FFlagBuildRequestPromptChipsOnEdit) then
		return {
			promptChips = v14,
			isPromptChipsLoading = false,
			onPromptChipActivated = onPromptChipActivated,
			onPromptChipExhausted = onChipExhausted,
			onComposerChanged = v16,
			onPrefilledComposerText = v17,
			guidanceText = v18,
			isSendGated = false,
			isSendGatedNow = v20
		}
	end

	local v21 = GetBuildPromptChipsStore()

	local v22 = FFlagBuildEnableFTUXChips
		and not p2
		and data.isHistoryHydrationComplete
		and not data.isHistoryLoading
		and #data.messages == 0
	local formatted = `{target.universeId or 0}:{target.placeId or 0}:{target.sessionId or "new"}`

	local v23 = if FFlagBuildExperienceFTUXChipConversationIdTelemetry then data.currentSessionId else target.sessionId
	local v25 = useBuildPromptChipRequests(v21, {
		isActive = v22,
		sessionKey = formatted,
		shouldRequestInitialChips = v22,
		telemetryGranularity = React.useMemo(function()
			return {
				universeId = target.universeId,
				placeId = target.placeId,
				conversationId = v23
			}
		end, { target.universeId or 0, target.placeId or 0, v23 or "" })
	})

	local ref = React.useRef(nil)
	local state, v26, state2, v27, v28, v29, v30, v31, v32

	if FFlagBuildExperienceFTUXChipSendGuidance then
		local setState
		state, setState = React.useState(0)
		v26 = setState
		local setState2
		state2, setState2 = React.useState(false)
		v27 = setState2
		v28 = React.useRef(false)
		v29 = React.useRef(0)
		v30 = React.useRef(false)
		v31 = React.useRef(0)
		v32 = React.useRef(0)
		React.useEffect(function()
			v29.current = 0
			v31.current = 0
			v32.current = 0
			v26(0)
			v27(false)
			v28.current = false
			ref.current = nil
		end, { formatted })
		v17 = React.useCallback(function(p3)
			if p3 ~= "" then
				v28.current = true
				v27(true)
			end

			data.setPrefilledComposerText(p3)
		end, { data.setPrefilledComposerText })
	else
		v30 = { current = false }
		v28 = { current = false }
		v29 = { current = 0 }

		v32 = { current = 0 }

		v27 = function(p3) end

		state = 0
		state2 = false
		v31 = { current = 0 }

		v26 = function(p3) end
	end

	if FFlagBuildEnableFTUXChips then
		local v33 = SignalsReact.useSignalState(v21.getChips)
		local v34 = SignalsReact.useSignalState(v21.getStatus)
		v14 = not v22 and {} or v33

		v15 = v22 and v34 == promptChipsStatus.PROMPT_CHIPS_STATUS.Loading
		onPromptChipActivated = React.useCallback(function(p3)
			local value = data.composerText:getValue()

			if FFlagBuildExperienceFTUXChipSendGuidance then
				v31.current += 1
			end

			local current = v31.current
			local current2 = v32.current
			v25.requestChipsForSelection(value, p3, function(current3)
				if (not FFlagBuildExperienceFTUXChipSendGuidance or current == v31.current) and data.composerText:getValue() == value then
					ref.current = current3
					data.setComposerText(current3)

					if FFlagBuildExperienceFTUXChipSendGuidance and current2 == v32.current and v22 and current3 ~= value then
						v29.current = math.min(v29.current + 1, 4)
						v26(v29.current)
					end
				end
			end)
		end, { data.composerText, data.setComposerText, v25, ref, v31, v32, v22 })

		if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then
			onChipExhausted = v25.onChipExhausted
		end
	end

	if
		FFlagBuildExperienceFTUXChipSendGuidance
		and v22
		and #data.composerImages == 0
		and #data.composerResourceAttachments == 0
		and (#v14 > 0 or v15)
	then
		local v33 = state == 0 and data.composerText:getValue() ~= ""

		if not (state2 or v33) then
			v18 = v11[state + 1]
		end

		v19 = not (state2 or v33) and state < 3
	end

	if FFlagBuildExperienceFTUXChipSendGuidance then
		v30.current = v19

		v20 = React.useCallback(function()
			return v30.current and not v28.current and v29.current < 3
		end, {})
	end

	if FFlagBuildRequestPromptChipsOnEdit or FFlagBuildExperienceFTUXChipSendGuidance then
		v16 = React.useCallback(function(p3)
			data.setComposerText(p3)

			if ref.current == p3 then
				ref.current = nil
				return
			end

			ref.current = nil

			if FFlagBuildExperienceFTUXChipSendGuidance then
				v32.current += 1
			end

			if FFlagBuildExperienceFTUXChipSendGuidance then
				v28.current = true
				v27(true)
			end

			if FFlagBuildRequestPromptChipsOnEdit then
				v25.requestChipsForEdit(p3)
			end
		end, { data.setComposerText, v25, ref, v22 })
	end

	return {
		promptChips = v14,
		isPromptChipsLoading = v15,
		onPromptChipActivated = onPromptChipActivated,
		onPromptChipExhausted = onChipExhausted,
		onComposerChanged = v16,
		onPrefilledComposerText = v17,
		guidanceText = v18,
		isSendGated = v19,
		isSendGatedNow = v20
	}
end

local function useChatOpen(target)
	local ref = React.useRef(nil)

	if target.chatOpenId ~= nil then
		ref.current = target.chatOpenId
	end

	local current = ref.current

	if current ~= nil then
		CreatorAgentChat.chatOpenTelemetry.open(current, target.universeId)

		if target.universeId ~= nil then
			CreatorAgentChat.chatOpenTelemetry.setUniverseId(current, target.universeId)
		end
	end

	React.useEffect(function()
		if current == nil then
			return nil
		end

		local v14 = current
		return function()
			CreatorAgentChat.chatOpenTelemetry.close(v14)
		end
	end, { current })
	return current
end

local function useChatOpenSessionLink(p2, target, currentSessionId)
	local ref = React.useRef(nil)
	local v14 = currentSessionId or target.sessionId

	if p2 ~= nil then
		CreatorAgentChat.chatOpenTelemetry.setSessionId(p2, v14)
	end

	React.useEffect(function()
		if p2 == nil or v14 == nil then
			return
		end

		local current = ref.current

		if current == nil or current.chatOpenId ~= p2 or current.sessionId ~= v14 then
			ref.current = { chatOpenId = p2, sessionId = v14 }
			sendBuildExperienceEvent("CHAT_SESSION_LINKED", {
				universeId = target.universeId,
				placeId = target.placeId,
				conversationId = v14,
				chatOpenId = p2
			})
		end
	end, { p2, v14 })
end

local function useAdCampaignCreatedToastView(universeId, p2, callback)
	local v14 = React.useCallback(function()
		sendBuildExperienceEvent("AD_CAMPAIGN_VIEW_CLICK", {
			universeId = universeId,
			conversationId = p2
		}, {
			context = "success_toast",
			isInExperience = game.GameId == 0 and "false" or "true"
		})

		if callback ~= nil then
			callback()
		end
	end, { universeId, p2, callback })

	if callback == nil then
		return nil
	end

	return v14
end

local function useCreatorCreditUpsell(data, data2, p2, state, callback, p3)
	local currentSessionId = data2.currentSessionId or data.target.sessionId
	local isFocusedForCardTelemetry = data.isFocusedForCardTelemetry ~= false
	local v14

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v14 = React.useMemo(function()
			return {
				context = "chat_card",
				granularity = {
					universeId = data.target.universeId,
					placeId = data.target.placeId,
					conversationId = currentSessionId,
					chatOpenId = p3
				},
				isSurfaceVisible = isFocusedForCardTelemetry
			}
		end, {
			data.target.universeId,
			data.target.placeId,
			currentSessionId,
			p3,
			isFocusedForCardTelemetry
		})
	end

	local v15

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v15 = React.useCallback(function()
			if callback ~= nil then
				callback("chat_card")
			end
		end, { callback })
	end

	local v17 = {
		namedTier = FFlagBuildExperienceModelPicker and p2 and p2.selectedId == "advanced" and not (p2.internalTesting and p2.internalTesting.isSelected) and "advanced" or nil,
		onOpenCreatorCreditPage = 0,
		outOfCreditsPromptFailureCount = 0,
		outOfCreditsPromptFailureReason = 0,
		isAssistantResponding = 0,
		telemetry = 0
	}

	if v15 == nil or callback == nil then
		v15 = callback
	end

	v17.onOpenCreatorCreditPage = v15
	local count

	if FFlagBuildExperienceModelPicker then
		if data2.fundingFailure then
			count = data2.fundingFailure.count
		end
	else
		count = state.count
	end

	v17.outOfCreditsPromptFailureCount = count
	local reason

	if FFlagBuildExperienceModelPicker then
		if data2.fundingFailure then
			reason = data2.fundingFailure.reason
		end
	else
		reason = state.reason
	end

	v17.outOfCreditsPromptFailureReason = reason

	v17.isAssistantResponding = data2.isAssistantResponding
	v17.telemetry = v14
	return useCreatorCreditChatUpsellViewModel(v17)
end

local function useChatPromptDraft(data, p2, p3)
	if FFlagBuildExperienceMonetizationNativeUI then
		local universeId = data.target.universeId
		local sessionId = data.target.sessionId
		local onPrefilledComposerText = p3.onPrefilledComposerText
		local sendMessage = p2.sendMessage
		local isFocused = data.isFocused ~= false

		if not FFlagBuildExperienceDeveloperProductContext then
			p2 = nil
		end

		useBuildPromptDraft(universeId, sessionId, onPrefilledComposerText, sendMessage, isFocused, p2)
	elseif FFlagBuildExperienceManageDevProduct or FFlagBuildInspirationTab then
		local universeId = data.target.universeId
		local sessionId = data.target.sessionId
		local onPrefilledComposerText = p3.onPrefilledComposerText
		local sendMessage = p2.sendMessage

		if not FFlagBuildExperienceDeveloperProductContext then
			p2 = nil
		end

		useBuildPromptDraft(universeId, sessionId, onPrefilledComposerText, sendMessage, nil, p2)
	end
end

local function useBuildChatPageViewModel(data)
	local v14 = useTokens()
	local v15 = useUniverseSummary(data.target.universeId)
	local v16 = GetBuildOverflowMenuStore()
	local v17 = GetCreatorAgentResumeStore()
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(false)

	local state3, setState3 = React.useState(nil)
	local state4, setState4 = React.useState(function()
		return engineFeature and v9.isPushNotificationsUpsellDismissedPermanently()
	end)

	local state5, setState5 = React.useState(false)
	local state6, setState6 = React.useState(false)
	local state7, setState7 = React.useState(function()
		return engineFeature and v9.wasPushNotificationsUpsellShownToday()
	end)

	local state8, setState8 = React.useState(false)
	local ref = React.useRef(false)

	local useState = React.useState
	local v18

	if UserInputService.OnScreenKeyboardVisible then
		local guiInset = GuiService:GetGuiInset()
		v18 = math.max(0, UserInputService.OnScreenKeyboardPosition.Y - guiInset.Y)
	else
		v18 = 0
	end

	local state9, setState9 = useState(v18)
	local state10, setState10 = React.useState(0)

	local v19 = React.useCallback(function()
		return permissionsProtocol.default:hasPermissions({ permissionsProtocol.Permissions.POST_NOTIFICATIONS }):andThen(
			function(p2)
				if ref.current then
					setState3(p2.status)

					if p2.status == permissionsProtocol.Status.AUTHORIZED then
						setState6(false)
					end
				end
			end,
			function() end
		)
	end, {})

	React.useEffect(function()
		ref.current = true
		v19()

		local connection = MessageBusService:Subscribe(messageId, v19, false, true)
		return function()
			ref.current = false
			connection:Disconnect()
		end
	end, { v19 })

	local v20 = React.useCallback(function()
		if state5 then
			return
		end

		setState5(true)
		permissionsProtocol.default:requestPermissions({ permissionsProtocol.Permissions.POST_NOTIFICATIONS }):andThen(
			function(p2)
				if not ref.current then
					return
				end

				setState3(p2.status)

				if p2.status == permissionsProtocol.Status.DENIED then
					setState6(true)
				end

				setState5(false)
			end,
			function()
				if ref.current then
					setState5(false)
				end
			end
		)
	end, { state5 })

	local v21 = React.useCallback(function()
		default:switchToSettingsApp():catch(function() end)
	end, {})

	local v22 = React.useCallback(function()
		if engineFeature then
			v9.markPushNotificationsUpsellDismissedPermanently()
		end

		setState4(true)
	end, {})

	local v23 = React.useCallback(function()
		local v25

		if UserInputService.OnScreenKeyboardVisible then
			local guiInset = GuiService:GetGuiInset()
			v25 = math.max(0, UserInputService.OnScreenKeyboardPosition.Y - guiInset.Y)
		else
			v25 = 0
		end

		setState9(v25)
	end, {})

	React.useEffect(function()
		v23()
		local onScreenKeyboardVisibleChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(v23)
		local onScreenKeyboardSizeChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(v23)
		local onScreenKeyboardPositionChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition"):Connect(v23)
		return function()
			onScreenKeyboardVisibleChangedConnection:Disconnect()
			onScreenKeyboardSizeChangedConnection:Disconnect()
			onScreenKeyboardPositionChangedConnection:Disconnect()
		end
	end, { v23 })

	local v24 = React.useCallback(function(p2)
		setState10(p2.AbsolutePosition.Y + p2.AbsoluteSize.Y)
	end, {})

	local v25 = React.useCallback(function(p2)
		local y = p2.AbsoluteWindowSize.Y
		setState2(y > 0 and y < p2.AbsoluteCanvasSize.Y)
	end, {})

	local v26 = (state9 <= 0 or state10 <= 0) and 0 or math.max(0, state10 - state9)
	local isNewGameTarget = data.target.isNewGameTarget == true
	local v27, v28, v29, v30, v31, v32

	if FFlagBuildCheckGamePermissions then
		v27, v28 = useGamePermissions({
			universeId = data.target.universeId,
			isNewGame = isNewGameTarget
		})

		v29 = not v27.canEditOnBuild

		v30 = not v27.canEdit
		v31 = not v27.canEdit
		v32 = not v27.canAdvertise
	else
		v29 = false
		v31 = false
		v32 = false
		v28 = false
		v30 = false
	end

	local v33 = if FFlagBuildExperienceChatOpenId then useChatOpen(data.target) else nil

	local function fn()
		local v34 = {
			universeId = data.target.universeId,
			placeId = data.target.placeId,
			sessionId = data.target.sessionId,
			experienceName = 0,
			isNewGameTarget = 0,
			modelSelectionDraftId = 0,
			creatorName = 0,
			gameIcon = 0,
			chatOpenId = 0
		}
		local v35 = data.target.experienceName
		local v36 = v15
		local name = if v36 ~= nil then v36.name else nil

		if typeof(name) == "string" and name ~= "" then
			v35 = name
		end

		v34.experienceName = v35
		v34.isNewGameTarget = data.target.isNewGameTarget

		local v37 = if FFlagBuildExperienceModelPicker then data.target.modelSelectionDraftId else nil
		v34.modelSelectionDraftId = v37

		v34.creatorName = data.target.creatorName
		v34.gameIcon = data.target.gameIcon
		v34.chatOpenId = if FFlagBuildExperienceChatOpenId then v33 else nil
		return v34
	end

	local v36 = React.useMemo(fn, {
		data.target.universeId,
		data.target.placeId,
		data.target.sessionId,
		data.target.experienceName,
		data.target.isNewGameTarget,
		data.target.modelSelectionDraftId,
		data.target.creatorName,
		data.target.gameIcon,
		v15,
		if FFlagBuildExperienceChatOpenId then v33 else nil
	})

	local useCallback = React.useCallback
	local function fn2(data2)
		if FFlagBuildExperienceModelPicker and v36.modelSelectionDraftId ~= nil then
			GetBuildModelSelectionStore(false).promoteDraft(v36.modelSelectionDraftId, data2.universeId)
		end

		if FFlagBuildExperienceChatOpenId and v36.chatOpenId ~= nil then
			CreatorAgentChat.chatOpenTelemetry.setUniverseId(v36.chatOpenId, data2.universeId)
		end

		if data.onNavigateToResolvedTarget ~= nil then
			local onNavigateToResolvedTarget = data.onNavigateToResolvedTarget
			local v37 = {
				universeId = data2.universeId,
				placeId = data2.placeId,
				sessionId = data2.sessionId,
				experienceName = v36.experienceName,
				isNewGameTarget = v36.isNewGameTarget,
				modelSelectionDraftId = 0,
				creatorName = 0,
				gameIcon = 0,
				chatOpenId = 0
			}

			local v38 = if FFlagBuildExperienceModelPicker then v36.modelSelectionDraftId else nil
			v37.modelSelectionDraftId = v38

			v37.creatorName = v36.creatorName
			v37.gameIcon = v36.gameIcon

			local v39 = if FFlagBuildExperienceChatOpenId then v36.chatOpenId else nil
			v37.chatOpenId = v39
			onNavigateToResolvedTarget(v37)
		end
	end

	local v37

	if FFlagBuildExperienceModelPicker then
		v37 = { data.onNavigateToResolvedTarget, v36 }
	else
		v37 = { nil, nil, nil, nil, nil, nil }
		local onNavigateToResolvedTarget = data.onNavigateToResolvedTarget
		local experienceName2 = v36.experienceName
		local isNewGameTarget3 = v36.isNewGameTarget
		local creatorName2 = v36.creatorName
		local gameIcon2 = v36.gameIcon
		local v38 = if FFlagBuildExperienceChatOpenId then v36.chatOpenId else nil
		v37[1], v37[2], v37[3], v37[4], v37[5], v37[6] = onNavigateToResolvedTarget, experienceName2, isNewGameTarget3, creatorName2, gameIcon2, v38
	end

	local v38 = useCallback(fn2, v37)

	local state11, setState11 = React.useState({ count = 0, reason = nil })

	local v39 = React.useCallback(function(p2, p3)
		if p2 == CreatorAgentChat.ErrorCodes.OutOfCredits then
			setState11(function(p4)
				return {
					count = p4.count + 1,
					reason = p3
				}
			end)
		end
	end, {})
	local v40 = if FFlagBuildAdUpsell then v6(false) else nil
	local v41

	if FFlagBuildAdUpsell then
		v41 = React.useCallback(function(p2)
			if v40 ~= nil then
				v40.reportAssistantTurnCompleted(p2)
			end
		end, { v40 })
	end

	local v43 = {
		universeId = data.target.universeId,
		placeId = data.target.placeId,
		sessionId = data.target.sessionId,
		autoFocusComposer = isNewGameTarget,
		createUniverseOnFirstPrompt = isNewGameTarget,
		modelSelectionDraftId = 0,
		onProjectResolved = 0,
		onPromptFailure = 0,
		trackAdUpsellTurns = 0,
		onAssistantTurnCompleted = 0,
		sendMessageWhen = 0
	}

	local v44 = if FFlagBuildExperienceModelPicker then v36.modelSelectionDraftId else nil
	v43.modelSelectionDraftId = v44
	v43.onProjectResolved = v38

	if FFlagBuildExperienceModelPicker then
		v39 = nil
	end

	v43.onPromptFailure = v39
	v43.trackAdUpsellTurns = FFlagBuildAdUpsell
	v43.onAssistantTurnCompleted = v41
	v43.sendMessageWhen = not v29
	local v45 = useChatSessionCore(v43)

	if FFlagBuildExperienceChatOpenId then
		useChatOpenSessionLink(v33, data.target, v45.currentSessionId)
	end

	local v46 = #v45.messages == 0
	local v47 = usePromptChipViewModel(v45, data.target, v29)
	local promptChips = v47.promptChips
	local isPromptChipsLoading = v47.isPromptChipsLoading
	local onPromptChipActivated = v47.onPromptChipActivated
	local onPromptChipExhausted = v47.onPromptChipExhausted
	local onComposerChanged = v47.onComposerChanged
	local isSendGated = v47.isSendGated
	local v48 = v45.sendMessage

	if FFlagBuildExperienceFTUXChipSendGuidance then
		v48 = React.useCallback(function()
			if v47.isSendGatedNow() then
				return false
			end

			return v45.sendMessage()
		end, { v47.isSendGatedNow, v45.sendMessage })
	end

	local v49

	if FFlagBuildExperienceModelPicker then
		v49 = useBuildModelSelection(
			data.target.universeId,
			data.target.modelSelectionDraftId,
			data.modelPicker,
			v45.modelSessionModels,
			v45.hasPreparedModelSession,
			v45.internalTesting
		)
	end

	if fFlagBuildExperienceAnalytics then
		local ref2 = React.useRef(false)

		React.useEffect(function()
			local initialPrompt = data.initialPrompt

			if ref2.current or initialPrompt == nil or initialPrompt == "" then
				return
			end

			v45.setComposerText(initialPrompt)

			if v45.sendMessage() then
				ref2.current = true
			end
		end, { data.initialPrompt, v45.sendMessage, v45.setComposerText })
	end

	useChatPromptDraft(data, v45, v47)
	local v50 = useChatPlaytestFooter(v45, "BuildChatPlaytestCta")
	local subagentTaskState = v45.subagentTaskState
	local v51 = not (subagentTaskState == nil) and #subagentTaskState.groups > 0
	local flag = true
	local v52

	for k, message in v45.messages do
		if message.kind == "user_message" then
			v52 = true
			flag = false
			break
		end
	end

	if flag then
		v52 = false
	end

	local v53 = state3 == permissionsProtocol.Status.DENIED and (not state4 and (not state7 or state8))

	local ref2 = React.useRef(false)

	React.useEffect(function()
		if not engineFeature then
			return function() end
		end

		local isAssistantResponding = v53 and v52 and v45.isAssistantResponding

		if isAssistantResponding and not state8 then
			setState8(true)
			setState7(true)
			v9.markPushNotificationsUpsellShown()
		elseif not isAssistantResponding and state8 then
			setState8(false)
		end

		return function() end
	end, { v53, v52, v45.isAssistantResponding, state7, state8 })

	React.useEffect(function()
		local universeId2 = data.target.universeId
		local v54 = ref2.current and not v45.isAssistantResponding
		ref2.current = v45.isAssistantResponding

		if not v54 or universeId2 == nil or universeId2 == 0 then
			return function() end
		end

		if FFlagBuildAdUpsell then
			task.defer(function()
				if ref.current then
					local v55 = universeId2
					local universeConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore()

					if universeConfigurationStore.getSummary(v55).data(false) ~= nil then
						universeConfigurationStore.fetchSummary(v55)
					end
				end
			end)
		else
			local universeConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore()

			if universeConfigurationStore.getSummary(universeId2).data(false) ~= nil then
				universeConfigurationStore.fetchSummary(universeId2)
			end
		end

		return function() end
	end, { data.target.universeId, v45.isAssistantResponding })

	local useEffect = React.useEffect
	local function fn3()
		if FFlagBuildExperienceMonetizationNativeUI and data.isFocused == false then
			return
		end

		v17.setActiveTarget({
			universeId = data.target.universeId,
			sessionId = data.target.sessionId
		})

		return function()
			v17.setActiveTarget(nil)
		end
	end

	local v54 = if FFlagBuildExperienceMonetizationNativeUI then {
		v17,
		data.target.universeId or false,
		data.target.sessionId or false,
		data.isFocused ~= false
	} else { v17, data.target.universeId, data.target.sessionId }
	useEffect(fn3, v54)

	local v55 = React.useCallback(function()
		if v45.textBoxRef.current then
			v45.textBoxRef.current.releaseFocus()
		end
	end, { v45.textBoxRef })

	local v56 = React.useCallback(function(p2)
		v55()

		if data.onOpenCreatorCreditPage ~= nil then
			if FFlagBuildExperienceAdsAndRobuxTelemetry and p2 ~= nil then
				data.onOpenCreatorCreditPage(p2)
			else
				data.onOpenCreatorCreditPage()
			end
		end
	end, { v55, data.onOpenCreatorCreditPage })

	if data.onOpenCreatorCreditPage == nil then
		v56 = nil
	end

	local v57

	if FFlagEnableBuildAdPromotion then
		v57 = React.useCallback(function()
			v55()

			if data.onOpenGetUsersPage ~= nil then
				data.onOpenGetUsersPage()
			end
		end, { v55, data.onOpenGetUsersPage })
	end

	if data.onOpenGetUsersPage == nil then
		v57 = nil
	end

	local v58 = useCreatorCreditUpsell(data, v45, v49, state11, v56, v33)

	local v59 = (FFlagBuildAdUpsell or FFlagEnableBuildAdPromotion) and v7.getAudience(v15) == UniverseConfiguration.PrivacyType.Public
	local v60

	if FFlagBuildAdUpsell or fFlagBuildExperienceLibrary then
		v60 = getResolvedSessionId(v45.messages, data.target.sessionId, data.target.universeId)
	else
		v60 = nil
	end

	local v61

	if FFlagBuildAdUpsell then
		v61 = v8({
			messages = v45.messages,
			isHistoryExhausted = v45.isHistoryExhausted,
			sessionId = v60,
			isPublic = v59,
			isPageVisible = data.isFocused ~= false,
			universeId = data.target.universeId
		})
	else
		v61 = v12
	end

	local v62 = if FFlagBuildExperienceAdsAndRobuxTelemetry then useAdCampaignCreatedToastView(data.target.universeId, v60, v57) else nil
	local v63

	if FFlagBuildAgentAdCampaignCard then
		v63 = v5({
			universeId = data.target.universeId,
			sessionId = v60,
			isPageVisible = data.isFocused ~= false
		})
	else
		v63 = v13
	end

	if FFlagBuildExperienceUnreadService then
		local unreadStore = CreatorAgentChat.getUnreadStore(false)
		React.useEffect(function()
			local universeId2 = data.target.universeId

			if data.isFocused == false or universeId2 == nil or universeId2 <= 0 then
				return nil
			end

			return function()
				unreadStore.acknowledge({
					kind = "game",
					universeId = tostring(universeId2)
				})
			end
		end, { unreadStore, data.isFocused ~= false, data.target.universeId or false })
	end

	local v64 = React.useCallback(function()
		v55()
		data.onClose()
	end, { v55, data.onClose })

	local v65 = React.useCallback(function(data2)
		if data2.type == "openPage" then
			v55()

			if data.onOpenConfigurationPage then
				local onOpenConfigurationPage = data.onOpenConfigurationPage
				local page = data2.page
				local v66 = if FFlagBuildPublishSheetReturnOnBack then data2.onReturn else nil
				onOpenConfigurationPage(page, v66)
			end
		elseif data2.type == "openInvitePicker" then
			v55()

			if data.onOpenInvitePicker then
				data.onOpenInvitePicker()
			end
		elseif data2.type == "openInviteManagement" then
			v55()

			if data.onOpenInviteManagement then
				data.onOpenInviteManagement()
			end
		end
	end, {
		v55,
		data.onOpenConfigurationPage,
		data.onOpenInvitePicker,
		data.onOpenInviteManagement
	})
	local v66

	if FFlagBuildExperiencePlaytestCardPublishCta then
		v66 = React.useCallback(function()
			if FFlagBuildExperienceClickEventIds then
				sendBuildExperienceEvent("PUBLISH_CLICK", {
					universeId = data.target.universeId,
					placeId = v45.playtestPlaceId,
					conversationId = v45.currentSessionId or data.target.sessionId
				}, { context = "chat_widget" })
			end

			v65({ type = "openPage", page = "publish" })
		end, {
			v65,
			v45.playtestPlaceId,
			v45.currentSessionId,
			data.target.universeId,
			data.target.sessionId
		})
	end

	local v67 = React.useCallback(function()
		v55()

		if data.onOpenLibrary ~= nil then
			data.onOpenLibrary(v60)
		end
	end, { v55, data.onOpenLibrary, v60 })

	local v68 = React.useCallback(function()
		local v71 = {
			universeId = data.target.universeId,
			placeId = v45.playtestPlaceId,
			conversationId = 0
		}

		local v72 = if FFlagBuildExperienceClickEventIds then v45.currentSessionId or data.target.sessionId else nil
		v71.conversationId = v72
		sendBuildExperienceEvent("PLAYTEST_CLICK", v71, { context = "app_header" })

		if v45.launchPlaytest then
			v45.launchPlaytest("BuildChatPage")
		end
	end, {
		v45.launchPlaytest,
		v45.playtestPlaceId,
		v45.currentSessionId,
		data.target.universeId,
		data.target.sessionId
	})

	local v69 = React.useCallback(function()
		v55()
		data.onOpenAgentsPage(subagentTaskState or v10)
	end, { v55, data.onOpenAgentsPage, subagentTaskState })

	local v70 = React.useCallback(function(p2)
		v55()
		setState(p2)
	end, { v55 })

	local v71 = {}
	v71.target = v36
	v71.agentSpecVersion = v45.agentSpecVersion
	v71.setAgentSpecVersion = v45.setAgentSpecVersion
	v71.keyboardOverlap = v26
	v71.onPageMetricsChanged = v24
	v71.selectedChipGroupName = state
	v71.onChipActivated = v70

	function v71.onChipBottomSheetClose()
		setState(nil)
	end

	v71.onClose = v64
	v71.onOpenLibrary = v67
	v71.isLibraryDisabled = fFlagBuildExperienceLibrary and (data.target.universeId == nil or v30)
	v71.onOverflowMenuAction = v65
	v71.onPlayActivated = v68
	v71.onOpenAgentsPage = v69
	v71.onOpenCreatorCreditPage = v56
	v71.onOpenGetUsersPage = v57
	v71.onAdCampaignCreatedToastView = v62
	v71.isUniversePublic = v59
	v71.buildOverflowMenuStore = v16
	v71.messages = v45.messages
	v71.localToolActions = v45.localToolActions
	local v72 = if FFlagBuildExperienceAnswerForm then v45.answerForm else nil
	v71.answerForm = v72
	local v73 = if FFlagBuildExperienceAnswerForm then v45.submitAnswerText else nil
	v71.onSubmitAnswerText = v73
	v71.clockBinding = v45.clockBinding
	v71.onPlaytest = v50.onPlaytest

	if data.onOpenConfigurationPage == nil then
		v66 = nil
	end

	v71.onPublish = v66
	v71.isPlaytestLoading = v50.isPlaytestLoading
	v71.isPlaytestDisabled = v31
	local v74 = if engineFeature then state8 and v53 else v53
	v71.showPushNotificationsUpsell = v74

	v71.isPushNotificationsRequestPending = state5
	v71.shouldOpenPushNotificationsSettings = state6
	v71.onNotifyMe = v20
	v71.onOpenPushNotificationsSettings = v21
	v71.onNotNow = v22
	v71.showBuyMoreRobuxCard = v58.showBuyMoreRobuxCard
	v71.buyMoreRobuxCardTitle = v58.buyMoreRobuxCardTitle
	v71.buyMoreRobuxCardDescription = v58.buyMoreRobuxCardDescription
	v71.buyMoreRobuxCardPrimaryActionText = v58.buyMoreRobuxCardPrimaryActionText
	v71.onBuyMoreRobuxCardPrimaryAction = v58.onBuyMoreRobuxCardPrimaryAction
	v71.buyMoreRobuxCardSecondaryActionText = v58.buyMoreRobuxCardSecondaryActionText
	v71.onBuyMoreRobuxCardSecondaryAction = v58.onBuyMoreRobuxCardSecondaryAction
	v71.adUpsellCards = v61.adUpsellCards
	v71.adUpsellCongratsAnchorIndex = v61.adUpsellCongratsAnchorIndex
	v71.adUpsellFreePromotionsRemaining = v61.adUpsellFreePromotionsRemaining
	v71.isAdUpsellCreatePending = v61.isAdUpsellCreatePending
	v71.isAdUpsellCreateDisabled = v32
	v71.isAdCampaignSheetOpen = v61.isAdCampaignSheetOpen
	v71.hasAdCampaignCreateError = v61.hasAdCampaignCreateError
	v71.adCampaignCreateErrorKind = v61.adCampaignCreateErrorKind

	local v75 = if fFlagBuildAdsFundedNotCreatedError then v61.adCampaignAttemptedOption else nil
	v71.adCampaignAttemptedOption = v75

	v71.adCampaignDurationDays = v61.adCampaignDurationDays
	v71.adCampaignEstimatedPriceRobux = v61.adCampaignEstimatedPriceRobux
	v71.adCampaignOffers = v61.adCampaignOffers
	v71.adCampaignRunStartTimeMs = v61.adCampaignRunStartTimeMs
	v71.adCampaignRunEndTimeMs = v61.adCampaignRunEndTimeMs
	v71.isAdCampaignCreatedToastVisible = v61.isAdCampaignCreatedToastVisible
	v71.onAdCampaignCreatedToastDismiss = v61.onAdCampaignCreatedToastDismiss
	v71.onAdUpsellCreate = v61.onAdUpsellCreate
	v71.onAdUpsellDismiss = v61.onAdUpsellDismiss
	v71.onAdUpsellImpression = v61.onAdUpsellImpression
	v71.onAdCampaignSheetClose = v61.onAdCampaignSheetClose
	v71.onAdCampaignSheetCreate = v61.onAdCampaignSheetCreate
	v71.isAgentAdCampaignSheetOpen = v63.isSheetOpen
	v71.isAgentAdCampaignCreatePending = v63.isCreatePending
	v71.hasAgentAdCampaignCreateError = v63.hasCreateError
	v71.agentAdCampaignCreateErrorKind = v63.createErrorKind
	v71.agentAdCampaignOffers = v63.campaignOffers
	v71.agentAdCampaignRunStartTimeMs = v63.runStartTimeMs
	v71.onAgentAdCampaignOfferSelected = v63.onOfferSelected
	v71.getAgentAdCampaignCardState = v63.getCardState

	local v76 = if v32 then v13.isCreateDisabled else v63.isCreateDisabled
	v71.isAgentAdCampaignCreateDisabled = v76

	v71.agentAdCampaignAttemptedOption = v63.attemptedOption

	if v32 then
		v57 = nil
	end

	v71.onAgentAdCampaignActive = v57
	v71.onAgentAdCampaignSheetClose = v63.onSheetClose
	v71.onAgentAdCampaignSheetCreate = v63.onSheetCreate
	v71.isAdUpsellVisible = data.isFocused ~= false
	v71.isChatEmpty = v46
	v71.isHistoryLoading = v45.isHistoryLoading or v28
	v71.isNewGameTarget = isNewGameTarget
	v71.hasPublishedTurn = v45.hasPublishedTurn
	v71.hasPublishedVersion = v15 ~= nil and v15.isActive
	v71.hasTaskGroups = v51
	v71.taskState = subagentTaskState
	v71.scrollingFrameRef = v45.setScrollingFrame
	v71.anchorScrollToInstance = v45.anchorScrollToInstance
	v71.onChatViewportChanged = v25
	v71.isChatScrollable = state2
	v71.modelPicker = v49
	v71.composerText = v45.composerText
	v71.composerErrorText = v45.composerErrorText
	v71.onComposerChanged = onComposerChanged
	v71.ftuxGuidanceText = v47.guidanceText

	if not FFlagBuildExperienceFTUXChipSendGuidance then
		isSendGated = nil
	end

	v71.isFtuxSendGated = isSendGated
	v71.promptChips = promptChips
	v71.isPromptChipsLoading = isPromptChipsLoading
	v71.onPromptChipActivated = onPromptChipActivated
	v71.onPromptChipExhausted = onPromptChipExhausted
	v71.composerImages = v45.composerImages
	v71.onComposerImagesChanged = v45.setComposerImages
	v71.onRetryComposerImage = v45.retryComposerImage
	v71.composerResourceAttachments = v45.composerResourceAttachments

	local v78 = if FFlagBuildChatPasteAsAttachment then v45.addComposerResourceAttachment else nil
	v71.onAddComposerResourceAttachment = v78

	v71.onRemoveComposerResourceAttachment = v45.removeComposerResourceAttachmentAtIndex
	v71.isComposerSendBlocked = v45.isComposerSendBlocked
	v71.textBoxRef = v45.textBoxRef
	v71.isAssistantResponding = v45.isAssistantResponding
	v71.canStopAssistantResponse = v45.canStopAssistantResponse
	v71.canSendWhileResponding = v45.canSendWhileResponding
	v71.isChatReadOnly = v29
	v71.chatPermissions = v27
	v71.onSend = v48
	v71.onStop = v45.stopAssistantResponse
	v71.statusChipGap = v14.Gap.Small
	v71.paddingBottom = v14.Padding.Small + v26
	return v71
end

return useBuildChatPageViewModel
