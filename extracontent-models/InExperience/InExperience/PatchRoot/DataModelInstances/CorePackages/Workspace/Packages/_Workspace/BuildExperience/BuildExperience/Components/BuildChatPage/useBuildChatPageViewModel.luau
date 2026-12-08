local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local useBuildModelSelection = require(BuildExperience.Chat.useBuildModelSelection)
local GetBuildModelSelectionStore = require(BuildExperience.Stores.GetBuildModelSelectionStore)

local GuiService = game:GetService("GuiService")
local MessageBusService = game:GetService("MessageBusService")
local UserInputService = game:GetService("UserInputService")

local CreatorAgentChat = require(parent.DataHydration.CreatorAgentChat)
local UniverseConfiguration = require(parent.DataHydration.UniverseConfiguration)
local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

require(BuildExperience.Chat.chatTypes)
local useChatPlaytestFooter = require(BuildExperience.Chat.useChatPlaytestFooter)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)

local FFlagBuildExperienceDeveloperProductContext = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local FFlagBuildRequestPromptChipsOnEdit = require(BuildExperience.Flags.FFlagBuildRequestPromptChipsOnEdit)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local useBuildPromptChipRequests = require(BuildExperience.Chat.useBuildPromptChipRequests)
local useBuildPromptDraft = require(BuildExperience.Chat.useBuildPromptDraft)
local useChatSessionCore = require(BuildExperience.Chat.useChatSessionCore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

require(BuildExperience.Telemetry.getCreatorCreditUsageImpressionParameters)
local FFlagBuildExperienceChatOpenId = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperienceClickEventIds = require(BuildExperience.Flags.FFlagBuildExperienceClickEventIds)
local GetBuildPromptChipsStore = require(BuildExperience.Stores.GetBuildPromptChipsStore)
local GetBuildOverflowMenuStore = require(BuildExperience.Stores.GetBuildOverflowMenuStore)
local GetCreatorAgentResumeStore = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local promptChipsStatus = require(BuildExperience.Stores.GetBuildPromptChipsStore.promptChipsStatus)
require(script.Parent.BuildChatPageView)
local FFlagBuildExperienceAnswerForm = require(BuildExperience.Flags.FFlagBuildExperienceAnswerForm)
local FFlagBuildEnableFTUXChips = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local FFlagBuildExperienceFTUXChipSendGuidance = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)

local FFlagBuildExperienceFTUXChipConversationIdTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipConversationIdTelemetry)

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local useCreatorCreditChatUpsellViewModel = require(script.Parent.useCreatorCreditChatUpsellViewModel)
local SharedFlags = require(parent.SharedFlags)
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local SharedFlags2 = require(parent.SharedFlags)
local FFlagBuildExperienceAnalytics = SharedFlags2.FFlagBuildExperienceAnalytics
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local SharedFlags3 = require(parent.SharedFlags)
local FFlagBuildAdsFundedNotCreatedError = SharedFlags3.FFlagBuildAdsFundedNotCreatedError
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local useAgentAdCampaignChatViewModel

if FFlagBuildAgentAdCampaignCard then
	useAgentAdCampaignChatViewModel = require(script.Parent.useAgentAdCampaignChatViewModel)
else
	useAgentAdCampaignChatViewModel = nil
end

local FFlagEnableBuildAdPromotion = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local GetAdUpsellEventStore

if FFlagBuildAdUpsell then
	GetAdUpsellEventStore = require(BuildExperience.Stores.GetAdUpsellEventStore)
else
	GetAdUpsellEventStore = nil
end

local GameConfigurationLabels

if FFlagBuildAdUpsell or FFlagEnableBuildAdPromotion then
	GameConfigurationLabels = require(BuildExperience.utils.GameConfigurationLabels)
else
	GameConfigurationLabels = nil
end

local useAdUpsellChatViewModel

if FFlagBuildAdUpsell then
	useAdUpsellChatViewModel = require(script.Parent.useAdUpsellChatViewModel)
else
	useAdUpsellChatViewModel = nil
end

local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local useGamePermissions = require(BuildExperience.useGamePermissions)

local FFlagBuildExperiencePlaytestCardPublishCta = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local engineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorage

if engineFeature then
	BuildAppStorage = require(BuildExperience.Storage.BuildAppStorage)
else
	BuildAppStorage = nil
end

local LinkingProtocol = require(parent.LinkingProtocol)
local default = LinkingProtocol.LinkingProtocol.default
local PermissionsProtocol = require(parent.PermissionsProtocol)
local permissionsProtocol = PermissionsProtocol.PermissionsProtocol
local useTokens = Foundation.Hooks.useTokens

local messageId = MessageBusService:GetMessageId("Realtime", "appResume")

local v = { groups = {}, allComplete = false }

local v2 = {
	"1 of 4: What type of game do you want to create",
	"2 of 4: Pick a style",
	"3 of 4: Pick a location",
	"4 of 4: What do players do?",
	"Looks fun! Hit send"
}

local function neverGateSend(): boolean
	return false
end

