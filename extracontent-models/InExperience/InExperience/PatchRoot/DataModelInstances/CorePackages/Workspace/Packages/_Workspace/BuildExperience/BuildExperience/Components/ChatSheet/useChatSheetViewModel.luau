local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local useBuildModelSelection = require(BuildExperience.Chat.useBuildModelSelection)

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local chatTypes = require(BuildExperience.Chat.chatTypes)
local FFlagBuildExperienceAnswerForm = require(BuildExperience.Flags.FFlagBuildExperienceAnswerForm)
local useChatPlaytestFooter = require(BuildExperience.Chat.useChatPlaytestFooter)
local useBuildPromptDraft = require(BuildExperience.Chat.useBuildPromptDraft)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)

local FFlagBuildExperienceDeveloperProductContext = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local useChatSessionCore = require(BuildExperience.Chat.useChatSessionCore)
local Responsive = require(parent.Responsive)
require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPortal)
local GetAssistantBuildStore = require(BuildExperience.Stores.GetAssistantBuildStore)
local GetCreatorAgentResumeStore = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local getCurrentExperienceProject = require(BuildExperience.utils.getCurrentExperienceProject)
require(script.Parent.ChatSheetView)
local SharedFlags = require(parent.SharedFlags)
local FFlagBuildExperienceAnalytics = SharedFlags.FFlagBuildExperienceAnalytics
local FFlagBuildExperienceInstanceSelection = SharedFlags.FFlagBuildExperienceInstanceSelection

local FFlagBuildExperienceInGameCaptureToChat = SharedFlags.FFlagBuildExperienceInGameCaptureToChat
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local useGamePermissions = require(BuildExperience.useGamePermissions)

local FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt = require(BuildExperience.Flags.FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt)
local getIsBottomSheet = require(BuildExperience.utils.getIsBottomSheet)

local useChatSheetFundingRecovery = require(BuildExperience.Components.ChatSheet.useChatSheetFundingRecovery)

local function noop() end

