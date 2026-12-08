local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildExperienceChatOpenId = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)

local FFlagBuildExperiencePaywallBlockTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePaywallBlockTelemetry)

local FFlagBuildExperiencePromptIsInExperienceTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local engineFeature = game:GetEngineFeature("BuildAppStorageKey")

local FFlagBuildExperiencePrefillSkipsDraftPersist = require(BuildExperience.Flags.FFlagBuildExperiencePrefillSkipsDraftPersist)

local MessageBusService = game:GetService("MessageBusService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")

local CreatorAgentChat = require(parent.DataHydration.CreatorAgentChat)
local UniverseConfiguration = require(parent.DataHydration.UniverseConfiguration)
local UniverseCreate = require(parent.DataHydration.UniverseCreate)
local React = require(parent.React)
local ReactUtils = require(parent.ReactUtils)
local SharedFlags = require(parent.SharedFlags)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local Localization = require(parent.Localization)
local LocalizationRoactContext = Localization.LocalizationRoactContext
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlags.FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceNewGameChatDraft = require(BuildExperience.Flags.FFlagBuildExperienceNewGameChatDraft)
local FFlagBuildExperienceRestoreStoppedPrompt = require(BuildExperience.Flags.FFlagBuildExperienceRestoreStoppedPrompt)

local chatConstants = require(script.Parent.chatConstants)
local chatTypes = require(script.Parent.chatTypes)
local pastedTextAttachment = require(script.Parent.pastedTextAttachment)
local creatorAgentChat = require(script.Parent.creatorAgentChat)
local getNewGameChatDraftKey = require(script.Parent.getNewGameChatDraftKey)
local parseSessionStream = require(script.Parent.parseSessionStream)
local FFlagBuildExperienceAnswerForm = require(BuildExperience.Flags.FFlagBuildExperienceAnswerForm)
local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local getActiveAnswerForm

if FFlagBuildExperienceAnswerForm then
	getActiveAnswerForm = require(script.Parent.getActiveAnswerForm)
else
	getActiveAnswerForm = nil
end

local sessionPromptMessageFilter = require(script.Parent.sessionPromptMessageFilter)
local useAgentRollbackRequest = require(script.Parent.useAgentRollbackRequest)
local useChatScroll = require(script.Parent.useChatScroll)
local buildAgentRollbackPrompt = require(BuildExperience.utils.buildAgentRollbackPrompt)
local beginBuildModelSend = require(script.Parent.beginBuildModelSend)
local useBuildModelSession = require(script.Parent.useBuildModelSession)
require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local GetBuildCreatorCreditRefreshStore = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local LocalUserIdStore = require(parent.LocalUserIdStore)
local localUserIdStore = LocalUserIdStore.LocalUserIdStore
local CreatorCredit = require(parent.DataHydration.CreatorCredit)
local GetBuildModelSelectionStore = require(BuildExperience.Stores.GetBuildModelSelectionStore)
local GetAgentRollbackRequestStore = require(BuildExperience.Stores.GetAgentRollbackRequestStore)
local GetPlaytestLoadingStore = require(parent.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)
require(parent.BuildExperiencePlaytestLaunch.createPlaytestLoadingStore)
local getDefaultTemplatePlaceId = require(BuildExperience.utils.getDefaultTemplatePlaceId)
local launchPlaytestWithLoadingState = require(parent.BuildExperiencePlaytestLaunch.launchPlaytestWithLoadingState)
local enabled = CreatorAgentChat.experimentOverride.isEnabled()
local useBuildInternalTesting

if FFlagBuildExperienceModelPicker and enabled then
	useBuildInternalTesting = require(script.Parent.useBuildInternalTesting)
else
	useBuildInternalTesting = nil
end

local BuildAppStorage

if engineFeature then
	BuildAppStorage = require(BuildExperience.Storage.BuildAppStorage)
else
	BuildAppStorage = nil
end

local uploadCaptureAsync = require(BuildExperience.utils.uploadCaptureAsync)

local Debug = CreatorAgentChat.debug
local RequestFailureKind = CreatorAgentChat.RequestFailureKind
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local signal = Signals.createSignal(false)
local function noopSetAgentSpecVersion(_: string?) end

local _ = { CreateUniverse = "create_universe", ConfigureUniverse = "configure_universe" }

local messageId = MessageBusService:GetMessageId("Game", "onGameLeave")
local signal2 = Signals.createSignal({
	submittedToolCallIds = {},
	askUserByToolCallId = {},
	planByToolCallId = {},
	devProductByToolCallId = {}
})
local signal3 = Signals.createSignal({
	onAnswerSelectedByToolCallId = {},
	onAnswerConfirmedByToolCallId = {},
	onPlanAcceptedByToolCallId = {},
	onDevProductApprovedByToolCallId = {},
	onDevProductRejectedByToolCallId = {}
})
local signal4 = Signals.createSignal(nil)
local signal5 = Signals.createSignal({ session = nil, sessionId = nil, events = {} })

local function sessionOwnerMatches(p, p2, p3: string?): boolean
	if p == nil or p.session ~= p2 then
		return false
	end

	if p3 == nil or p3 == "" then
		return true
	end

	if p.sessionId == p3 then
		return true
	elseif p.sessionId == nil then
		return p.session.getCasSessionId() == p3
	else
		return false
	end
end

local function isEvolvingAdUpsellScope(p, p2: number?, p3: string?) -- 1 equivalent call inferred from this helper
	local v = p.universeId == nil or p2 == nil or p.universeId == p2
	local v2 = p.sessionId == nil or p3 == nil or p.sessionId == p3
	return v and v2
end

local function getCompletedTurnSequenceId(message) -- 1 equivalent call inferred from this helper
	if
		message.kind == "assistant_turn"
		and message.isDone
		and message.isOptimisticallyCancelled ~= true
		and message.turnState ~= nil
	then
		return message.endSequenceId or message.startSequenceId
	end

	return nil
end

local function getTurnId(item) -- 1 equivalent call inferred from this helper
	local turnFeedbackIds = item.turnFeedbackIds

	if turnFeedbackIds == nil or typeof(turnFeedbackIds) == "function" then
		return nil
	end

	return turnFeedbackIds.turnId
end

local function noteLiveAdUpsellTurns(data, messages)
	for _, item in messages do
		if not (item.kind == "assistant_turn" and item.startSequenceId ~= nil) then
			continue
		end

		local turnId = getTurnId(item) -- inferred equivalent call
		local v

		if turnId == nil then
			v = false
		else
			v = data.liveTurnIds[turnId] == true
		end

		local historyWatermarkSequenceId = data.historyWatermarkSequenceId
		local v2 = not item.isDone

		if v2 then
			if historyWatermarkSequenceId == nil then
				v2 = false
			else
				v2 = historyWatermarkSequenceId < item.startSequenceId
			end
		end

		if v or v2 then
			data.liveTurnStartSequenceIds[item.startSequenceId] = true
		end
	end
end

local function hasPendingLocalToolResponse(data): boolean
	for k in data.askUserByToolCallId do
		if not data.submittedToolCallIds[k] then
			return true
		end
	end

	for k in data.planByToolCallId do
		if not data.submittedToolCallIds[k] then
			return true
		end
	end

	if FFlagBuildExperienceManageDevProduct then
		for k in data.devProductByToolCallId do
			if not data.submittedToolCallIds[k] then
				return true
			end
		end
	end

	return false
end

local function trimMessage(current: string) -- 1 equivalent call inferred from this helper
	return string.gsub(current, "^%s*(.-)%s*$", "%1")
end

local function scheduleComposerAutoFocus(ref, fn) -- 1 equivalent call inferred from this helper
	local v = 8
	local function tryFocus()
		if fn() then
			return
		end

		local current = ref.current

		if current then
			current.focus()
			return
		end

		v -= 1

		if v > 0 then
			task.delay(0, tryFocus)
		end
	end
	task.defer(tryFocus)
end

local function getResumeSessionKey(data) -- 1 equivalent call inferred from this helper
	local casSessionId = data.getCasSessionId()

	if typeof(casSessionId) == "string" and casSessionId ~= "" then
		return casSessionId
	end

	local universeId = data.universeId
	local placeId = data.placeId

	if universeId == nil or placeId == nil then
		return nil
	end

	return `{universeId}:{placeId}`
end

local function getLiveAssistantMessage(p, createUniverseOnFirstPrompt: boolean?, p2, state, setupErrorText: string?) -- 1 equivalent call inferred from this helper
	local v

	if createUniverseOnFirstPrompt == true and p2 == nil then
		v = state ~= nil
	else
		v = false
	end

	if p == nil and not v then
		return nil
	end

	return { setupErrorText = setupErrorText }
end