local v3 = {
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

local v4 = {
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

local function getKeyboardTop() -- 2 equivalent calls inferred from this helper
	if not UserInputService.OnScreenKeyboardVisible then
		return 0
	end

	local guiInset = GuiService:GetGuiInset()
	return (math.max(0, UserInputService.OnScreenKeyboardPosition.Y - guiInset.Y))
end

local function useUniverseSummary(universeId: number?)
	local universeConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore()
	local v5 = React.useMemo(function()
		return Signals.createComputed(function(p)
			if universeId == nil or universeId == 0 then
				return nil
			end

			return universeConfigurationStore.getAndFetchSummary(universeId).data(p)
		end)
	end, { universeConfigurationStore, universeId })

	return SignalsReact.useSignalState(v5)
end

local function fetchCachedUniverseSummary(universeId: number) -- 2 equivalent calls inferred from this helper
	local universeConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore()

	if universeConfigurationStore.getSummary(universeId).data(false) ~= nil then
		universeConfigurationStore.fetchSummary(universeId)
	end
end

local function getResolvedSessionId(messages, sessionId: string?, universeId: number?)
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

local function getHydratedExperienceName(experienceName: string, p) -- 1 equivalent call inferred from this helper
	local name

	if p ~= nil then
		name = p.name
	end

	if typeof(name) == "string" and name ~= "" then
		return name
	end

	return experienceName
end

local function hasUserMessage(messages): boolean -- 1 equivalent call inferred from this helper
	for _, item in messages do
		if item.kind == "user_message" then
			return true
		end
	end

	return false
end

local function usePromptChipViewModel(data, target, flag: boolean)
	local promptChips = {}
	local isPromptChipsLoading = false
	local function onPromptChipActivated() end
	local onChipExhausted = nil
	local onComposerChanged = data.setComposerText
	local onPrefilledComposerText = data.setPrefilledComposerText
	local guidanceText = nil
	local v5 = false
	local isSendGatedNow = neverGateSend

	if not (FFlagBuildEnableFTUXChips or FFlagBuildRequestPromptChipsOnEdit) then
		return {
			promptChips = promptChips,
			isPromptChipsLoading = false,
			onPromptChipActivated = onPromptChipActivated,
			onPromptChipExhausted = onChipExhausted,
			onComposerChanged = onComposerChanged,
			onPrefilledComposerText = onPrefilledComposerText,
			guidanceText = guidanceText,
			isSendGated = false,
			isSendGatedNow = isSendGatedNow
		}
	end

	local buildPromptChipsStore = GetBuildPromptChipsStore()

	local v6 = FFlagBuildEnableFTUXChips
		and not flag
		and data.isHistoryHydrationComplete
		and not data.isHistoryLoading
		and #data.messages == 0
	local formatted = `{target.universeId or 0}:{target.placeId or 0}:{target.sessionId or "new"}`
	local conversationId

	if FFlagBuildExperienceFTUXChipConversationIdTelemetry then
		conversationId = data.currentSessionId
	else
		conversationId = target.sessionId
	end

	local v7 = useBuildPromptChipRequests(buildPromptChipsStore, {
		isActive = v6,
		sessionKey = formatted,
		shouldRequestInitialChips = v6,
		telemetryGranularity = React.useMemo(function()
			return {
				universeId = target.universeId,
				placeId = target.placeId,
				conversationId = conversationId
			}
		end, { target.universeId or 0, target.placeId or 0, conversationId or "" })
	})

	local ref = React.useRef(nil)
	local state, v8, state2, v9, v10, v11, v12, v13, v14

	if FFlagBuildExperienceFTUXChipSendGuidance then
		local setState
		state, setState = React.useState(0)
		v8 = setState
		local setState2
		state2, setState2 = React.useState(false)
		v9 = setState2
		v10 = React.useRef(false)
		v11 = React.useRef(0)
		v12 = React.useRef(false)
		v13 = React.useRef(0)
		v14 = React.useRef(0)
		React.useEffect(function()
			v11.current = 0
			v13.current = 0
			v14.current = 0
			v8(0)
			v9(false)
			v10.current = false
			ref.current = nil
		end, { formatted })
		onPrefilledComposerText = React.useCallback(function(p: string)
			if p ~= "" then
				v10.current = true
				v9(true)
			end

			data.setPrefilledComposerText(p)
		end, { data.setPrefilledComposerText })
	else
		v12 = { current = false }
		v10 = { current = false }
		v11 = { current = 0 }

		v14 = { current = 0 }

		v9 = function(_: boolean) end

		state = 0
		state2 = false
		v13 = { current = 0 }

		v8 = function(_: number) end
	end

	if FFlagBuildEnableFTUXChips then
		local v15 = SignalsReact.useSignalState(buildPromptChipsStore.getChips)
		local v16 = SignalsReact.useSignalState(buildPromptChipsStore.getStatus)
		promptChips = not v6 and {} or v15

		isPromptChipsLoading = v6 and v16 == promptChipsStatus.PROMPT_CHIPS_STATUS.Loading
		onPromptChipActivated = React.useCallback(function(p)
			local value = data.composerText:getValue()

			if FFlagBuildExperienceFTUXChipSendGuidance then
				v13.current += 1
			end

			local current = v13.current
			local current2 = v14.current
			v7.requestChipsForSelection(value, p, function(current3)
				if
					(not FFlagBuildExperienceFTUXChipSendGuidance or current == v13.current)
					and data.composerText:getValue() == value
				then
					ref.current = current3
					data.setComposerText(current3)

					if
						FFlagBuildExperienceFTUXChipSendGuidance
						and current2 == v14.current
						and v6
						and current3 ~= value
					then
						v11.current = math.min(v11.current + 1, 4)
						v8(v11.current)
					end
				end
			end)
		end, { data.composerText, data.setComposerText, v7, ref, v13, v14, v6 })

		if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then
			onChipExhausted = v7.onChipExhausted
		end
	end

	if
		FFlagBuildExperienceFTUXChipSendGuidance
		and v6
		and #data.composerImages == 0
		and #data.composerResourceAttachments == 0
		and (#promptChips > 0 or isPromptChipsLoading)
	then
		local v15

		if state == 0 then
			v15 = data.composerText:getValue() ~= ""
		else
			v15 = false
		end

		if not (state2 or v15) then
			guidanceText = v2[state + 1]
		end

		v5 = not (state2 or v15) and state < 3
	end

	if FFlagBuildExperienceFTUXChipSendGuidance then
		v12.current = v5

		isSendGatedNow = React.useCallback(function()
			return v12.current and not v10.current and v11.current < 3
		end, {})
	end

	if FFlagBuildRequestPromptChipsOnEdit or FFlagBuildExperienceFTUXChipSendGuidance then
		onComposerChanged = React.useCallback(function(p: string)
			data.setComposerText(p)

			if ref.current == p then
				ref.current = nil
				return
			end

			ref.current = nil

			if FFlagBuildExperienceFTUXChipSendGuidance then
				v14.current += 1
			end

			if FFlagBuildExperienceFTUXChipSendGuidance then
				v10.current = true
				v9(true)
			end

			if FFlagBuildRequestPromptChipsOnEdit then
				v7.requestChipsForEdit(p)
			end
		end, { data.setComposerText, v7, ref, v6 })
	end

	return {
		promptChips = promptChips,
		isPromptChipsLoading = isPromptChipsLoading,
		onPromptChipActivated = onPromptChipActivated,
		onPromptChipExhausted = onChipExhausted,
		onComposerChanged = onComposerChanged,
		onPrefilledComposerText = onPrefilledComposerText,
		guidanceText = guidanceText,
		isSendGated = v5,
		isSendGatedNow = isSendGatedNow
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

		local current2 = current
		return function()
			CreatorAgentChat.chatOpenTelemetry.close(current2)
		end
	end, { current })
	return current
end

local function useChatOpenSessionLink(chatOpenId: string?, target, currentSessionId: string?)
	local ref = React.useRef(nil)
	local v5 = currentSessionId or target.sessionId

	if chatOpenId ~= nil then
		CreatorAgentChat.chatOpenTelemetry.setSessionId(chatOpenId, v5)
	end

	React.useEffect(function()
		if chatOpenId == nil or v5 == nil then
			return
		end

		local current = ref.current

		if current == nil or current.chatOpenId ~= chatOpenId or current.sessionId ~= v5 then
			ref.current = { chatOpenId = chatOpenId, sessionId = v5 }
			sendBuildExperienceEvent("CHAT_SESSION_LINKED", {
				universeId = target.universeId,
				placeId = target.placeId,
				conversationId = v5,
				chatOpenId = chatOpenId
			})
		end
	end, { chatOpenId, v5 })
end

local function useAdCampaignCreatedToastView(universeId: number?, conversationId: string?, callback)
	local v5 = React.useCallback(function()
		sendBuildExperienceEvent(
			"AD_CAMPAIGN_VIEW_CLICK",
			{ universeId = universeId, conversationId = conversationId },
			{
				context = "success_toast",
				isInExperience = game.GameId == 0 and "false" or "true"
			}
		)

		if callback ~= nil then
			callback()
		end
	end, { universeId, conversationId, callback })
	return if callback ~= nil then v5 else nil
end

local function useCreatorCreditUpsell(data, data2, p, state, callback, chatOpenId: string?)
	local currentSessionId = data2.currentSessionId or data.target.sessionId
	local isFocusedForCardTelemetry = data.isFocusedForCardTelemetry ~= false
	local telemetry

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		telemetry = React.useMemo(function()
			return {
				context = "chat_card",
				granularity = {
					universeId = data.target.universeId,
					placeId = data.target.placeId,
					conversationId = currentSessionId,
					chatOpenId = chatOpenId
				},
				isSurfaceVisible = isFocusedForCardTelemetry
			}
		end, {
			data.target.universeId,
			data.target.placeId,
			currentSessionId,
			chatOpenId,
			isFocusedForCardTelemetry
		})
	end

	local onOpenCreatorCreditPage

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		onOpenCreatorCreditPage = React.useCallback(function()
			if callback ~= nil then
				callback("chat_card")
			end
		end, { callback })
	end

	local v5 = {
		namedTier = FFlagBuildExperienceModelPicker and p and p.selectedId == "advanced" and not (p.internalTesting and p.internalTesting.isSelected) and "advanced" or nil,
		onOpenCreatorCreditPage = 0,
		outOfCreditsPromptFailureCount = 0,
		outOfCreditsPromptFailureReason = 0,
		isAssistantResponding = 0,
		telemetry = 0
	}

	if onOpenCreatorCreditPage == nil or callback == nil then
		onOpenCreatorCreditPage = callback
	end

	v5.onOpenCreatorCreditPage = onOpenCreatorCreditPage
	local count

	if FFlagBuildExperienceModelPicker then
		if data2.fundingFailure then
			count = data2.fundingFailure.count
		end
	else
		count = state.count
	end

	v5.outOfCreditsPromptFailureCount = count
	local reason

	if FFlagBuildExperienceModelPicker then
		if data2.fundingFailure then
			reason = data2.fundingFailure.reason
		end
	else
		reason = state.reason
	end

	v5.outOfCreditsPromptFailureReason = reason

	v5.isAssistantResponding = data2.isAssistantResponding
	v5.telemetry = telemetry
	return useCreatorCreditChatUpsellViewModel(v5)
end

local function useChatPromptDraft(data, p, p2)
	if FFlagBuildExperienceMonetizationNativeUI then
		local universeId = data.target.universeId
		local sessionId = data.target.sessionId
		local onPrefilledComposerText = p2.onPrefilledComposerText
		local sendMessage = p.sendMessage
		local isFocused = data.isFocused ~= false

		if not FFlagBuildExperienceDeveloperProductContext then
			p = nil
		end

		useBuildPromptDraft(universeId, sessionId, onPrefilledComposerText, sendMessage, isFocused, p)
	elseif FFlagBuildExperienceManageDevProduct or FFlagBuildInspirationTab then
		local universeId = data.target.universeId
		local sessionId = data.target.sessionId
		local onPrefilledComposerText = p2.onPrefilledComposerText
		local sendMessage = p.sendMessage

		if not FFlagBuildExperienceDeveloperProductContext then
			p = nil
		end

		useBuildPromptDraft(universeId, sessionId, onPrefilledComposerText, sendMessage, nil, p)
	end
end

local function useBuildChatPageViewModel(data)
	local v5 = useTokens()
	local v6 = useUniverseSummary(data.target.universeId)
	local buildOverflowMenuStore = GetBuildOverflowMenuStore()
	local creatorAgentResumeStore = GetCreatorAgentResumeStore()
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(false)

	local state3, setState3 = React.useState(nil)
	local state4, setState4 = React.useState(function()
		return engineFeature and BuildAppStorage.isPushNotificationsUpsellDismissedPermanently()
	end)

	local state5, setState5 = React.useState(false)
	local state6, setState6 = React.useState(false)
	local state7, setState7 = React.useState(function()
		return engineFeature and BuildAppStorage.wasPushNotificationsUpsellShownToday()
	end)

	local state8, setState8 = React.useState(false)
	local ref = React.useRef(false)

	local state9, setState9 = React.useState(getKeyboardTop()) -- inferred equivalent call
	local state10, setState10 = React.useState(0)

	local v7 = React.useCallback(function()
		return permissionsProtocol.default:hasPermissions({ permissionsProtocol.Permissions.POST_NOTIFICATIONS }):andThen(
			function(p)
				if ref.current then
					setState3(p.status)

					if p.status == permissionsProtocol.Status.AUTHORIZED then
						setState6(false)
					end
				end
			end,
			function() end
		)
	end, {})

	React.useEffect(function()
		ref.current = true
		v7()

		local connection = MessageBusService:Subscribe(messageId, v7, false, true)
		return function()
			ref.current = false
			connection:Disconnect()
		end
	end, { v7 })

	local onNotifyMe = React.useCallback(function()
		if state5 then
			return
		end

		setState5(true)
		permissionsProtocol.default:requestPermissions({ permissionsProtocol.Permissions.POST_NOTIFICATIONS }):andThen(
			function(p)
				if not ref.current then
					return
				end

				setState3(p.status)

				if p.status == permissionsProtocol.Status.DENIED then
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

	local onOpenPushNotificationsSettings = React.useCallback(function()
		default:switchToSettingsApp():catch(function() end)
	end, {})

	local onNotNow = React.useCallback(function()
		if engineFeature then
			BuildAppStorage.markPushNotificationsUpsellDismissedPermanently()
		end

		setState4(true)
	end, {})

	local v8 = React.useCallback(function()
		setState9(getKeyboardTop()) -- inferred equivalent call
	end, {})

	React.useEffect(function()
		v8()
		local onScreenKeyboardVisibleChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(v8)
		local onScreenKeyboardSizeChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(v8)
		local onScreenKeyboardPositionChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition"):Connect(v8)
		return function()
			onScreenKeyboardVisibleChangedConnection:Disconnect()
			onScreenKeyboardSizeChangedConnection:Disconnect()
			onScreenKeyboardPositionChangedConnection:Disconnect()
		end
	end, { v8 })

	local onPageMetricsChanged = React.useCallback(function(p)
		setState10(p.AbsolutePosition.Y + p.AbsoluteSize.Y)
	end, {})

	local onChatViewportChanged = React.useCallback(function(p)
		local y = p.AbsoluteWindowSize.Y
		setState2(y > 0 and y < p.AbsoluteCanvasSize.Y)
	end, {})

	local keyboardOverlap = (state9 <= 0 or state10 <= 0) and 0 or math.max(0, state10 - state9)
	local isNewGameTarget = data.target.isNewGameTarget == true
	local chatPermissions, v9, isChatReadOnly, v10, isPlaytestDisabled, isAdUpsellCreateDisabled

	if FFlagBuildCheckGamePermissions then
		chatPermissions, v9 = useGamePermissions({
			universeId = data.target.universeId,
			isNewGame = isNewGameTarget
		})

		isChatReadOnly = not chatPermissions.canEditOnBuild

		v10 = not chatPermissions.canEdit
		isPlaytestDisabled = not chatPermissions.canEdit
		isAdUpsellCreateDisabled = not chatPermissions.canAdvertise
	else
		isChatReadOnly = false
		isPlaytestDisabled = false
		isAdUpsellCreateDisabled = false
		v9 = false
		v10 = false
	end

	local v11

	if FFlagBuildExperienceChatOpenId then
		v11 = useChatOpen(data.target)
	else
		v11 = nil
	end

	local useMemo = React.useMemo
	local function fn()
		local v12 = {
			universeId = data.target.universeId,
			placeId = data.target.placeId,
			sessionId = data.target.sessionId,
			experienceName = getHydratedExperienceName(data.target.experienceName, v6), -- inferred equivalent call
			isNewGameTarget = data.target.isNewGameTarget,
			modelSelectionDraftId = 0,
			creatorName = 0,
			gameIcon = 0,
			chatOpenId = 0
		}
		local modelSelectionDraftId

		if FFlagBuildExperienceModelPicker then
			modelSelectionDraftId = data.target.modelSelectionDraftId
		end

		v12.modelSelectionDraftId = modelSelectionDraftId

		v12.creatorName = data.target.creatorName
		v12.gameIcon = data.target.gameIcon
		local chatOpenId

		if FFlagBuildExperienceChatOpenId then
			chatOpenId = v11
		end

		v12.chatOpenId = chatOpenId
		return v12
	end

	local universeId = data.target.universeId
	local placeId = data.target.placeId
	local sessionId = data.target.sessionId
	local experienceName = data.target.experienceName
	local isNewGameTarget2 = data.target.isNewGameTarget
	local modelSelectionDraftId = data.target.modelSelectionDraftId
	local creatorName = data.target.creatorName
	local gameIcon = data.target.gameIcon
	local v12

	if FFlagBuildExperienceChatOpenId then
		v12 = v11
	end

	local target = useMemo(fn, {
		universeId,
		placeId,
		sessionId,
		experienceName,
		isNewGameTarget2,
		modelSelectionDraftId,
		creatorName,
		gameIcon,
		v6,
		v12
	})

	local useCallback = React.useCallback
	local function fn2(data2)
		if FFlagBuildExperienceModelPicker and target.modelSelectionDraftId ~= nil then
			GetBuildModelSelectionStore(false).promoteDraft(target.modelSelectionDraftId, data2.universeId)
		end

		if FFlagBuildExperienceChatOpenId and target.chatOpenId ~= nil then
			CreatorAgentChat.chatOpenTelemetry.setUniverseId(target.chatOpenId, data2.universeId)
		end

		if data.onNavigateToResolvedTarget ~= nil then
			local onNavigateToResolvedTarget = data.onNavigateToResolvedTarget
			local v13 = {
				universeId = data2.universeId,
				placeId = data2.placeId,
				sessionId = data2.sessionId,
				experienceName = target.experienceName,
				isNewGameTarget = target.isNewGameTarget,
				modelSelectionDraftId = 0,
				creatorName = 0,
				gameIcon = 0,
				chatOpenId = 0
			}
			local modelSelectionDraftId2

			if FFlagBuildExperienceModelPicker then
				modelSelectionDraftId2 = target.modelSelectionDraftId
			end

			v13.modelSelectionDraftId = modelSelectionDraftId2

			v13.creatorName = target.creatorName
			v13.gameIcon = target.gameIcon
			local chatOpenId

			if FFlagBuildExperienceChatOpenId then
				chatOpenId = target.chatOpenId
			end

			v13.chatOpenId = chatOpenId
			onNavigateToResolvedTarget(v13)
		end
	end

	local v13

	if FFlagBuildExperienceModelPicker then
		v13 = { data.onNavigateToResolvedTarget, target }
	else
		v13 = { nil, nil, nil, nil, nil, nil }
		local onNavigateToResolvedTarget = data.onNavigateToResolvedTarget
		local experienceName2 = target.experienceName
		local isNewGameTarget3 = target.isNewGameTarget
		local creatorName2 = target.creatorName
		local gameIcon2 = target.gameIcon
		local v14

		if FFlagBuildExperienceChatOpenId then
			v14 = target.chatOpenId
		end

		v13[1], v13[2], v13[3], v13[4], v13[5], v13[6] = onNavigateToResolvedTarget, experienceName2, isNewGameTarget3, creatorName2, gameIcon2, v14
	end

	local onProjectResolved = useCallback(fn2, v13)

	local state11, setState11 = React.useState({ count = 0, reason = nil })

	local onPromptFailure = React.useCallback(function(p: number?, reason)
		if p == CreatorAgentChat.ErrorCodes.OutOfCredits then
			setState11(function(p2)
				return {
					count = p2.count + 1,
					reason = reason
				}
			end)
		end
	end, {})
	local v14

	if FFlagBuildAdUpsell then
		v14 = GetAdUpsellEventStore(false)
	else
		v14 = nil
	end

	local onAssistantTurnCompleted

	if FFlagBuildAdUpsell then
		onAssistantTurnCompleted = React.useCallback(function(p)
			if v14 ~= nil then
				v14.reportAssistantTurnCompleted(p)
			end
		end, { v14 })
	end

	local v15 = {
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
	local modelSelectionDraftId2

	if FFlagBuildExperienceModelPicker then
		modelSelectionDraftId2 = target.modelSelectionDraftId
	end

	v15.modelSelectionDraftId = modelSelectionDraftId2
	v15.onProjectResolved = onProjectResolved

	if FFlagBuildExperienceModelPicker then
		onPromptFailure = nil
	end

	v15.onPromptFailure = onPromptFailure
	v15.trackAdUpsellTurns = FFlagBuildAdUpsell
	v15.onAssistantTurnCompleted = onAssistantTurnCompleted
	v15.sendMessageWhen = not isChatReadOnly
	local v16 = useChatSessionCore(v15)

	if FFlagBuildExperienceChatOpenId then
		useChatOpenSessionLink(v11, data.target, v16.currentSessionId)
	end

	local isChatEmpty = #v16.messages == 0
	local v17 = usePromptChipViewModel(v16, data.target, isChatReadOnly)
	local promptChips = v17.promptChips
	local isPromptChipsLoading = v17.isPromptChipsLoading
	local onPromptChipActivated = v17.onPromptChipActivated
	local onPromptChipExhausted = v17.onPromptChipExhausted
	local onComposerChanged = v17.onComposerChanged
	local isSendGated = v17.isSendGated
	local onSend = v16.sendMessage

	if FFlagBuildExperienceFTUXChipSendGuidance then
		onSend = React.useCallback(function()
			if v17.isSendGatedNow() then
				return false
			end

			return v16.sendMessage()
		end, { v17.isSendGatedNow, v16.sendMessage })
	end

	local modelPicker

	if FFlagBuildExperienceModelPicker then
		modelPicker = useBuildModelSelection(
			data.target.universeId,
			data.target.modelSelectionDraftId,
			data.modelPicker,
			v16.modelSessionModels,
			v16.hasPreparedModelSession,
			v16.internalTesting
		)
	end

	if FFlagBuildExperienceAnalytics then
		local ref2 = React.useRef(false)

		React.useEffect(function()
			local initialPrompt = data.initialPrompt

			if ref2.current or initialPrompt == nil or initialPrompt == "" then
				return
			end

			v16.setComposerText(initialPrompt)

			if v16.sendMessage() then
				ref2.current = true
			end
		end, { data.initialPrompt, v16.sendMessage, v16.setComposerText })
	end

	useChatPromptDraft(data, v16, v17)
	local v18 = useChatPlaytestFooter(v16, "BuildChatPlaytestCta")
	local subagentTaskState = v16.subagentTaskState
	local hasTaskGroups

	if subagentTaskState == nil then
		hasTaskGroups = false
	else
		hasTaskGroups = #subagentTaskState.groups > 0
	end

	local userMessage = hasUserMessage(v16.messages) -- inferred equivalent call
	local v19

	if state3 == permissionsProtocol.Status.DENIED then
		v19 = not state4 and (not state7 or state8)
	else
		v19 = false
	end

	local ref2 = React.useRef(false)

	React.useEffect(function()
		if not engineFeature then
			return function() end
		end

		local isAssistantResponding = v19 and userMessage and v16.isAssistantResponding

		if isAssistantResponding and not state8 then
			setState8(true)
			setState7(true)
			BuildAppStorage.markPushNotificationsUpsellShown()
		elseif not isAssistantResponding and state8 then
			setState8(false)
		end

		return function() end
	end, { v19, userMessage, v16.isAssistantResponding, state7, state8 })

	React.useEffect(function()
		local universeId2 = data.target.universeId
		local v20 = ref2.current and not v16.isAssistantResponding
		ref2.current = v16.isAssistantResponding

		if not v20 or universeId2 == nil or universeId2 == 0 then
			return function() end
		end

		if FFlagBuildAdUpsell then
			task.defer(function()
				if ref.current then
					fetchCachedUniverseSummary(universeId2) -- inferred equivalent call
				end
			end)
		else
			fetchCachedUniverseSummary(universeId2) -- inferred equivalent call
		end

		return function() end
	end, { data.target.universeId, v16.isAssistantResponding })

	local useEffect = React.useEffect
	local function fn3()
		if FFlagBuildExperienceMonetizationNativeUI and data.isFocused == false then
			return
		end

		creatorAgentResumeStore.setActiveTarget({
			universeId = data.target.universeId,
			sessionId = data.target.sessionId
		})

		return function()
			creatorAgentResumeStore.setActiveTarget(nil)
		end
	end

	local v20

	if FFlagBuildExperienceMonetizationNativeUI then
		v20 = {
			creatorAgentResumeStore,
			data.target.universeId or false,
			data.target.sessionId or false,
			data.isFocused ~= false
		}
	else
		v20 = { creatorAgentResumeStore, data.target.universeId, data.target.sessionId }
	end

	useEffect(fn3, v20)

	local v21 = React.useCallback(function()
		if v16.textBoxRef.current then
			v16.textBoxRef.current.releaseFocus()
		end
	end, { v16.textBoxRef })

	local onOpenCreatorCreditPage = React.useCallback(function(p)
		v21()

		if data.onOpenCreatorCreditPage ~= nil then
			if FFlagBuildExperienceAdsAndRobuxTelemetry and p ~= nil then
				data.onOpenCreatorCreditPage(p)
			else
				data.onOpenCreatorCreditPage()
			end
		end
	end, { v21, data.onOpenCreatorCreditPage })

	if data.onOpenCreatorCreditPage == nil then
		onOpenCreatorCreditPage = nil
	end

	local v22

	if FFlagEnableBuildAdPromotion then
		v22 = React.useCallback(function()
			v21()

			if data.onOpenGetUsersPage ~= nil then
				data.onOpenGetUsersPage()
			end
		end, { v21, data.onOpenGetUsersPage })
	end

	if data.onOpenGetUsersPage == nil then
		v22 = nil
	end

	local v23 = useCreatorCreditUpsell(data, v16, modelPicker, state11, onOpenCreatorCreditPage, v11)

	local v24 = (FFlagBuildAdUpsell or FFlagEnableBuildAdPromotion)
		and GameConfigurationLabels.getAudience(v6) == UniverseConfiguration.PrivacyType.Public
	local sessionId2

	if FFlagBuildAdUpsell or FFlagBuildExperienceLibrary then
		sessionId2 = getResolvedSessionId(v16.messages, data.target.sessionId, data.target.universeId)
	else
		sessionId2 = nil
	end

	local v25

	if FFlagBuildAdUpsell then
		v25 = useAdUpsellChatViewModel({
			messages = v16.messages,
			isHistoryExhausted = v16.isHistoryExhausted,
			sessionId = sessionId2,
			isPublic = v24,
			isPageVisible = data.isFocused ~= false,
			universeId = data.target.universeId
		})
	else
		v25 = v3
	end

	local onAdCampaignCreatedToastView

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		onAdCampaignCreatedToastView = useAdCampaignCreatedToastView(data.target.universeId, sessionId2, v22)
	end

	local v26

	if FFlagBuildAgentAdCampaignCard then
		v26 = useAgentAdCampaignChatViewModel({
			universeId = data.target.universeId,
			sessionId = sessionId2,
			isPageVisible = data.isFocused ~= false
		})
	else
		v26 = v4
	end

	if FFlagBuildExperienceUnreadService then
		local unreadStore = CreatorAgentChat.getUnreadStore(false)
		React.useEffect(function()
			local universeId2 = data.target.universeId

			if data.isFocused == false or universeId2 == nil or universeId2 <= 0 then
				return nil
			end

			return function()
				unreadStore.acknowledge({ kind = "game", universeId = tostring(universeId2) })
			end
		end, { unreadStore, data.isFocused ~= false, data.target.universeId or false })
	end

	local onClose = React.useCallback(function()
		v21()
		data.onClose()
	end, { v21, data.onClose })

	local onOverflowMenuAction = React.useCallback(function(data2)
		if data2.type == "openPage" then
			v21()

			if data.onOpenConfigurationPage then
				local onOpenConfigurationPage = data.onOpenConfigurationPage
				local page = data2.page
				local v27

				if FFlagBuildPublishSheetReturnOnBack then
					v27 = data2.onReturn
				end

				onOpenConfigurationPage(page, v27)
			end
		elseif data2.type == "openInvitePicker" then
			v21()

			if data.onOpenInvitePicker then
				data.onOpenInvitePicker()
			end
		elseif data2.type == "openInviteManagement" then
			v21()

			if data.onOpenInviteManagement then
				data.onOpenInviteManagement()
			end
		end
	end, { v21, data.onOpenConfigurationPage, data.onOpenInvitePicker, data.onOpenInviteManagement })
	local onPublish

	if FFlagBuildExperiencePlaytestCardPublishCta then
		onPublish = React.useCallback(function()
			if FFlagBuildExperienceClickEventIds then
				sendBuildExperienceEvent("PUBLISH_CLICK", {
					universeId = data.target.universeId,
					placeId = v16.playtestPlaceId,
					conversationId = v16.currentSessionId or data.target.sessionId
				}, { context = "chat_widget" })
			end

			onOverflowMenuAction({ type = "openPage", page = "publish" })
		end, {
			onOverflowMenuAction,
			v16.playtestPlaceId,
			v16.currentSessionId,
			data.target.universeId,
			data.target.sessionId
		})
	end

	local onOpenLibrary = React.useCallback(function()
		v21()

		if data.onOpenLibrary ~= nil then
			data.onOpenLibrary(sessionId2)
		end
	end, { v21, data.onOpenLibrary, sessionId2 })

	local onPlayActivated = React.useCallback(function()
		local v27 = {
			universeId = data.target.universeId,
			placeId = v16.playtestPlaceId,
			conversationId = 0
		}
		local conversationId

		if FFlagBuildExperienceClickEventIds then
			conversationId = v16.currentSessionId or data.target.sessionId
		end

		v27.conversationId = conversationId
		sendBuildExperienceEvent("PLAYTEST_CLICK", v27, { context = "app_header" })

		if v16.launchPlaytest then
			v16.launchPlaytest("BuildChatPage")
		end
	end, {
		v16.launchPlaytest,
		v16.playtestPlaceId,
		v16.currentSessionId,
		data.target.universeId,
		data.target.sessionId
	})

	local onOpenAgentsPage = React.useCallback(function()
		v21()
		data.onOpenAgentsPage(subagentTaskState or v)
	end, { v21, data.onOpenAgentsPage, subagentTaskState })

	local onChipActivated = React.useCallback(function(p: string)
		v21()
		setState(p)
	end, { v21 })

	local v27 = {}
	v27.target = target
	v27.agentSpecVersion = v16.agentSpecVersion
	v27.setAgentSpecVersion = v16.setAgentSpecVersion
	v27.keyboardOverlap = keyboardOverlap
	v27.onPageMetricsChanged = onPageMetricsChanged
	v27.selectedChipGroupName = state
	v27.onChipActivated = onChipActivated

	function v27.onChipBottomSheetClose()
		setState(nil)
	end

	v27.onClose = onClose
	v27.onOpenLibrary = onOpenLibrary
	v27.isLibraryDisabled = FFlagBuildExperienceLibrary and (data.target.universeId == nil or v10)
	v27.onOverflowMenuAction = onOverflowMenuAction
	v27.onPlayActivated = onPlayActivated
	v27.onOpenAgentsPage = onOpenAgentsPage
	v27.onOpenCreatorCreditPage = onOpenCreatorCreditPage
	v27.onOpenGetUsersPage = v22
	v27.onAdCampaignCreatedToastView = onAdCampaignCreatedToastView
	v27.isUniversePublic = v24
	v27.buildOverflowMenuStore = buildOverflowMenuStore
	v27.messages = v16.messages
	v27.localToolActions = v16.localToolActions
	local answerForm

	if FFlagBuildExperienceAnswerForm then
		answerForm = v16.answerForm
	end

	v27.answerForm = answerForm
	local onSubmitAnswerText

	if FFlagBuildExperienceAnswerForm then
		onSubmitAnswerText = v16.submitAnswerText
	end

	v27.onSubmitAnswerText = onSubmitAnswerText
	v27.clockBinding = v16.clockBinding
	v27.onPlaytest = v18.onPlaytest

	if data.onOpenConfigurationPage == nil then
		onPublish = nil
	end

	v27.onPublish = onPublish
	v27.isPlaytestLoading = v18.isPlaytestLoading
	v27.isPlaytestDisabled = isPlaytestDisabled
	local showPushNotificationsUpsell

	if engineFeature then
		showPushNotificationsUpsell = state8 and v19
	else
		showPushNotificationsUpsell = v19
	end

	v27.showPushNotificationsUpsell = showPushNotificationsUpsell

	v27.isPushNotificationsRequestPending = state5
	v27.shouldOpenPushNotificationsSettings = state6
	v27.onNotifyMe = onNotifyMe
	v27.onOpenPushNotificationsSettings = onOpenPushNotificationsSettings
	v27.onNotNow = onNotNow
	v27.showBuyMoreRobuxCard = v23.showBuyMoreRobuxCard
	v27.buyMoreRobuxCardTitle = v23.buyMoreRobuxCardTitle
	v27.buyMoreRobuxCardDescription = v23.buyMoreRobuxCardDescription
	v27.buyMoreRobuxCardPrimaryActionText = v23.buyMoreRobuxCardPrimaryActionText
	v27.onBuyMoreRobuxCardPrimaryAction = v23.onBuyMoreRobuxCardPrimaryAction
	v27.buyMoreRobuxCardSecondaryActionText = v23.buyMoreRobuxCardSecondaryActionText
	v27.onBuyMoreRobuxCardSecondaryAction = v23.onBuyMoreRobuxCardSecondaryAction
	v27.adUpsellCards = v25.adUpsellCards
	v27.adUpsellCongratsAnchorIndex = v25.adUpsellCongratsAnchorIndex
	v27.adUpsellFreePromotionsRemaining = v25.adUpsellFreePromotionsRemaining
	v27.isAdUpsellCreatePending = v25.isAdUpsellCreatePending
	v27.isAdUpsellCreateDisabled = isAdUpsellCreateDisabled
	v27.isAdCampaignSheetOpen = v25.isAdCampaignSheetOpen
	v27.hasAdCampaignCreateError = v25.hasAdCampaignCreateError
	v27.adCampaignCreateErrorKind = v25.adCampaignCreateErrorKind
	local adCampaignAttemptedOption

	if FFlagBuildAdsFundedNotCreatedError then
		adCampaignAttemptedOption = v25.adCampaignAttemptedOption
	end

	v27.adCampaignAttemptedOption = adCampaignAttemptedOption

	v27.adCampaignDurationDays = v25.adCampaignDurationDays
	v27.adCampaignEstimatedPriceRobux = v25.adCampaignEstimatedPriceRobux
	v27.adCampaignOffers = v25.adCampaignOffers
	v27.adCampaignRunStartTimeMs = v25.adCampaignRunStartTimeMs
	v27.adCampaignRunEndTimeMs = v25.adCampaignRunEndTimeMs
	v27.isAdCampaignCreatedToastVisible = v25.isAdCampaignCreatedToastVisible
	v27.onAdCampaignCreatedToastDismiss = v25.onAdCampaignCreatedToastDismiss
	v27.onAdUpsellCreate = v25.onAdUpsellCreate
	v27.onAdUpsellDismiss = v25.onAdUpsellDismiss
	v27.onAdUpsellImpression = v25.onAdUpsellImpression
	v27.onAdCampaignSheetClose = v25.onAdCampaignSheetClose
	v27.onAdCampaignSheetCreate = v25.onAdCampaignSheetCreate
	v27.isAgentAdCampaignSheetOpen = v26.isSheetOpen
	v27.isAgentAdCampaignCreatePending = v26.isCreatePending
	v27.hasAgentAdCampaignCreateError = v26.hasCreateError
	v27.agentAdCampaignCreateErrorKind = v26.createErrorKind
	v27.agentAdCampaignOffers = v26.campaignOffers
	v27.agentAdCampaignRunStartTimeMs = v26.runStartTimeMs
	v27.onAgentAdCampaignOfferSelected = v26.onOfferSelected
	v27.getAgentAdCampaignCardState = v26.getCardState
	local isAgentAdCampaignCreateDisabled

	if isAdUpsellCreateDisabled then
		isAgentAdCampaignCreateDisabled = v4.isCreateDisabled
	else
		isAgentAdCampaignCreateDisabled = v26.isCreateDisabled
	end

	v27.isAgentAdCampaignCreateDisabled = isAgentAdCampaignCreateDisabled

	v27.agentAdCampaignAttemptedOption = v26.attemptedOption

	if isAdUpsellCreateDisabled then
		v22 = nil
	end

	v27.onAgentAdCampaignActive = v22
	v27.onAgentAdCampaignSheetClose = v26.onSheetClose
	v27.onAgentAdCampaignSheetCreate = v26.onSheetCreate
	v27.isAdUpsellVisible = data.isFocused ~= false
	v27.isChatEmpty = isChatEmpty
	v27.isHistoryLoading = v16.isHistoryLoading or v9
	v27.isNewGameTarget = isNewGameTarget
	v27.hasPublishedTurn = v16.hasPublishedTurn
	v27.hasPublishedVersion = v6 ~= nil and v6.isActive
	v27.hasTaskGroups = hasTaskGroups
	v27.taskState = subagentTaskState
	v27.scrollingFrameRef = v16.setScrollingFrame
	v27.anchorScrollToInstance = v16.anchorScrollToInstance
	v27.onChatViewportChanged = onChatViewportChanged
	v27.isChatScrollable = state2
	v27.modelPicker = modelPicker
	v27.composerText = v16.composerText
	v27.composerErrorText = v16.composerErrorText
	v27.onComposerChanged = onComposerChanged
	v27.ftuxGuidanceText = v17.guidanceText

	if not FFlagBuildExperienceFTUXChipSendGuidance then
		isSendGated = nil
	end

	v27.isFtuxSendGated = isSendGated
	v27.promptChips = promptChips
	v27.isPromptChipsLoading = isPromptChipsLoading
	v27.onPromptChipActivated = onPromptChipActivated
	v27.onPromptChipExhausted = onPromptChipExhausted
	v27.composerImages = v16.composerImages
	v27.onComposerImagesChanged = v16.setComposerImages
	v27.onRetryComposerImage = v16.retryComposerImage
	v27.composerResourceAttachments = v16.composerResourceAttachments
	local onAddComposerResourceAttachment

	if FFlagBuildChatPasteAsAttachment then
		onAddComposerResourceAttachment = v16.addComposerResourceAttachment
	end

	v27.onAddComposerResourceAttachment = onAddComposerResourceAttachment

	v27.onRemoveComposerResourceAttachment = v16.removeComposerResourceAttachmentAtIndex
	v27.isComposerSendBlocked = v16.isComposerSendBlocked
	v27.textBoxRef = v16.textBoxRef
	v27.isAssistantResponding = v16.isAssistantResponding
	v27.canStopAssistantResponse = v16.canStopAssistantResponse
	v27.canSendWhileResponding = v16.canSendWhileResponding
	v27.isChatReadOnly = isChatReadOnly
	v27.chatPermissions = chatPermissions
	v27.onSend = onSend
	v27.onStop = v16.stopAssistantResponse
	v27.statusChipGap = v5.Gap.Small
	v27.paddingBottom = v5.Padding.Small + keyboardOverlap
	return v27
end

return useBuildChatPageViewModel