local function useChatSheetViewModel(data)
	local onClose = data.onClose or noop
	local v = data.isOpen == nil or data.isOpen
	local assistantBuildStore = GetAssistantBuildStore()
	local v2 = SignalsReact.useSignalState(assistantBuildStore.getIsDisabled)
	local v3

	if FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
		v3 = SignalsReact.useSignalState(getIsBottomSheet)
	end

	local state, setState

	if FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
		state, setState = React.useState({ isOpen = false, showsOnlyComposer = false })
	end

	local creatorAgentResumeStore = GetCreatorAgentResumeStore()
	local currentExperienceProject = getCurrentExperienceProject()
	local universeId = data.universeId or currentExperienceProject.universeId
	local placeId = data.placeId or currentExperienceProject.placeId
	local chatPermissions, v4, isChatReadOnly

	if FFlagBuildCheckGamePermissions then
		chatPermissions, v4 = useGamePermissions({ universeId = universeId })

		isChatReadOnly = not chatPermissions.canEditOnBuild
	else
		isChatReadOnly = false
		v4 = false
	end

	local autoFocusComposer = data.autoFocusComposer == true
	local v5 = Responsive.usePreferredInput() == Responsive.Input.Pointer

	local v6 = useChatSessionCore({
		universeId = universeId,
		placeId = placeId,
		sessionId = data.sessionId,
		autoFocusComposer = autoFocusComposer or v5,
		focusComposerWhen = v,
		hydrateHistoryWhen = v,
		sendMessageWhen = not isChatReadOnly,
		onComposerTextChanged = data.onComposerTextChanged
	})

	if FFlagBuildExperienceInGameShellComposer then
		local v7 = #v6.composerImages + #v6.composerResourceAttachments
		local onComposerAttachmentCountChanged = data.onComposerAttachmentCountChanged
		React.useEffect(function()
			if onComposerAttachmentCountChanged ~= nil then
				onComposerAttachmentCountChanged(v7)
			end
		end, { v7, onComposerAttachmentCountChanged })
	end

	local modelPicker

	if FFlagBuildExperienceModelPicker then
		modelPicker = useBuildModelSelection(
			universeId,
			data.modelSelectionDraftId,
			data.modelPicker,
			v6.modelSessionModels,
			v6.hasPreparedModelSession,
			v6.internalTesting
		)
	end

	if FFlagBuildExperienceMonetizationNativeUI then
		local sessionId = data.sessionId
		local setPrefilledComposerText = v6.setPrefilledComposerText
		local sendMessage = v6.sendMessage
		local v7

		if FFlagBuildExperienceDeveloperProductContext then
			v7 = v6
		end

		useBuildPromptDraft(universeId, sessionId, setPrefilledComposerText, sendMessage, v and not v2, v7)
	end

	local v7 = useChatPlaytestFooter(v6, "ChatSheetPlaytestCta")

	if FFlagBuildExperienceInstanceSelection then
		local playButtonStore = GetPlayButtonStore()

		local v8 = SignalsReact.useSignalState(playButtonStore.getPendingResourceAttachment)

		React.useEffect(function()
			if v8 == nil then
				return
			end

			local resourceAttachmentUri = chatTypes.getResourceAttachmentUri(v8)

			if v6.findComposerResourceAttachmentIndexByUri(resourceAttachmentUri) == nil then
				v6.addComposerResourceAttachment(v8)
			end

			playButtonStore.setPendingResourceAttachment(nil)
		end, { v8, v6.addComposerResourceAttachment, v6.findComposerResourceAttachmentIndexByUri })
	end

	if FFlagBuildExperienceInGameCaptureToChat then
		local ref = React.useRef(nil)

		React.useEffect(function()
			if data.captureToAttach == nil or ref.current == data.captureToAttach then
				return
			end

			ref.current = data.captureToAttach
			local clone = table.clone(v6.composerImages)

			if #clone >= 2 then
				table.remove(clone, 1)
			end

			table.insert(clone, { capture = data.captureToAttach })
			v6.setComposerImages(clone)

			if data.onCaptureAttached ~= nil then
				data.onCaptureAttached()
			end
		end, {
			data.captureToAttach,
			data.onCaptureAttached,
			v6.composerImages,
			v6.setComposerImages
		})
	end

	local onOpenChat = noop

	if FFlagBuildExperienceAnalytics then
		local state2, setState2 = React.useState(nil)

		onOpenChat = React.useCallback(function(p: string)
			v6.setComposerText(p)
			setState2(p)
		end, { v6.setComposerText })

		React.useEffect(function()
			if state2 == nil then
				return
			end

			v6.setComposerText(state2)

			if v6.sendMessage() then
				setState2(nil)
			end
		end, { state2, v6.sendMessage, v6.setComposerText })
	end

	React.useEffect(function()
		if v and v2 then
			onClose()
		end
	end, { v, v2, onClose })

	React.useEffect(function()
		if v then
			creatorAgentResumeStore.setActiveTarget({
				universeId = universeId,
				sessionId = data.sessionId
			})

			return function()
				creatorAgentResumeStore.setActiveTarget(nil)
			end
		end

		creatorAgentResumeStore.setActiveTarget(nil)
	end, { creatorAgentResumeStore, v, universeId, data.sessionId })
	local showsOnlyComposer

	if FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
		if v then
			showsOnlyComposer = not state.isOpen or state.showsOnlyComposer

			if showsOnlyComposer then
				if v3 then
					if #v6.messages == 0 then
						showsOnlyComposer = not v6.canStopAssistantResponse
					else
						showsOnlyComposer = false
					end
				else
					showsOnlyComposer = v3
				end
			end
		else
			showsOnlyComposer = state.showsOnlyComposer
		end

		if v ~= state.isOpen or showsOnlyComposer ~= state.showsOnlyComposer then
			setState({ isOpen = v, showsOnlyComposer = showsOnlyComposer })
		end
	else
		showsOnlyComposer = false
	end

	local creatorCreditRecovery

	if FFlagBuildExperienceModelPicker then
		creatorCreditRecovery = useChatSheetFundingRecovery(v6, modelPicker, universeId, placeId, data.sessionId, v)
	end

	local v8 = {}
	v8.isOpen = v
	v8.creatorCreditRecovery = creatorCreditRecovery
	v8.onClose = onClose
	v8.snapPoints = data.snapPoints
	v8.defaultSnapPointIndex = data.defaultSnapPointIndex

	if not FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
		showsOnlyComposer = nil
	end

	v8.showsOnlyComposer = showsOnlyComposer
	v8.messages = v6.messages
	v8.localToolActions = v6.localToolActions
	local answerForm

	if FFlagBuildExperienceAnswerForm then
		answerForm = v6.answerForm
	end

	v8.answerForm = answerForm
	local onSubmitAnswerText

	if FFlagBuildExperienceAnswerForm then
		onSubmitAnswerText = v6.submitAnswerText
	end

	v8.onSubmitAnswerText = onSubmitAnswerText
	v8.clockBinding = v6.clockBinding
	v8.onPlaytest = v7.onPlaytest
	v8.isPlaytestLoading = v7.isPlaytestLoading
	v8.isHistoryLoading = v6.isHistoryLoading or v4
	v8.scrollingFrameRef = v6.setScrollingFrame
	v8.anchorScrollToInstance = v6.anchorScrollToInstance
	v8.modelPicker = modelPicker
	v8.composerText = v6.composerText
	v8.composerErrorText = v6.composerErrorText
	v8.onComposerChanged = v6.setComposerText
	v8.composerImages = v6.composerImages
	v8.onComposerImagesChanged = v6.setComposerImages
	v8.onRetryComposerImage = v6.retryComposerImage
	v8.composerResourceAttachments = v6.composerResourceAttachments
	local onAddComposerResourceAttachment

	if FFlagBuildChatPasteAsAttachment then
		onAddComposerResourceAttachment = v6.addComposerResourceAttachment
	end

	v8.onAddComposerResourceAttachment = onAddComposerResourceAttachment

	v8.onRemoveComposerResourceAttachment = v6.removeComposerResourceAttachmentAtIndex
	v8.isComposerSendBlocked = v6.isComposerSendBlocked
	v8.textBoxRef = v6.textBoxRef
	v8.isAssistantResponding = v6.isAssistantResponding
	v8.canStopAssistantResponse = v6.canStopAssistantResponse
	v8.canSendWhileResponding = v6.canSendWhileResponding
	v8.isChatReadOnly = isChatReadOnly
	v8.chatPermissions = chatPermissions
	v8.onSend = v6.sendMessage
	v8.onStop = v6.stopAssistantResponse
	v8.onOpenChat = onOpenChat
	v8.topBarPillMenuTarget = data.topBarPillMenuTarget
	v8.onComposerSelectionActivated = data.onComposerSelectionActivated
	v8.onComposerCaptureActivated = data.onComposerCaptureActivated
	return v8
end

return useChatSheetViewModel