local function useChatSessionCore(data)
	if FFlagBuildExperienceModelPicker then
		React.useEffect(function()
			return GetBuildCreatorCreditRefreshStore(false).acquire()
		end, {})
	end

	local v = React.useContext(LocalizationRoactContext)
	local formatted = v:Format(LocalizationStrings.CHAT_CREATE_UNIVERSE_ERROR)
	local formatted2 = v:Format(LocalizationStrings.CHAT_CAPTURE_UPLOAD_ERROR)
	local accountId

	if FFlagBuildExperienceModelPicker then
		accountId = SignalsReact.useSignalState(localUserIdStore.getCurrentUserId)
	else
		accountId = nil
	end

	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(nil)

	if FFlagBuildExperienceModelPicker and state ~= nil and state.accountId ~= accountId then
		state = nil
	end

	if FFlagBuildExperienceModelPicker and state2 ~= nil and state2.accountId ~= accountId then
		state2 = nil
	end

	local ref = React.useRef(true)
	local v2 = React.useCallback(function()
		return ref.current
	end, { ref })
	local placeId = data.placeId
	local universeId = data.universeId
	local sessionId = data.sessionId

	if state ~= nil then
		placeId = state.placeId
		universeId = state.universeId
		sessionId = state.sessionId
	end

	if
		(sessionId == nil or sessionId == "")
		and state2 ~= nil
		and state2.universeId == universeId
		and state2.placeId == placeId
	then
		sessionId = state2.sessionId
	end

	local v3 = data.hydrateHistoryWhen == nil or data.hydrateHistoryWhen
	local v4 = data.sendMessageWhen == nil or data.sendMessageWhen
	local v5 = FFlagBuildExperienceLibrary and data.isLibraryChat == true
	local v6

	if FFlagBuildAdUpsell then
		v6 = React.useRef(data.trackAdUpsellTurns == true).current
	else
		v6 = false
	end

	local creatorAgentChatStore = CreatorAgentChat.getCreatorAgentChatStore()
	local agentRollbackRequestStore = GetAgentRollbackRequestStore()

	local v7 = React.useMemo(function()
		if universeId == nil then
			return nil
		end

		return creatorAgentChatStore.getSessionForProject(universeId, placeId, sessionId)
	end, { universeId, placeId, sessionId, creatorAgentChatStore, accountId })

	React.useLayoutEffect(function()
		if v7 == nil or sessionId == nil or sessionId == "" then
			return
		end

		v7.setCasSessionId(sessionId)
	end, { v7, sessionId })
	local v8, state3, setState3, v9

	if FFlagBuildExperienceModelPicker then
		local ref2 = React.useRef(true)

		React.useLayoutEffect(function()
			ref2.current = true
			return function()
				ref2.current = false
			end
		end, { ref2 })

		v8 = React.useMemo(function()
			return { pending = false, mounted = true }
		end, {
			accountId,
			data.modelSelectionDraftId,
			data.universeId,
			data.placeId,
			data.sessionId
		})

		state3, setState3 = React.useState(false)
		local v10 = v8
		local v11 = setState3

		React.useLayoutEffect(function()
			v10.mounted = true
			v11(false)
			return function()
				v10.mounted = false
			end
		end, { v10, v11 })
		v9 = ref2
	else
		v9 = nil
		v8 = nil
		setState3 = nil
		state3 = false
	end

	local v10

	if FFlagBuildExperienceModelPicker then
		v10 = useBuildModelSession(universeId, data.modelSelectionDraftId, v7)
	else
		v10 = nil
	end

	local v11 = React.useMemo(function()
		if v7 == nil then
			return signal5
		end

		return (Signals.createComputed(function(p)
			return {
				session = v7,
				sessionId = v7.getCasSessionId(),
				events = v7.getMergedHistory(p)
			}
		end))
	end, { v7 })
	local v12 = SignalsReact.useSignalState(v11)
	local v13

	if v7 == nil then
		v13 = nil
	else
		v13 = v7.getCasSessionId()
	end

	local agentSpecVersion = nil
	local setAgentSpecVersion = noopSetAgentSpecVersion
	local v14 = nil
	local v15 = nil
	local internalTesting = nil

	if FFlagBuildExperienceModelPicker and enabled then
		local entry

		if v10 ~= nil then
			entry = v10.entry
		end

		local v16
		v16, v14 = useBuildInternalTesting(entry, v7, data.sessionId)
		internalTesting = v16

		if internalTesting ~= nil then
			agentSpecVersion = internalTesting.previewHash
		end

		setAgentSpecVersion = function(p: string?)
			if internalTesting ~= nil then
				internalTesting.onSelect()
				internalTesting.onSaveSpec(p, internalTesting.previewSpecName)
			end
		end
	elseif enabled then
		local ref2 = React.useRef(nil)

		if ref2.current == nil then
			ref2.current = CreatorAgentChat.experimentOverride.createPendingKey()
		end

		local current = ref2.current

		local ref3 = React.useRef(false)

		local v16 = CreatorAgentChat.experimentOverride.getKey(v13) or current

		local v17 = React.useMemo(function()
			return CreatorAgentChat.experimentOverride.getStateSignal(v16)
		end, { v16 })

		agentSpecVersion = SignalsReact.useSignalState(v17).specVersion

		setAgentSpecVersion = React.useCallback(function(p: string?)
			local v18

			if v7 ~= nil then
				v18 = v7.getCasSessionId()
			end

			local v19 = CreatorAgentChat.experimentOverride.getKey(v18)

			if v19 == nil then
				v19 = current
				ref3.current = true

				if v7 ~= nil then
					v7.setPendingExperimentKey(current)
				end
			end

			CreatorAgentChat.experimentOverride.set(v19, p)
		end, { v7, current })

		React.useEffect(function()
			if v7 == nil or not ref3.current then
				return
			end

			v7.setPendingExperimentKey(current)
		end, { v7, current })

		React.useEffect(function()
			return function()
				CreatorAgentChat.experimentOverride.clear(current)
			end
		end, { current })
		v15 = ref3
		v14 = current
	end

	local v16 = (v12.session ~= v7 or v12.sessionId ~= v13) and {} or v12.events
	local v17

	if sessionId == nil then
		v17 = false
	else
		v17 = sessionId ~= ""
	end

	if not v17 then
		if universeId == nil then
			v17 = false
		else
			v17 = universeId ~= 0
		end
	end

	local isLoading

	if v3 then
		if v7 == nil then
			isLoading = false
		elseif v17 then
			isLoading = not (v7.hasLoadedHistory() and #v16 > 0)
		else
			isLoading = v17
		end
	else
		isLoading = v3
	end

	local state4, setState4 = React.useState(function()
		return {
			session = v7,
			sessionId = sessionId,
			universeId = universeId,
			hydrateHistoryWhen = v3,
			isLoading = isLoading
		}
	end)
	local v18

	if state4 == nil or state4.session ~= v7 or state4.sessionId ~= sessionId or state4.universeId ~= universeId then
		v18 = false
	else
		v18 = state4.hydrateHistoryWhen == v3
	end

	local isHistoryHydrationComplete

	if v18 then
		isHistoryHydrationComplete = not state4.isLoading
	else
		isHistoryHydrationComplete = not isLoading
	end

	local isHistoryLoading = not isHistoryHydrationComplete

	if not isHistoryLoading then
		if v7 == nil then
			isHistoryLoading = false
		else
			isHistoryLoading = v7.getNextHistoryPageToken() ~= nil
		end
	end

	local state5, setState5 = React.useState(nil)

	local state6, setState6 = React.useState(nil)

	React.useEffect(function()
		setState6(nil)
	end, { v7, sessionId })
	local v19 = sessionId
	local v20

	if state6 == nil or state6.session ~= v7 then
		v20 = false
	elseif v19 == nil or v19 == "" or state6.sessionId == v19 then
		v20 = true
	elseif state6.sessionId == nil then
		v20 = state6.session.getCasSessionId() == v19
	else
		v20 = false
	end

	if not v20 then
		state6 = nil
	end

	local state7, setState7 = React.useState(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(0)
	local ref5, state8, setState8

	if FFlagBuildExperienceModelPicker then
		ref5 = React.useRef(nil)

		state8, setState8 = React.useState(false)
		local v21 = ref5
		local v22 = setState8

		local useLayoutEffect = React.useLayoutEffect
		local function fn()
			if
				enabled
				and v21.current ~= nil
				and not v21.current.started
				and ref3.current ~= nil
				and data.sessionId ~= nil
				and data.sessionId ~= ""
				and ref3.current.sessionId ~= data.sessionId
			then
				v21.current.attempt.release()
				v21.current = nil
			end

			if v21.current == nil then
				v22(false)
				setState5(nil)
			end

			return function()
				local current = v21.current

				if current ~= nil and not (current.started and current.attempt.isCurrent()) then
					current.attempt.release()
					v21.current = nil

					if current.onTerminal ~= nil then
						current.onTerminal()
					end
				end
			end
		end

		local v23

		if v10 ~= nil then
			v23 = v10.entry
		end

		useLayoutEffect(fn, { v23, data.sessionId, v22, setState5 })
	else
		ref5 = nil
		setState8 = nil
		state8 = false
	end

	local ref6 = React.useRef(nil)

	local v21 = React.useCallback(function(current, session)
		assert(current == nil or session ~= nil, "Active turns require an owning session")
		ref2.current = current
		ref3.current = current ~= nil and {
			session = session,
			sessionId = session.getCasSessionId()
		} or nil

		setState7(current)
	end, { setState7 })

	local current = ref3.current
	local v22 = sessionId
	local v23

	if current == nil or current.session ~= v7 then
		v23 = false
	elseif v22 == nil or v22 == "" or current.sessionId == v22 then
		v23 = true
	elseif current.sessionId == nil then
		v23 = current.session.getCasSessionId() == v22
	else
		v23 = false
	end

	local v24

	if v23 then
		v24 = state7
	else
		v24 = nil
	end

	local v25

	if v24 == nil then
		v25 = signal2
	else
		v25 = v24.getOptimisticLocalTools
	end

	local v26 = if v24 == nil then signal3 else v24.getLocalToolActions

	local v27 = if v24 == nil then signal4 else v24.getSetupErrorText

	local optimisticLocalTools = SignalsReact.useSignalState(v25)
	local v28 = SignalsReact.useSignalState(v26)
	local v29 = SignalsReact.useSignalState(v27)

	if v29 ~= nil then
		v29 = v:Format(v29)
	end

	local liveAssistantMessage = React.useMemo(function()
		return getLiveAssistantMessage(v24, data.createUniverseOnFirstPrompt, v7, state5, v29) -- inferred equivalent call
	end, { v24, data.createUniverseOnFirstPrompt, state5, v7, v29 })

	local v30 = React.useMemo(function()
		local sessionId2

		if v7 == nil then
			sessionId2 = sessionId
		else
			sessionId2 = v7.getCasSessionId() or sessionId
		end

		local universeId2

		if v7 == nil then
			universeId2 = universeId
		else
			universeId2 = v7.universeId
		end

		local placeId2 = if v7 == nil then placeId else v7.placeId
		local v30 = {
			sessionId = sessionId2,
			universeId = universeId2,
			placeId = placeId2,
			optimisticLocalTools = optimisticLocalTools,
			pendingUserMessage = 0,
			pendingUserImages = 0,
			pendingUserResourceAttachments = 0,
			pendingUserMessageAfterSequenceId = 0,
			liveAssistantMessage = 0,
			optimisticCancelledStartSequenceId = 0
		}
		local pendingUserMessage

		if not (state5 == nil or not sessionPromptMessageFilter.shouldOptimisticallyDisplay(state5.text)) then
			pendingUserMessage = state5.text
		end

		v30.pendingUserMessage = pendingUserMessage
		local pendingUserImages

		if not (state5 == nil or not sessionPromptMessageFilter.shouldOptimisticallyDisplay(state5.text)) then
			pendingUserImages = state5.images
		end

		v30.pendingUserImages = pendingUserImages
		local pendingUserResourceAttachments

		if not (state5 == nil or not sessionPromptMessageFilter.shouldOptimisticallyDisplay(state5.text)) then
			pendingUserResourceAttachments = state5.resourceAttachments
		end

		v30.pendingUserResourceAttachments = pendingUserResourceAttachments
		local pendingUserMessageAfterSequenceId

		if state5 ~= nil then
			pendingUserMessageAfterSequenceId = state5.afterSequenceId
		end

		v30.pendingUserMessageAfterSequenceId = pendingUserMessageAfterSequenceId

		v30.liveAssistantMessage = liveAssistantMessage
		local optimisticCancelledStartSequenceId

		if state6 ~= nil then
			optimisticCancelledStartSequenceId = state6.startSequenceId
		end

		v30.optimisticCancelledStartSequenceId = optimisticCancelledStartSequenceId
		return parseSessionStream(v16, v30)
	end, {
		v16,
		v7,
		sessionId,
		universeId,
		placeId,
		optimisticLocalTools,
		state5,
		liveAssistantMessage,
		state6
	})
	local v31

	if v6 then
		local useRef = React.useRef
		local v32 = {
			isInitialized = false,
			universeId = universeId,
			sessionId = 0,
			historyWatermarkSequenceId = 0,
			lastProcessedSequenceId = nil,
			liveTurnIds = 0,
			liveTurnStartSequenceIds = 0
		}
		local sessionId2

		if v7 == nil then
			sessionId2 = sessionId
		else
			sessionId2 = v7.getCasSessionId() or sessionId
		end

		v32.sessionId = sessionId2
		v32.historyWatermarkSequenceId = v30.latestSequenceId

		v32.liveTurnIds = {}
		v32.liveTurnStartSequenceIds = {}
		v31 = useRef(v32)
	else
		v31 = nil
	end

	local v32

	if v31 == nil then
		v32 = nil
	else
		v32 = React.useCallback(function(p: number?)
			if p ~= nil then
				v31.current.liveTurnIds[p] = true
			end
		end, { v31 })
	end

	local messages = v30.messages
	local v43

	if v7 == nil then
		v43 = false
	else
		v43 = v7.getNextHistoryPageToken() ~= nil
	end

	local v44 = v7 == nil or (not v17 or v7.hasLoadedHistory())

	local v45 = isHistoryHydrationComplete and v44 and (v7 == nil or #messages > 0 or not v43)

	local subagentTaskState = v30.subagentTaskState
	local includesPublishTool = v30.includesPublishTool
	local message = messages[#messages]
	local v47 = React.useMemo(function()
		if placeId == nil then
			return signal
		end

		return agentRollbackRequestStore.getIsPendingForPlaceId(placeId)
	end, { placeId, agentRollbackRequestStore })

	local v48 = SignalsReact.useSignalState(v47)
	local isAssistantResponding

	if v24 == nil then
		if message == nil or message.kind ~= "assistant_turn" then
			isAssistantResponding = v48
		else
			isAssistantResponding = not message.isDone or v48
		end
	else
		isAssistantResponding = true
	end

	local canSendWhileResponding = isAssistantResponding
		and not v48
		and hasPendingLocalToolResponse(optimisticLocalTools)

	local activeTurnState = v30.activeTurnState
	React.useEffect(function()
		if v24 == nil or activeTurnState == nil then
			return
		end

		v24.syncFromTurnState(activeTurnState)
	end, { v24, activeTurnState })

	if v6 then
		React.useEffect(function()
			local onAssistantTurnCompleted = data.onAssistantTurnCompleted

			local v51 = v31
			local universeId2

			if v7 == nil then
				universeId2 = universeId
			else
				universeId2 = v7.universeId or universeId
			end

			local sessionId2

			if v7 == nil then
				sessionId2 = sessionId
			else
				sessionId2 = v7.getCasSessionId() or sessionId
			end

			local current2 = v51.current

			if isEvolvingAdUpsellScope(current2, universeId2, sessionId2) then -- inferred equivalent call
				current2.universeId = universeId2 or current2.universeId
				current2.sessionId = sessionId2 or current2.sessionId
			else
				current2 = {
					isInitialized = false,
					universeId = universeId2,
					sessionId = sessionId2,
					historyWatermarkSequenceId = v30.latestSequenceId,
					lastProcessedSequenceId = nil,
					liveTurnIds = {},
					liveTurnStartSequenceIds = {}
				}

				v51.current = current2
			end

			if v45 then
				if not current2.isInitialized then
					current2.isInitialized = true
					noteLiveAdUpsellTurns(current2, messages)
					local v55 = nil

					for k in current2.liveTurnStartSequenceIds do
						if v55 == nil or k < v55 then
							v55 = k
						end
					end

					if v55 == nil then
						current2.lastProcessedSequenceId = current2.historyWatermarkSequenceId or v30.latestSequenceId
					else
						current2.lastProcessedSequenceId = v55 - 1
					end

					current2.liveTurnIds = {}
					current2.liveTurnStartSequenceIds = {}
				end

				if universeId2 == nil or universeId2 == 0 then
					return
				end

				local v55 = current2.lastProcessedSequenceId or -1

				for _, message2 in messages do
					local completedTurnSequenceId = getCompletedTurnSequenceId(message2) -- inferred equivalent call

					if completedTurnSequenceId == nil or completedTurnSequenceId <= v55 then
						continue
					end

					if onAssistantTurnCompleted ~= nil then
						onAssistantTurnCompleted({
							universeId = universeId2,
							sessionId = message2.sessionId or sessionId2,
							turnState = message2.turnState,
							latestSequenceId = completedTurnSequenceId
						})
					end

					current2.lastProcessedSequenceId = completedTurnSequenceId
					v55 = completedTurnSequenceId
				end
			else
				current2.historyWatermarkSequenceId = current2.historyWatermarkSequenceId or v30.latestSequenceId
				noteLiveAdUpsellTurns(current2, messages)
			end
		end, {
			data.onAssistantTurnCompleted,
			v7,
			universeId,
			sessionId,
			v45,
			messages,
			v30.latestSequenceId
		})
	end

	local composerText, v52 = React.useBinding("")
	local state9, setState9 = React.useState(nil)

	local state10, setState10 = React.useState(false)
	local v53 = React.useCallback(function(p: string?)
		setState9(p)
		setState10(false)
	end, {})
	local v54 = React.useCallback(function(p: string)
		setState9(p)
		setState10(true)
	end, {})
	local ref7 = React.useRef("")
	local ref8

	if FFlagBuildExperienceInGameShellComposer then
		ref8 = React.useRef(data.onComposerTextChanged)
		ref8.current = data.onComposerTextChanged
	else
		ref8 = nil
	end

	local ref9 = React.useRef("")
	local ref10

	if FFlagBuildExperiencePrefillSkipsDraftPersist and engineFeature then
		ref10 = React.useRef(nil)
	else
		ref10 = nil
	end

	local ref11 = React.useRef(nil)
	local ref12 = React.useRef(v13)
	local ref13 = React.useRef(nil)
	ref12.current = v13
	local v55

	if data.createUniverseOnFirstPrompt == true then
		v55 = universeId == nil
	else
		v55 = false
	end

	local createUniverseOnFirstPrompt = data.createUniverseOnFirstPrompt == true
	local v56 = not FFlagBuildExperienceNewGameChatDraft and {
			current = createUniverseOnFirstPrompt
		}
		or React.useRef(createUniverseOnFirstPrompt)

	v56.current = createUniverseOnFirstPrompt
	local ref14

	if FFlagBuildExperienceRestoreStoppedPrompt then
		ref14 = React.useRef(nil)
	else
		ref14 = nil
	end

	local ref15 = React.useRef({})
	local ref16 = React.useRef(0)
	local state11, setState11 = React.useState({})
	local ref17 = React.useRef({})

	local state12, setState12 = React.useState({})

	local ref18 = React.useRef({})
	local ref19 = React.useRef({ universeId = data.universeId, placeId = data.placeId })

	local ref20 = React.useRef(nil)
	local clockBinding = ReactUtils.useClock()

	local v58 = useChatScroll(v5)

	local v59 = React.useCallback(function(p: number, p2)
		GetPlaytestLoadingStore().setAgentStatusForPlaceId(p, p2)
	end, {})

	local v60 = React.useCallback(function(callback)
		local function fn()
			if callback == nil then
				return false
			end

			return callback()
		end

		v58.captureDistanceFromBottom()

		if v7 == nil then
			return
		end

		v7.requestOlderHistoryWhile(fn, function()
			return v58.isNearTopRef.current
		end)
	end, { v7, v58 })

	local v61 = React.useCallback(function(callback)
		task.delay(0.1, function()
			if callback() or v7 == nil or v7.getNextHistoryPageToken() == nil or not v58.isNearTopRef.current then
				return
			end

			v60(callback)
		end)
	end, { v60, v58, v7 })

	local current7 = React.useCallback(function(callback)
		if not (v7 ~= nil and v7.getNextHistoryPageToken() ~= nil) then
			return
		end

		v61(callback)
	end, { v61, v7 })
	local ref21 = React.useRef(current7)
	ref21.current = current7

	React.useEffect(function()
		v58.setOnScrolledToTop(function()
			v60(nil)
		end)
		return function()
			v58.setOnScrolledToTop(nil)
		end
	end, { v58.setOnScrolledToTop, v60 })

	React.useEffect(function()
		if v3 and v7 ~= nil then
			local flag = false
			local function setHistoryLoading(isLoading2: boolean) -- 1 equivalent call inferred from this helper
				if setState4 == nil or flag then
					return
				end

				setState4({
					session = v7,
					sessionId = sessionId,
					universeId = universeId,
					hydrateHistoryWhen = v3,
					isLoading = isLoading2
				})
			end
			setHistoryLoading(not (v7.hasLoadedHistory() and #v7.getMergedHistory(false) > 0)) -- inferred equivalent call

			local v63 = sessionId
			local function isHydrateCancelled(): boolean -- 5 equivalent calls inferred from this helper
				if flag then
					return true
				end

				return v63 ~= nil and v63 ~= "" and v7.getCasSessionId() ~= v63
			end

			local function continueAfterSessionReady() -- 2 equivalent calls inferred from this helper
				if isHydrateCancelled() then -- inferred equivalent call
					return
				end

				ref21.current(isHydrateCancelled)
			end

			local function hydrateKnownSession(p: string)
				v7.setCasSessionId(p)

				if not v5 or ref2.current == nil then
					if
						v5
						or not v7.hasLoadedHistory()
						or not (#v7.getMergedHistory(false) > 0)
						or FFlagBuildExperienceModelPicker and not v7.hasObservedModels(false)
					then
						if v7.refreshSession(isHydrateCancelled, true) and not isHydrateCancelled() then -- inferred equivalent call
							continueAfterSessionReady() -- inferred equivalent call
						end
					else
						continueAfterSessionReady() -- inferred equivalent call
					end
				end

				if setState4 ~= nil then
					if flag then
						return
					end

					setState4({
						session = v7,
						sessionId = sessionId,
						universeId = universeId,
						hydrateHistoryWhen = v3,
						isLoading = false
					})
				end
			end

			task.spawn(function()
				-- [DEDUP] synthesized from 3 duplicated terminal regions
				local function deduplicatedTail()
					if setState4 ~= nil then
						if flag then
							return
						end

						setState4({
							session = v7,
							sessionId = sessionId,
							universeId = universeId,
							hydrateHistoryWhen = v3,
							isLoading = false
						})
					end
				end

				local v64 = sessionId

				if v5 and (v64 == nil or v64 == "") then
					v64 = v7.getCasSessionId()
				end

				if v64 ~= nil and v64 ~= "" then
					hydrateKnownSession(v64)
					return
				end

				if FFlagBuildExperienceModelPicker then
					local casSessionId = v7.getCasSessionId()

					if
						casSessionId ~= nil
						and v7.hasLoadedHistory()
						and #v7.getMergedHistory(false) > 0
						and not v7.hasObservedModels(false)
					then
						hydrateKnownSession(casSessionId)
						return
					end
				end

				if
					universeId == nil
					or universeId == 0
					or v7.hasLoadedHistory() and #v7.getMergedHistory(false) > 0
				then
					return deduplicatedTail()
				else
					local sessionFindByUniverse = creatorAgentChatStore.sessionFindByUniverse({
						universeId = universeId,
						sort = "desc",
						application = "build",
						filterByPinForBuild = true
					})

					while sessionFindByUniverse.state(false).status == "pending" do
						if isHydrateCancelled() then -- inferred equivalent call
							break
						end

						task.wait()
					end

					if v5 then
						if isHydrateCancelled() then -- inferred equivalent call
							return
						end

						local casSessionId = v7.getCasSessionId()

						if casSessionId ~= nil and casSessionId ~= "" then
							hydrateKnownSession(casSessionId)
							return
						end
					end

					if isHydrateCancelled() or sessionFindByUniverse.state(false).status ~= "succeeded" then -- inferred equivalent call
						return deduplicatedTail()
					else
						local result = sessionFindByUniverse.state(false).result
						local sessions

						if result ~= nil then
							sessions = result.sessions
						end

						local v65

						if typeof(sessions) == "table" then
							v65 = sessions[1]
						end

						local sessionId2

						if typeof(v65) == "table" then
							sessionId2 = v65.sessionId
						end

						if typeof(sessionId2) == "string" and sessionId2 ~= "" then
							local v66 = {
								universeId = universeId,
								placeId = placeId,
								sessionId = sessionId2,
								accountId = nil
							}
							local accountId2

							if FFlagBuildExperienceModelPicker then
								accountId2 = accountId
							end

							v66.accountId = accountId2
							setState2(v66)
						else
							v7.markHistoryLoaded()
							return deduplicatedTail()
						end
					end
				end
			end)

			return function()
				flag = true
			end
		elseif setState4 ~= nil then
			setState4({
				session = v7,
				sessionId = sessionId,
				universeId = universeId,
				hydrateHistoryWhen = v3,
				isLoading = false
			})
		end
	end, { v7, sessionId, universeId, placeId, creatorAgentChatStore, v3, v5, accountId })

	React.useEffect(function()
		if v7 == nil then
			return
		end

		local v63 = false
		local function refreshKnownSession()
			local v64 = v7.getCasSessionId()

			if (v64 == nil or v64 == "") and sessionId ~= nil and sessionId ~= "" then
				v64 = sessionId
			end

			if v64 == nil or v64 == "" then
				return
			end

			task.spawn(function()
				local function isRefreshCancelled()
					return v63
				end

				if v7.refreshSession(isRefreshCancelled, true) and not v63 then
					ref21.current(function()
						return v63
					end)
				end
			end)
		end

		local connection = MessageBusService:Subscribe(messageId, function(_)
			ref.current = true

			if engineFeature then
				local v64 = v7.getCasSessionId()

				if (v64 == nil or v64 == "") and sessionId ~= nil and sessionId ~= "" then
					v64 = sessionId
				end

				local v65 = FFlagBuildExperiencePrefillSkipsDraftPersist

				if v65 then
					if ref7.current == "" then
						v65 = false
					else
						v65 = ref7.current == ref10.current
					end
				end

				if v64 ~= nil and v64 ~= "" and not v65 then
					local current2 = BuildAppStorage.getChatDraft(v64) or ""
					ref9.current = current2
					ref7.current = current2
					v52(current2)

					if FFlagBuildExperienceInGameShellComposer and ref8 ~= nil and ref8.current ~= nil then
						ref8.current(current2)
					end

					v53(nil)
				end
			end

			refreshKnownSession()
		end, false, true)
		local onUnhideConnection = AppLifecycleObserverService.OnUnhide:Connect(refreshKnownSession)

		return function()
			v63 = true
			connection:Disconnect()
			onUnhideConnection:Disconnect()
		end
	end, { v7, sessionId, ref, ref8 })

	React.useEffect(function()
		if not v3 then
			return
		end

		v58.lockToBottom()
	end, { v3, v5, v7, sessionId, v58 })

	local v63 = React.useCallback(function(current2: string)
		ref7.current = current2
		v52(current2)

		if FFlagBuildExperienceInGameShellComposer and ref8 ~= nil and ref8.current ~= nil then
			ref8.current(current2)
		end

		v53(nil)
	end, { v52, v53 })
	local v64

	if engineFeature then
		v64 = React.useCallback(function()
			if ref11.current ~= nil then
				task.cancel(ref11.current)
				ref11.current = nil
			end
		end, {})
	else
		v64 = nil
	end

	local v65

	if FFlagBuildExperienceNewGameChatDraft then
		v65 = React.useCallback(function()
			local current2 = ref12.current

			if current2 ~= nil and current2 ~= "" then
				return current2
			end

			if v56.current then
				return getNewGameChatDraftKey()
			end

			return nil
		end, {})
	else
		v65 = nil
	end

	local v66

	if engineFeature then
		v66 = React.useCallback(function(current2: string)
			ref9.current = current2
			v64()
			local v67

			if FFlagBuildExperienceNewGameChatDraft then
				v67 = v65()
			else
				v67 = ref12.current
			end

			if v67 == nil or v67 == "" then
				return
			end

			ref11.current = task.delay(0.5, function()
				ref11.current = nil
				BuildAppStorage.setChatDraft(v67, current2)
			end)
		end, { v64, v65 })
	else
		v66 = nil
	end

	local v67

	if engineFeature then
		v67 = React.useCallback(function(current2: string)
			local v68

			if FFlagBuildExperienceNewGameChatDraft then
				v68 = v65()
			else
				v68 = ref12.current
			end

			if v68 == nil or v68 == "" then
				return
			end

			ref9.current = current2
			v64()
			BuildAppStorage.setChatDraft(v68, current2)
		end, { v64, v65 })
	else
		v67 = nil
	end

	local v68

	if engineFeature then
		v68 = React.useCallback(function(p: string, p2: string?)
			local v69

			if FFlagBuildExperienceNewGameChatDraft and v56.current then
				v69 = getNewGameChatDraftKey()
			end

			if v69 ~= nil then
				BuildAppStorage.setChatDraft(v69, "")
			end

			if p2 == nil or p2 == "" or ref9.current ~= p then
				return
			end

			ref9.current = ""
			v64()
			BuildAppStorage.setChatDraft(p2, "")
		end, { v64 })
	else
		v68 = nil
	end

	local setComposerText = React.useCallback(function(p: string)
		v63(p)

		if engineFeature then
			if FFlagBuildExperiencePrefillSkipsDraftPersist then
				local current2 = ref10.current

				if current2 ~= nil and p == current2 then
					return
				end

				ref10.current = nil
			end

			v66(p)
		end
	end, { v63, v66 })
	local setPrefilledComposerText

	if FFlagBuildExperiencePrefillSkipsDraftPersist and engineFeature then
		setPrefilledComposerText = React.useCallback(function(current2: string)
			ref10.current = current2
			v63(current2)
		end, { v63 })
	else
		setPrefilledComposerText = setComposerText
	end

	if FFlagBuildExperienceNewGameChatDraft and engineFeature then
		React.useEffect(function()
			if not v55 or v13 ~= nil and v13 ~= "" then
				return
			end

			local newGameChatDraftKey = getNewGameChatDraftKey()

			if newGameChatDraftKey == nil then
				return
			end

			local current2 = BuildAppStorage.getChatDraft(newGameChatDraftKey) or ""

			if current2 ~= "" and ref7.current == "" then
				ref9.current = current2
				v63(current2)
			end
		end, { v55, v13, v63 })
	end

	local useEffect = React.useEffect
	local function fn()
		if not engineFeature or (v13 == nil or v13 == "") then
			return
		end

		local current2 = ref13.current
		ref13.current = v13
		v64()

		if
			FFlagBuildExperiencePrefillSkipsDraftPersist
			and current2 == nil
			and ref7.current ~= ""
			and ref7.current == ref10.current
		then
			ref9.current = BuildAppStorage.getChatDraft(v13) or ""
		elseif current2 == nil and ref7.current ~= "" then
			ref9.current = ref7.current
			BuildAppStorage.setChatDraft(v13, ref7.current)
		else
			local current3 = BuildAppStorage.getChatDraft(v13) or ""
			ref9.current = current3
			v63(current3)
		end

		return function()
			local v71 = ref11.current ~= nil
			v64()

			if v71 then
				BuildAppStorage.setChatDraft(v13, ref9.current)
			end
		end
	end

	local v72

	if FFlagBuildExperienceModelPicker then
		v72 = v7
	end

	useEffect(fn, { v13, v64, v63, v72 })

	local function commitComposerResourceAttachments(current2) -- 3 equivalent calls inferred from this helper
		ref18.current = current2
		setState12(current2)
		v53(nil)
	end

	local function findComposerResourceAttachmentIndexByUri(p: string)
		for k, v73 in ref18.current do
			if chatTypes.getResourceAttachmentUri(v73) == p then
				return k
			end
		end

		return nil
	end

	local function addComposerResourceAttachment(p)
		local clone = table.clone(ref18.current)
		table.insert(clone, p)
		commitComposerResourceAttachments(clone) -- inferred equivalent call
	end

	local v73

	if FFlagBuildChatPasteAsAttachment then
		v73 = React.useCallback(addComposerResourceAttachment, {})
	end

	local ref22 = React.useRef(commitComposerResourceAttachments)
	ref22.current = commitComposerResourceAttachments
	React.useLayoutEffect(function()
		local current2 = ref19.current

		if current2.universeId ~= data.universeId or current2.placeId ~= data.placeId then
			ref22.current({})
		end

		ref19.current = { universeId = data.universeId, placeId = data.placeId }
	end, { data.universeId, data.placeId })

	local function commitComposerImages(current2) -- 2 equivalent calls inferred from this helper
		ref17.current = current2
		setState11(current2)
	end

	local function hasFailedComposerImage(items): boolean -- 3 equivalent calls inferred from this helper
		for _, item in items do
			if item.uploadStatus == "failed" then
				return true
			end
		end

		return false
	end

	local function updateComposerImage(p, fn2)
		local current2 = ref17.current
		local clone = table.clone(current2)

		for k, v74 in current2 do
			if v74.capture == p then
				clone[k] = fn2(v74)
				commitComposerImages(clone) -- inferred equivalent call
				return clone
			end
		end

		return current2
	end

	local function beginComposerImageUpload(p)
		ref16.current += 1
		local current2 = ref16.current
		ref15.current[p] = current2

		if not hasFailedComposerImage(updateComposerImage(p, function(p2) -- inferred equivalent call
			local clone = table.clone(p2)
			clone.uri = nil
			clone.uploadStatus = "uploading"
			clone.uploadError = nil
			return clone
		end)) then
			v53(nil)
		end

		uploadCaptureAsync(p):andThen(function(p2)
			if ref15.current[p] ~= current2 then
				return
			end

			ref15.current[p] = nil

			if not hasFailedComposerImage(updateComposerImage(p, function(p3) -- inferred equivalent call
				local clone = table.clone(p3)
				clone.uri = `rbxassetid://{p2.assetId}`
				clone.uploadStatus = "uploaded"
				clone.uploadError = nil
				return clone
			end)) then
				v53(nil)
			end
		end):catch(function(uploadError)
			if ref15.current[p] ~= current2 then
				return
			end

			ref15.current[p] = nil
			updateComposerImage(p, function(p2)
				local clone = table.clone(p2)
				clone.uri = nil
				clone.uploadStatus = "failed"
				clone.uploadError = uploadError
				return clone
			end)

			v53(formatted2)
		end)
	end

	local function setComposerImages(list)
		local current2 = ref17.current

		local captures = {}
		local current3 = {}

		for i = 1, math.min(#list, 2) do
			local item = list[i]
			local v75

			if item.capture == nil or item.uri ~= nil or item.uploadStatus ~= nil then
				v75 = item
			else
				v75 = item

				for _, v77 in current2 do
					if v77.capture == item.capture then
						v75 = v77
						break
					end
				end
			end

			if v75.uri == nil or v75.uploadStatus ~= nil then
				if v75.capture ~= nil and v75.uri == nil and v75.uploadStatus == nil then
					v75 = table.clone(v75)
					v75.uploadStatus = "uploading"
					table.insert(captures, v75.capture)
				end
			else
				v75 = table.clone(v75)
				v75.uploadStatus = "uploaded"
			end

			table.insert(current3, v75)
		end

		for _, v75 in current2 do
			local v76 = false

			for _, v78 in current3 do
				if v78.capture == v75.capture then
					v76 = true
					break
				end
			end

			if v76 or v75.capture == nil then
				continue
			end

			ref15.current[v75.capture] = nil
		end

		commitComposerImages(current3) -- inferred equivalent call

		if not hasFailedComposerImage(current3) then -- inferred equivalent call
			v53(nil)
		end

		for _, v75 in captures do
			beginComposerImageUpload(v75)
		end
	end
	local ref23 = React.useRef(setComposerImages)
	ref23.current = setComposerImages

	local function retryComposerImage(p: number)
		local v74 = ref17.current[p]

		if v74 == nil or v74.capture == nil or v74.uploadStatus ~= "failed" then
			return
		end

		beginComposerImageUpload(v74.capture)
	end

	local isComposerSendBlocked = false

	for _, v76 in state11 do
		if v76.uri == nil or v76.uploadStatus == "uploading" or v76.uploadStatus == "failed" then
			isComposerSendBlocked = true
			break
		end
	end

	local v76 = React.useCallback(function(p: number)
		return function(p2: string?, p3: number?)
			if ref4.current == p then
				local current2 = ref3.current
				local v77 = sessionId
				local v78

				if current2 == nil or current2.session ~= v7 then
					v78 = false
				elseif v77 == nil or v77 == "" or current2.sessionId == v77 then
					v78 = true
				elseif current2.sessionId == nil then
					v78 = current2.session.getCasSessionId() == v77
				else
					v78 = false
				end

				if v78 then
					local v79 = false

					if FFlagBuildExperienceAnswerForm then
						local current3 = ref2.current

						if current3 ~= nil then
							local getLocalToolActions = current3.getLocalToolActions
							v79 = next(getLocalToolActions(false).onAnswerSelectedByToolCallId) ~= nil
						end
					end

					if p2 ~= nil and ref7.current == "" and not v79 then
						setComposerText(p2)
					end

					v53((v:Format((creatorAgentChat.getToolResultFailureComposerError(p3)))))
				end
			end
		end
	end, { v7, sessionId, setComposerText, v53, v })

	local v77 = data.onPromptFailure
	local state13

	if FFlagBuildExperienceModelPicker then
		local setState13
		state13, setState13 = React.useState(nil)

		if state13 == nil or state13.owner ~= v7 then
			state13 = nil
		end

		v77 = React.useCallback(function(p: number?, reason)
			if p == CreatorAgentChat.ErrorCodes.OutOfCredits then
				setState13(function(p2)
					return {
						count = not p2 and 1 or p2.count + 1,
						reason = reason,
						owner = v7
					}
				end)
			end

			if data.onPromptFailure ~= nil then
				data.onPromptFailure(p, reason)
			end
		end, { v7, data.onPromptFailure })
	end

	local v78 = React.useCallback(function(p: number, p2, p3: string?, p4, p5, data2)
		if ref4.current ~= p then
			return
		end

		if FFlagBuildExperienceModelPicker and v9 ~= nil and not v9.current then
			GetBuildCreatorCreditRefreshStore(false).settled()
			return
		end

		v21(nil)
		ref6.current = nil
		setState5(nil)

		if FFlagBuildExperienceModelPicker then
			GetBuildCreatorCreditRefreshStore(false).settled()
		end

		if p2 == nil then
			if data2.placeId ~= nil then
				v59(data2.placeId, "Completed")
			end

			v58.scrollToBottomAfterSend()

			local casSessionId = data2.getCasSessionId()

			if casSessionId ~= nil and casSessionId ~= "" then
				if data.createUniverseOnFirstPrompt and sessionId == nil and data2.universeId ~= nil then
					local v79 = {
						universeId = data2.universeId,
						placeId = data2.placeId,
						sessionId = casSessionId
					}

					if FFlagBuildExperienceModelPicker then
						local clone = table.clone(v79)
						clone.accountId = accountId
						setState(clone)
					else
						setState(v79)
					end

					if data.onProjectResolved ~= nil then
						data.onProjectResolved(v79)
					end
				end

				task.spawn(function()
					data2.refreshSession(function(): boolean
						return ref4.current ~= p
					end)
				end)
			end
		else
			if v77 ~= nil then
				v77(p2.errorCode, p2.outOfCreditsReason)
			end

			if data2.placeId ~= nil then
				v59(data2.placeId, "Idle")
			end

			if p4 ~= nil then
				ref23.current(p4)
			end

			if p5 ~= nil then
				ref22.current(p5)
			end

			if p3 ~= nil then
				setComposerText(p3)
				v53((v:Format((creatorAgentChat.getPromptFailureComposerError(p2)))))
			end

			task.spawn(function()
				data2.refreshSession(function(): boolean
					return ref4.current ~= p
				end)
			end)
		end
	end, {
		v9,
		data.createUniverseOnFirstPrompt,
		v77,
		data.onProjectResolved,
		sessionId,
		v59,
		setState,
		accountId,
		v58,
		setComposerText,
		v53,
		v21,
		setState5,
		v
	})

	local ref24 = React.useRef(v3)
	React.useEffect(function()
		local v79 = v3 and not ref24.current
		ref24.current = v3

		if v5 or not v3 or not v79 and not isAssistantResponding and v24 == nil then
			return
		end

		v58.scrollToBottomUnconditionally()
		task.defer(v58.scrollToBottomUnconditionally)
		task.delay(0.15, v58.scrollToBottomUnconditionally)
	end, {
		v3,
		v5,
		isAssistantResponding,
		v24,
		#messages,
		v58
	})

	React.useEffect(function()
		if ref2.current ~= nil then
			local current2 = ref3.current
			local v79 = sessionId
			local v80

			if current2 == nil or current2.session ~= v7 then
				v80 = false
			elseif v79 == nil or v79 == "" or current2.sessionId == v79 then
				v80 = true
			elseif current2.sessionId == nil then
				v80 = current2.session.getCasSessionId() == v79
			else
				v80 = false
			end

			if v80 then
				return
			end
		end

		if not (state6 == nil and v7 ~= nil) then
			return
		end

		local resumeSessionKey = getResumeSessionKey(v7) -- inferred equivalent call

		if resumeSessionKey == nil then
			return
		end

		local function attachResumedTurn(p, current2: number?)
			ref4.current += 1
			local current3 = ref4.current
			ref6.current = current2

			if placeId ~= nil then
				v59(placeId, "Loading")
			end

			local createResumedAssistantTurn = creatorAgentChat.createResumedAssistantTurn

			local function fn2(p2)
				v78(current3, p2, nil, nil, nil, v7)
			end

			local v80

			if current2 ~= nil then
				v80 = current2 - 1
			end

			local resumedAssistantTurn = createResumedAssistantTurn(v7, p, fn2, v80, v76(current3), v2)

			v21(resumedAssistantTurn, v7)
			resumedAssistantTurn.start()
			v58.scrollToBottomUnconditionally()
		end

		if v30.activeTurnState == nil or v30.activeTurnItemIndex == nil or v30.activeTurnState.isDone then
			ref6.current = nil

			local activeTurnHandle = creatorAgentChatStore.getActiveTurnHandle(resumeSessionKey)
			local v79

			if activeTurnHandle ~= nil then
				v79 = activeTurnHandle.state(false)
			end

			local v80

			if activeTurnHandle == nil or v79 == nil then
				v80 = false
			else
				v80 = not v79.isDone
			end

			if (isAssistantResponding or v80) and v80 then
				attachResumedTurn(activeTurnHandle, nil)
			end
		else
			local activeTurnStartSequenceId = v30.activeTurnStartSequenceId

			if ref6.current == activeTurnStartSequenceId and v24 ~= nil then
				return
			end

			local v79 = creatorAgentChatStore.resumeTurnFromHistory(
				resumeSessionKey,
				v30.activeTurnState,
				v30.activeTurnSequenceIds
			)

			if v79 ~= nil then
				attachResumedTurn(v79, activeTurnStartSequenceId)
			end
		end
	end, {
		v30,
		v7,
		sessionId,
		creatorAgentChatStore,
		isAssistantResponding,
		v24,
		placeId,
		v59,
		v78,
		v58,
		v21,
		state6,
		v76,
		v2
	})

	local v79 = React.useCallback(
		function(data2, text: string, p, images, resourceAttachments, current2: number, afterSequenceId: number?, p2: string?, callback, onTerminal, callback2, p3, callback3)
			local function startAdmitted(p4)
				setState5({
					text = text,
					images = images,
					resourceAttachments = resourceAttachments,
					afterSequenceId = afterSequenceId
				})

				local v80 = v32

				local fn2 = engineFeature and p2 ~= nil and function(p5: number?)
					if v80 ~= nil then
						v80(p5)
					end

					v68(p2, data2.getCasSessionId() or sessionId)
				end or v80
				local v81

				if FFlagBuildExperienceRestoreStoppedPrompt and ref14 ~= nil then
					local v82 = ref14
					v81 = function(p5: number?)
						v82.current = current2

						if fn2 ~= nil then
							fn2(p5)
						end
					end
				else
					v81 = fn2
				end

				local fn3 = callback ~= nil and function(p5: number?)
					if v81 ~= nil then
						v81(p5)
					end

					callback(data2.getCasSessionId())
				end or v81

				local fn4 = FFlagBuildExperienceLibrary and callback2 ~= nil and function()
					if engineFeature and p2 ~= nil then
						v68(p2, data2.getCasSessionId() or sessionId)
					end

					callback2(data2.getCasSessionId())
				end or nil
				local v82, v83

				if FFlagBuildExperienceModelPicker and p3 ~= nil then
					local v84 = p3

					v82 = fn3 ~= nil and function(p5: number?)
						if v84.isCurrent() then
							fn3(p5)
						end
					end or fn3

					if fn4 == nil then
						v83 = fn4
					else
						v83 = function()
							if v84.isCurrent() then
								fn4()
							end
						end
					end
				else
					v83 = fn4
					v82 = fn3
				end

				local v84 = nil
				local createLiveAssistantTurn = creatorAgentChat.createLiveAssistantTurn

				local function fn5(p5)
					if FFlagBuildExperienceModelPicker and p3 ~= nil then
						local current3 = p3.isCurrent()
						p3.release()

						if not current3 then
							if ref2.current == v84 and ref4.current == current2 then
								v21(nil)
								ref6.current = nil
								setState5(nil)

								if data2.placeId ~= nil then
									v59(data2.placeId, "Idle")
								end
							end

							if onTerminal ~= nil then
								onTerminal()
							end

							return
						end
					end

					v78(current2, p5, p2, images, resourceAttachments, data2)

					if onTerminal ~= nil then
						onTerminal()
					end
				end
				local v85 = v76(current2)
				local v86

				if FFlagBuildExperienceModelPicker then
					v86 = p4
				end

				local v87

				if FFlagBuildExperienceModelPicker and p4 ~= nil then
					v87 = p4.sessionId
				end

				v84 = createLiveAssistantTurn(
					data2,
					p,
					fn5,
					v85,
					v2,
					v82,
					v83,
					v86,
					v87,
					FFlagBuildExperienceModelPicker and p3 ~= nil and function(): boolean
						return not p3.isCurrent()
					end or nil
				)

				if data2.placeId ~= nil then
					v59(data2.placeId, "Loading")
				end

				v21(v84, data2)
				v58.scrollToBottomAfterSend()
				v84.start()
			end

			if not FFlagBuildExperienceModelPicker then
				startAdmitted(nil)
				return
			end

			local v80 = ref5
			local v81 = setState8
			local v82 = p3

			if not v82 then
				local entry

				if v10 ~= nil then
					entry = v10.entry
				end

				local creatorCreditStore = CreatorCredit.getCreatorCreditStore(false)
				local promptExperiment = CreatorAgentChat.experimentOverride.getPromptExperiment(CreatorAgentChat.experimentOverride.getKey(data2.getCasSessionId()) or v14)
				local v83

				if enabled and v14 ~= nil then
					v83 = CreatorAgentChat.experimentOverride.getInternalSelection(
						CreatorAgentChat.experimentOverride.getKey(data2.getCasSessionId()) or v14,
						false
					)
				end

				v82 = beginBuildModelSend(entry, creatorCreditStore, promptExperiment, v83)
			end

			p3 = v82

			if p3 == nil then
				if onTerminal ~= nil then
					onTerminal()
				end
			else
				local attempt = p3

				local current3 = {
					attempt = attempt,
					started = false,
					onTerminal = onTerminal,
					restoreDraft = callback3
				}
				v80.current = current3
				v81(true)
				local lastTime = os.clock()
				local chatOpenId

				if FFlagBuildExperiencePaywallBlockTelemetry and FFlagBuildExperienceChatOpenId then
					chatOpenId = CreatorAgentChat.chatOpenTelemetry.getChatOpenIdForUniverse(data2.universeId)
				else
					chatOpenId = nil
				end

				task.spawn(function()
					local success, result, v86 = pcall(attempt.prepare, data2)
					local v87 = not attempt.isCurrent() or ref4.current ~= current2

					if v87 or not success or result == nil then
						attempt.release()

						if v80.current == current3 then
							v80.current = nil
							v81(false)
							setState5(nil)
						end

						if v87 then
							if ref4.current == current2 and callback3 ~= nil then
								callback3(true)
							end
						else
							local v88 = LocalizationStrings.CHAT_DEFAULT_FAILURE

							if success and v86 ~= nil then
								if v86.kind == "setup" then
									local getPromptFailureComposerError = creatorAgentChat.getPromptFailureComposerError
									local v89 = {
										errorCode = v86.errorCode,
										isContentPolicy = false,
										setupStage = 0
									}
									local setupStage

									if v86.setupError and v86.setupError.stage ~= "session_load" then
										setupStage = v86.setupError.stage
									end

									v89.setupStage = setupStage
									v88 = getPromptFailureComposerError(v89)
								elseif v86.kind == "unavailable" then
									v88 = LocalizationStrings.MODEL_PICKER_UNAVAILABLE
								elseif v86.kind == "denied" then
									v88 = LocalizationStrings.CHAT_ERROR_OUT_OF_CREDITS
									GetBuildCreatorCreditRefreshStore(false).refresh()
								end

								if v77 ~= nil then
									v77(v86.errorCode, v86.reason)
								end
							end

							if FFlagBuildExperiencePaywallBlockTelemetry then
								local v89 = {
									universeId = data2.universeId,
									placeId = data2.placeId,
									conversationId = data2.getCasSessionId(),
									chatOpenId = chatOpenId
								}

								sendBuildExperienceEvent(
									"SEND_PROMPT_START",
									v89,
									FFlagBuildExperiencePromptIsInExperienceTelemetry and {
										isInExperience = game.GameId == 0 and "false" or "true"
									} or nil
								)

								local getAdmissionFailureTelemetryParameters = creatorAgentChat.getAdmissionFailureTelemetryParameters

								if not success then
									v86 = nil
								end

								local admissionFailureTelemetryParameters = getAdmissionFailureTelemetryParameters(
									v86,
									v88,
									(math.round((os.clock() - lastTime) * 1000))
								)

								if FFlagBuildExperiencePromptIsInExperienceTelemetry then
									admissionFailureTelemetryParameters.isInExperience = game.GameId == 0 and "false"
										or "true"
								end

								sendBuildExperienceEvent("SEND_PROMPT_FAILED", v89, admissionFailureTelemetryParameters)
							end

							if callback3 ~= nil then
								callback3(false)
							end

							v54(v:Format(v88))
						end

						if onTerminal ~= nil then
							onTerminal()
						end
					else
						v81(false)
						current3.started = true
						startAdmitted(result)
					end
				end)
			end
		end,
		{
			v10,
			v14,
			ref5,
			v8,
			setState8,
			v54,
			v,
			v77,
			v78,
			v59,
			v58,
			v21,
			setState5,
			v76,
			v2,
			v32,
			v68,
			sessionId
		}
	)

	local ref25 = React.useRef(v30.latestSequenceId)
	ref25.current = v30.latestSequenceId
	local v81 = useAgentRollbackRequest({
		universeId = universeId,
		placeId = placeId,
		session = v7,
		activeTurnHandleRef = ref2,
		startRollbackTurn = React.useCallback(function(data2, callback, callback2)
			local v81 = v7

			if v81 == nil then
				callback2()
				return
			end

			if FFlagBuildExperienceModelPicker then
				local current2 = ref5.current

				if current2 ~= nil and not current2.started and current2.attempt.isCurrent() then
					callback2()
					return
				end
			end

			v58.captureStickToBottomForSend()
			ref4.current += 1
			local current2 = ref4.current
			setState6(nil)
			local agentRollbackPrompt = buildAgentRollbackPrompt(
				data2.versionNumber,
				data2.noteTitle,
				data2.noteDescription
			)

			v79(v81, agentRollbackPrompt, agentRollbackPrompt, nil, nil, current2, ref25.current, nil, function()
				v58.scrollToBottomUnconditionally()
				callback()
			end, callback2)
		end, { v7, ref5, v58, setState6, v79 })
	})

	React.useLayoutEffect(function()
		if state7 ~= nil then
			local current2 = ref3.current
			local v82 = sessionId
			local v83

			if current2 == nil or current2.session ~= v7 then
				v83 = false
			elseif v82 == nil or v82 == "" or current2.sessionId == v82 then
				v83 = true
			elseif current2.sessionId == nil then
				v83 = current2.session.getCasSessionId() == v82
			else
				v83 = false
			end

			if not v83 then
				local current3 = ref3.current
				ref4.current += 1
				ref6.current = nil

				if v81.stopRequestBeforeReceipt(state7) then
					if current3 ~= nil and current3.session.placeId ~= nil then
						v59(current3.session.placeId, "Idle")
					end
				else
					state7.detach()

					if FFlagBuildExperienceModelPicker then
						local v85 = ref5
						local current4 = v85.current

						if current4 ~= nil and current4.started then
							current4.attempt.unlockSelection()
							v85.current = nil
						end
					end
				end

				v21(nil, nil)
				setState5(nil)
				setState6(nil)
			end
		end
	end, { v7, sessionId, state7, v21, v81, v59, ref5 })

	local v82 = React.useCallback(
		function(text: string, p, images, resourceAttachments, p2: number, afterSequenceId: number?, p3, callback)
			setState5({
				text = text,
				images = images,
				resourceAttachments = resourceAttachments,
				afterSequenceId = afterSequenceId
			})

			local v83 = nil
			local universeId2 = nil

			if FFlagBuildExperienceModelPicker and data.modelSelectionDraftId ~= nil then
				v83 = GetBuildModelSelectionStore(false).retainDraftForCreation(data.modelSelectionDraftId)
			end

			local v84 = setState3
			local v85 = v8
			local entry

			if v10 == nil then
				entry = nil
			else
				entry = v10.entry
			end

			local function canConfigure(): boolean -- 3 equivalent calls inferred from this helper
				return entry ~= nil and entry.getSelection(false) ~= nil
			end

			if v85 ~= nil then
				v85.pending = true
				v84(true)
			end

			local lastTime = os.clock()
			local v86 = nil
			local chatOpenId

			if FFlagBuildExperienceChatOpenId then
				chatOpenId = CreatorAgentChat.chatOpenTelemetry.getChatOpenIdForUniverse(nil)
			else
				chatOpenId = nil
			end

			local v88 = UniverseCreate.getUniverseCreateStore().createUniverse({
				templatePlaceId = getDefaultTemplatePlaceId(),
				isPublish = true
			}):andThen(function(p4)
				if FFlagBuildExperienceModelPicker then
					universeId2 = p4.universeId
				end

				Debug.log("info", "build_experience create_universe succeeded", {
					durationMs = math.floor((os.clock() - lastTime) * 1000 + 0.5),
					universeId = p4.universeId,
					rootPlaceId = p4.rootPlaceId
				})

				if FFlagBuildExperiencePromptFailureTelemetry then
					v86 = { universeId = p4.universeId, placeId = p4.rootPlaceId }
				end

				local v89

				if FFlagBuildExperienceModelPicker then
					v89 = not canConfigure() -- inferred equivalent call
				else
					v89 = ref4.current ~= p2
				end

				if v89 then
					return nil
				end

				local universeConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore()

				return universeConfigurationStore.patchConfiguration(p4.universeId, {
					audiences = { 1 }
				}):andThen(function()
					if FFlagBuildExperienceModelPicker and not canConfigure() then -- inferred equivalent call
						return nil
					end

					return universeConfigurationStore.setTeamCreate(p4.universeId, true)
				end):andThen(function(): nil
					local v90

					if FFlagBuildExperienceModelPicker then
						v90 = not canConfigure() or v85 == nil or not v85.mounted -- inferred equivalent call
					else
						v90 = ref4.current ~= p2
					end

					if v90 then
						return nil
					end

					local v91 = { universeId = p4.universeId, placeId = p4.rootPlaceId }

					if FFlagBuildExperienceModelPicker then
						local clone = table.clone(v91)
						clone.accountId = accountId
						setState(clone)
					else
						setState(v91)
					end

					if data.onProjectResolved ~= nil then
						data.onProjectResolved(v91)
					end

					if p3 ~= nil and not p3.isCurrent() then
						return nil
					end

					local sessionForProject = creatorAgentChatStore.getSessionForProject(
						p4.universeId,
						p4.rootPlaceId,
						sessionId
					)

					if
						enabled
						and (FFlagBuildExperienceModelPicker and CreatorAgentChat.experimentOverride.has(v14) or v15 ~= nil and v15.current)
					then
						sessionForProject.setPendingExperimentKey(v14)
					end

					v79(
						sessionForProject,
						text,
						p,
						images,
						resourceAttachments,
						p2,
						afterSequenceId,
						text,
						nil,
						nil,
						nil,
						p3,
						callback
					)

					return nil
				end)
			end):catch(function(err)
				Debug.log("warn", "build_experience create_or_configure_universe failed", {
					durationMs = math.floor((os.clock() - lastTime) * 1000 + 0.5),
					error = err
				})

				if ref4.current ~= p2 or p3 ~= nil and not p3.isCurrent() then
					return
				end

				if FFlagBuildExperiencePromptFailureTelemetry then
					local v89 = math.round((os.clock() - lastTime) * 1000)
					local v90 = v86 == nil and {} or {
						universeId = v86.universeId,
						placeId = v86.placeId
					}

					local v91 = FFlagBuildExperienceChatOpenId
						and {
							universeId = v90.universeId,
							placeId = v90.placeId,
							chatOpenId = chatOpenId
						}
						or v90

					local v92 = {
						isContentPolicy = "false",
						setupStage = v86 == nil and "create_universe" or "configure_universe",
						errorCopyKey = LocalizationStrings.CHAT_CREATE_UNIVERSE_ERROR,
						elapsedMs = tostring(v89),
						receivedResponse = "false",
						stalled = tostring(chatConstants.PROMPT_STALL_SECONDS * 1000 <= v89)
					}

					v92.failureKind = RequestFailureKind.Unknown

					if typeof(err) == "table" and typeof(err.responseCode) == "number" then
						v92.failureKind = RequestFailureKind.Http
						v92.httpStatusCode = tostring(err.responseCode)
					end

					if FFlagBuildExperiencePromptIsInExperienceTelemetry then
						v92.isInExperience = game.GameId == 0 and "false" or "true"
					end

					sendBuildExperienceEvent(
						"SEND_PROMPT_START",
						v91,
						FFlagBuildExperiencePromptIsInExperienceTelemetry and {
							isInExperience = game.GameId == 0 and "false" or "true"
						} or nil
					)

					sendBuildExperienceEvent("SEND_PROMPT_FAILED", v91, v92)
				end

				v21(nil)
				setState5(nil)
				setComposerText(text)

				if images ~= nil then
					ref23.current(images)
				end

				if resourceAttachments ~= nil then
					ref22.current(resourceAttachments)
				end

				if p3 ~= nil then
					p3.release()

					setState8(false)
				end

				v53(formatted)
			end)

			if FFlagBuildExperienceModelPicker then
				v88:finally(function()
					if v83 ~= nil then
						v83(universeId2)
					end

					if v85 ~= nil then
						v85.pending = false

						if v85.mounted then
							v84(false)
						end
					end
				end)
			end
		end,
		{
			v8,
			v10,
			setState3,
			setState8,
			sessionId,
			creatorAgentChatStore,
			data.onProjectResolved,
			data.modelSelectionDraftId,
			v21,
			setComposerText,
			v53,
			setState,
			accountId,
			setState5,
			v79,
			formatted,
			v14,
			v15
		}
	)

	local sendMessage = React.useCallback(function(callback): boolean
		if not v4 or v8 ~= nil and v8.pending then
			return false
		end

		local text = trimMessage(ref7.current) -- inferred equivalent call

		local current2 = ref17.current
		local current3 = ref18.current

		if text == "" and #current2 == 0 then
			local v85

			if FFlagBuildChatAttachTextFiles then
				v85 = chatTypes.hasEmbeddedResourceAttachment(current3)
			else
				v85 = FFlagBuildChatPasteAsAttachment and pastedTextAttachment.hasPastedText(current3)
			end

			if not v85 then
				setComposerText("")
				return false
			end
		end

		for _, v85 in current2 do
			if v85.uri == nil or v85.uploadStatus == "uploading" or v85.uploadStatus == "failed" then
				return false
			end
		end

		local current4 = ref3.current
		local v85 = sessionId
		local v86

		if current4 == nil or current4.session ~= v7 then
			v86 = false
		elseif v85 == nil or v85 == "" or current4.sessionId == v85 then
			v86 = true
		elseif current4.sessionId == nil then
			v86 = current4.session.getCasSessionId() == v85
		else
			v86 = false
		end

		local current5

		if v86 then
			current5 = ref2.current
		end

		if isAssistantResponding or v5 and current5 ~= nil then
			if #current2 > 0 or #current3 > 0 or (current5 == nil or not current5.trySubmitComposerText(text)) then
				return false
			end

			setComposerText("")

			if ref20.current then
				ref20.current.releaseFocus()
			end

			v58.scrollToBottomAfterSend()
			return true
		else
			local v87

			if data.createUniverseOnFirstPrompt == true then
				v87 = universeId == nil
			else
				v87 = false
			end

			if
				not v87 and v7 == nil
				or placeId ~= nil and agentRollbackRequestStore.getIsPendingForPlaceId(placeId)(false)
			then
				return false
			end

			local function restoreDraft(flag: boolean)
				if flag and (ref7.current ~= "" or #ref17.current > 0 or #ref18.current > 0) then
					return
				end

				setComposerText(text)
				ref23.current(current2)
				ref22.current(current3)
			end

			local attempt

			if FFlagBuildExperienceModelPicker then
				v53(nil)
				local entry

				if v10 ~= nil then
					entry = v10.entry
				end

				local creatorCreditStore = CreatorCredit.getCreatorCreditStore(false)
				local getPromptExperiment = CreatorAgentChat.experimentOverride.getPromptExperiment
				local getKey = CreatorAgentChat.experimentOverride.getKey
				local v89

				if v7 ~= nil then
					v89 = v7.getCasSessionId()
				end

				local promptExperiment = getPromptExperiment(getKey(v89) or v14)
				local v90

				if enabled and v14 ~= nil then
					local getInternalSelection = CreatorAgentChat.experimentOverride.getInternalSelection
					local getKey2 = CreatorAgentChat.experimentOverride.getKey
					local v91

					if v7 ~= nil then
						v91 = v7.getCasSessionId()
					end

					v90 = getInternalSelection(getKey2(v91) or v14, false)
				end

				attempt = beginBuildModelSend(entry, creatorCreditStore, promptExperiment, v90)

				if attempt == nil then
					return false
				end

				ref5.current = { attempt = attempt, started = false, restoreDraft = restoreDraft }

				setState8(true)
			else
				attempt = nil
			end

			v58.captureStickToBottomForSend()
			ref4.current += 1
			local current6 = ref4.current
			setState6(nil)

			if engineFeature then
				v67(text)
			end

			v63("")
			ref23.current({})
			ref22.current({})

			if ref20.current then
				ref20.current.releaseFocus()
			end

			local function startPrompt(p, p2)
				if v87 then
					local latestSequenceId = v30.latestSequenceId
					local v91

					if FFlagBuildExperienceModelPicker then
						v91 = restoreDraft
					end

					v82(text, p, p2, current3, current6, latestSequenceId, attempt, v91)
				else
					local latestSequenceId = v30.latestSequenceId
					local v92

					if FFlagBuildExperienceLibrary then
						v92 = callback
					end

					local v94

					if FFlagBuildExperienceModelPicker then
						v94 = restoreDraft
					end

					v79(v7, text, p, p2, current3, current6, latestSequenceId, text, nil, nil, v92, attempt, v94)
				end
			end

			if #current2 == 0 and #current3 == 0 then
				startPrompt(text, nil)
				return true
			end

			local v90 = {}

			if text ~= "" then
				table.insert(v90, { type = "text", text = text })
			end

			for _, v91 in current3 do
				if v91.type == "resource_link" then
					table.insert(v90, {
						type = v91.type,
						uri = v91.uri,
						name = v91.name,
						mimeType = v91.mimeType
					})
				else
					table.insert(v90, {
						type = v91.type,
						resource = {
							uri = v91.resource.uri,
							text = v91.resource.text,
							blob = nil,
							mimeType = v91.resource.mimeType
						}
					})
				end
			end

			local v91 = {}

			for _, v92 in current2 do
				local uri = v92.uri
				table.insert(v90, { type = "image", uri = uri })
				table.insert(v91, { capture = v92.capture, uri = uri, uploadStatus = "uploaded" })
			end

			startPrompt(v90, v91)
			return true
		end
	end, {
		v4,
		v8,
		v10,
		v14,
		ref5,
		setState8,
		v53,
		v7,
		sessionId,
		universeId,
		placeId,
		isAssistantResponding,
		v5,
		v58,
		setComposerText,
		v63,
		v67,
		v82,
		v79,
		data.createUniverseOnFirstPrompt,
		setState6,
		v30,
		agentRollbackRequestStore
	})

	local useCallback = React.useCallback
	local function fn2()
		if FFlagBuildExperienceModelPicker then
			local v84 = ref5
			local current2 = v84.current

			if current2 ~= nil and not current2.started then
				current2.attempt.release()
				v84.current = nil

				setState8(false)

				if not current2.started then
					ref4.current += 1
					setState5(nil)

					if current2.restoreDraft ~= nil then
						current2.restoreDraft(true)
					end

					if current2.onTerminal ~= nil then
						current2.onTerminal()
					end

					return
				end
			end
		end

		local current2 = ref3.current
		local v84 = sessionId
		local v85

		if current2 == nil or current2.session ~= v7 then
			v85 = false
		elseif v84 == nil or v84 == "" or current2.sessionId == v84 then
			v85 = true
		elseif current2.sessionId == nil then
			v85 = current2.session.getCasSessionId() == v84
		else
			v85 = false
		end

		local current3

		if v85 then
			current3 = ref2.current
		end

		if current3 == nil then
			v81.cancelRequestBeforeTurnStarts()
		elseif FFlagBuildExperienceModelPicker then
			if FFlagBuildExperiencePromptFailureTelemetry and current3.reportUserStop ~= nil then
				current3.reportUserStop()
			end

			current3.stop()
		else
			local current4 = ref4.current
			ref4.current += 1

			if FFlagBuildExperiencePromptFailureTelemetry and current3.reportUserStop ~= nil then
				current3.reportUserStop()
			end

			if not v81.stopRequestBeforeReceipt(current3) then
				current3.stop()
			end

			v21(nil)
			ref6.current = nil

			if
				FFlagBuildExperienceRestoreStoppedPrompt
				and ref14 ~= nil
				and ref14.current ~= current4
				and state5 ~= nil
				and ref7.current == ""
				and v30.isAwaitingUserMessageEcho
			then
				setComposerText(state5.text)

				if state5.images ~= nil and #ref17.current == 0 then
					ref23.current(state5.images)
				end

				if state5.resourceAttachments ~= nil and #ref18.current == 0 then
					ref22.current(state5.resourceAttachments)
				end
			end

			setState5(nil)
			setState6({
				session = v7,
				sessionId = v7.getCasSessionId(),
				startSequenceId = v30.activeTurnStartSequenceId
			})

			if placeId ~= nil then
				v59(placeId, "Idle")
			end
		end
	end

	local v89

	if FFlagBuildExperienceRestoreStoppedPrompt then
		v89 = state5
	end

	local v90

	if FFlagBuildExperienceRestoreStoppedPrompt then
		v90 = setComposerText
	end

	local stopAssistantResponse = useCallback(fn2, {
		ref5,
		setState8,
		v7,
		sessionId,
		placeId,
		v59,
		v21,
		setState5,
		setState6,
		v30,
		v81,
		v89,
		v90
	})

	local v92 = data.autoFocusComposer == nil or data.autoFocusComposer
	local v93

	if data.focusComposerWhen == nil then
		v93 = v92
	else
		v93 = data.focusComposerWhen
	end

	React.useEffect(function()
		if not (v92 and v93) then
			return function() end
		end

		local v94 = false
		local function fn3()
			return v94
		end

		scheduleComposerAutoFocus(ref20, fn3) -- inferred equivalent call
		return function()
			v94 = true
		end
	end, { v92, v93 })

	local launchPlaytest = React.useCallback(function(p: string)
		if placeId == nil then
			return
		end

		local fn3 = game.GameId == 0 and function()
			ref.current = true
		end or nil

		if launchPlaytestWithLoadingState(placeId, p, true, fn3) and fn3 ~= nil then
			ref.current = false
		end
	end, { placeId, ref })
	local localToolActions

	if FFlagBuildExperienceAnswerForm then
		localToolActions = React.useMemo(function()
			local onAnswerSelectedByToolCallId = {}

			for k, v97 in v28.onAnswerSelectedByToolCallId do
				onAnswerSelectedByToolCallId[k] = function(p, p2, flag: boolean?)
					v53(nil)
					v97(p, p2, flag)
				end
			end

			local onAnswerConfirmedByToolCallId = {}

			for k, v98 in v28.onAnswerConfirmedByToolCallId do
				onAnswerConfirmedByToolCallId[k] = function()
					v53(nil)
					v98()
				end
			end

			return {
				onAnswerSelectedByToolCallId = onAnswerSelectedByToolCallId,
				onAnswerConfirmedByToolCallId = onAnswerConfirmedByToolCallId,
				onPlanAcceptedByToolCallId = v28.onPlanAcceptedByToolCallId,
				onDevProductApprovedByToolCallId = v28.onDevProductApprovedByToolCallId,
				onDevProductRejectedByToolCallId = v28.onDevProductRejectedByToolCallId
			}
		end, { v28, v53 })
	else
		localToolActions = v28
	end

	local answerForm

	if FFlagBuildExperienceAnswerForm then
		answerForm = React.useMemo(function()
			return getActiveAnswerForm(activeTurnState, optimisticLocalTools, localToolActions)
		end, { activeTurnState, optimisticLocalTools, localToolActions })
	end

	local submitAnswerText

	if FFlagBuildExperienceAnswerForm then
		submitAnswerText = React.useCallback(function(p: string, p2: string, p3: string)
			local current2 = ref2.current

			if current2 == nil then
				return false
			end

			local current3 = ref3.current
			local v98 = sessionId
			local v99

			if current3 == nil or current3.session ~= v7 then
				v99 = false
			elseif v98 == nil or v98 == "" or current3.sessionId == v98 then
				v99 = true
			elseif current3.sessionId == nil then
				v99 = current3.session.getCasSessionId() == v98
			else
				v99 = false
			end

			if v99 then
				v53(nil)
				return current2.trySubmitAnswerText(p, p2, p3)
			end

			return false
		end, { v7, sessionId, v53 })
	end

	local v98 = {}
	v98.currentSessionId = v13
	v98.internalTesting = internalTesting
	v98.agentSpecVersion = agentSpecVersion
	v98.setAgentSpecVersion = setAgentSpecVersion
	v98.messages = messages
	v98.localToolActions = localToolActions
	v98.answerForm = answerForm
	v98.submitAnswerText = submitAnswerText
	v98.composerText = composerText
	v98.composerErrorText = state9
	v98.fundingFailure = state13
	v98.setComposerText = setComposerText
	v98.setPrefilledComposerText = setPrefilledComposerText
	v98.composerImages = state11
	v98.setComposerImages = setComposerImages
	v98.retryComposerImage = retryComposerImage
	v98.composerResourceAttachments = state12
	v98.findComposerResourceAttachmentIndexByUri = findComposerResourceAttachmentIndexByUri

	if FFlagBuildChatPasteAsAttachment then
		addComposerResourceAttachment = v73
	end

	v98.addComposerResourceAttachment = addComposerResourceAttachment

	function v98.removeComposerResourceAttachmentAtIndex(p: number)
		local clone = table.clone(ref18.current)
		table.remove(clone, p)
		commitComposerResourceAttachments(clone) -- inferred equivalent call
	end

	function v98.clearComposerResourceAttachments()
		commitComposerResourceAttachments({}) -- inferred equivalent call
	end

	local hasPreparedModelSession

	if FFlagBuildExperienceModelPicker then
		if v10 == nil then
			hasPreparedModelSession = false
		else
			hasPreparedModelSession = v10.hasObservedModels
		end
	end

	v98.hasPreparedModelSession = hasPreparedModelSession
	local modelSessionModels

	if FFlagBuildExperienceModelPicker and v10 ~= nil then
		modelSessionModels = v10.models
	end

	v98.modelSessionModels = modelSessionModels

	if not isComposerSendBlocked then
		isComposerSendBlocked = FFlagBuildExperienceModelPicker

		if isComposerSendBlocked then
			isComposerSendBlocked = state3
				or state8
				or (v10 ~= nil and v10.isBusy and true or false) and not isAssistantResponding

			if not isComposerSendBlocked then
				if state9 == nil then
					isComposerSendBlocked = false
				else
					isComposerSendBlocked = not state10
				end
			end
		end
	end

	v98.isComposerSendBlocked = isComposerSendBlocked

	v98.isAssistantResponding = isAssistantResponding
	v98.canStopAssistantResponse = v24 ~= nil or (v48 or FFlagBuildExperienceModelPicker and state8)

	v98.canSendWhileResponding = canSendWhileResponding
	v98.sendMessage = sendMessage
	v98.stopAssistantResponse = stopAssistantResponse
	v98.setScrollingFrame = v58.setScrollingFrame
	local anchorScrollToInstance

	if FFlagBuildExperienceChatAccordionScrollAnchor then
		anchorScrollToInstance = v58.anchorToInstance
	end

	v98.anchorScrollToInstance = anchorScrollToInstance

	v98.textBoxRef = ref20
	v98.clockBinding = clockBinding
	v98.playtestPlaceId = placeId

	if placeId == nil then
		launchPlaytest = nil
	end

	v98.launchPlaytest = launchPlaytest
	v98.hasPublishedTurn = includesPublishTool
	v98.subagentTaskState = subagentTaskState
	v98.isHistoryHydrationComplete = isHistoryHydrationComplete
	v98.isHistoryLoading = isHistoryLoading
	v98.isHistoryExhausted = v45 and not v43
	return v98
end

return useChatSessionCore
