require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ModelPicker/ModelPickerTypes")
local FFlagBuildExperienceModelPicker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceModelPicker")
local FFlagBuildChatPasteAsAttachment = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatPasteAsAttachment")
local useBuildModelSelection = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useBuildModelSelection")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")

local chatTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local FFlagBuildExperienceAnswerForm = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAnswerForm")
local useChatPlaytestFooter = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useChatPlaytestFooter")
local useBuildPromptDraft = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useBuildPromptDraft")
local FFlagBuildExperienceMonetizationNativeUI = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMonetizationNativeUI")

local FFlagBuildExperienceDeveloperProductContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceDeveloperProductContext")
local useChatSessionCore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useChatSessionCore")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Responsive")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildPillMenu/BuildPillMenuPortal")
local GetAssistantBuildStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetAssistantBuildStore")
local GetCreatorAgentResumeStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetCreatorAgentResumeStore")
local GetPlayButtonStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetPlayButtonStore")
local getCurrentExperienceProject = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/getCurrentExperienceProject")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ChatSheet/ChatSheetView")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags")
local fFlagBuildExperienceAnalytics = SharedFlags.FFlagBuildExperienceAnalytics
local fFlagBuildExperienceInstanceSelection = SharedFlags.FFlagBuildExperienceInstanceSelection

local fFlagBuildExperienceInGameCaptureToChat = SharedFlags.FFlagBuildExperienceInGameCaptureToChat
local FFlagBuildCheckGamePermissions = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildCheckGamePermissions")
local fFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local useGamePermissions = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/useGamePermissions")

local FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt")
local getIsBottomSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/getIsBottomSheet")

local useChatSheetFundingRecovery = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ChatSheet/useChatSheetFundingRecovery")

local function noop() end

local function useChatSheetViewModel(data)
	local onClose = data.onClose or noop
	local v5 = data.isOpen == nil or data.isOpen
	local v6 = GetAssistantBuildStore()
	local v7 = SignalsReact.useSignalState(v6.getIsDisabled)

	local v8 = if FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then SignalsReact.useSignalState(getIsBottomSheet) else nil
	local state, setState

	if FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
		state, setState = React.useState({ isOpen = false, showsOnlyComposer = false })
	end

	local v9 = GetCreatorAgentResumeStore()
	local v10 = getCurrentExperienceProject()
	local universeId = data.universeId or v10.universeId
	local placeId = data.placeId or v10.placeId
	local v11, v12, v13

	if FFlagBuildCheckGamePermissions then
		v11, v12 = useGamePermissions({ universeId = universeId })

		v13 = not v11.canEditOnBuild
	else
		v13 = false
		v12 = false
	end

	local autoFocusComposer = data.autoFocusComposer == true
	local v14 = Responsive.usePreferredInput() == Responsive.Input.Pointer

	local v15 = useChatSessionCore({
		universeId = universeId,
		placeId = placeId,
		sessionId = data.sessionId,
		autoFocusComposer = autoFocusComposer or v14,
		focusComposerWhen = v5,
		hydrateHistoryWhen = v5,
		sendMessageWhen = not v13,
		onComposerTextChanged = data.onComposerTextChanged
	})

	if fFlagBuildExperienceInGameShellComposer then
		local v16 = #v15.composerImages + #v15.composerResourceAttachments
		local onComposerAttachmentCountChanged = data.onComposerAttachmentCountChanged
		React.useEffect(function()
			if onComposerAttachmentCountChanged ~= nil then
				onComposerAttachmentCountChanged(v16)
			end
		end, { v16, onComposerAttachmentCountChanged })
	end

	local v16

	if FFlagBuildExperienceModelPicker then
		v16 = useBuildModelSelection(
			universeId,
			data.modelSelectionDraftId,
			data.modelPicker,
			v15.modelSessionModels,
			v15.hasPreparedModelSession,
			v15.internalTesting
		)
	end

	if FFlagBuildExperienceMonetizationNativeUI then
		useBuildPromptDraft(
			universeId,
			data.sessionId,
			v15.setPrefilledComposerText,
			v15.sendMessage,
			v5 and not v7,
			if FFlagBuildExperienceDeveloperProductContext then v15 else nil
		)
	end

	local v17 = useChatPlaytestFooter(v15, "ChatSheetPlaytestCta")

	if fFlagBuildExperienceInstanceSelection then
		local v18 = GetPlayButtonStore()

		local v19 = SignalsReact.useSignalState(v18.getPendingResourceAttachment)

		React.useEffect(function()
			if v19 == nil then
				return
			end

			local resourceAttachmentUri = chatTypes.getResourceAttachmentUri(v19)

			if v15.findComposerResourceAttachmentIndexByUri(resourceAttachmentUri) == nil then
				v15.addComposerResourceAttachment(v19)
			end

			v18.setPendingResourceAttachment(nil)
		end, { v19, v15.addComposerResourceAttachment, v15.findComposerResourceAttachmentIndexByUri })
	end

	if fFlagBuildExperienceInGameCaptureToChat then
		local ref = React.useRef(nil)

		React.useEffect(function()
			if data.captureToAttach == nil or ref.current == data.captureToAttach then
				return
			end

			ref.current = data.captureToAttach
			local clone = table.clone(v15.composerImages)

			if #clone >= 2 then
				table.remove(clone, 1)
			end

			table.insert(clone, { capture = data.captureToAttach })
			v15.setComposerImages(clone)

			if data.onCaptureAttached ~= nil then
				data.onCaptureAttached()
			end
		end, {
			data.captureToAttach,
			data.onCaptureAttached,
			v15.composerImages,
			v15.setComposerImages
		})
	end

	local v18 = noop

	if fFlagBuildExperienceAnalytics then
		local state2, setState2 = React.useState(nil)

		v18 = React.useCallback(function(p2)
			v15.setComposerText(p2)
			setState2(p2)
		end, { v15.setComposerText })

		React.useEffect(function()
			if state2 == nil then
				return
			end

			v15.setComposerText(state2)

			if v15.sendMessage() then
				setState2(nil)
			end
		end, { state2, v15.sendMessage, v15.setComposerText })
	end

	React.useEffect(function()
		if v5 and v7 then
			onClose()
		end
	end, { v5, v7, onClose })

	React.useEffect(function()
		if v5 then
			v9.setActiveTarget({ universeId = universeId, sessionId = data.sessionId })

			return function()
				v9.setActiveTarget(nil)
			end
		end

		v9.setActiveTarget(nil)
	end, { v9, v5, universeId, data.sessionId })
	local v19

	if FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
		if v5 then
			v19 = not state.isOpen or state.showsOnlyComposer

			if v19 then
				v19 = if v8 then #v15.messages == 0 and not v15.canStopAssistantResponse else v8
			end
		else
			v19 = state.showsOnlyComposer
		end

		if v5 ~= state.isOpen or v19 ~= state.showsOnlyComposer then
			setState({ isOpen = v5, showsOnlyComposer = v19 })
		end
	else
		v19 = false
	end

	local v20 = if FFlagBuildExperienceModelPicker then useChatSheetFundingRecovery(v15, v16, universeId, placeId, data.sessionId, v5) else nil

	local v21 = {}
	v21.isOpen = v5
	v21.creatorCreditRecovery = v20
	v21.onClose = onClose
	v21.snapPoints = data.snapPoints
	v21.defaultSnapPointIndex = data.defaultSnapPointIndex

	if not FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
		v19 = nil
	end

	v21.showsOnlyComposer = v19
	v21.messages = v15.messages
	v21.localToolActions = v15.localToolActions
	local v22 = if FFlagBuildExperienceAnswerForm then v15.answerForm else nil
	v21.answerForm = v22
	local v23 = if FFlagBuildExperienceAnswerForm then v15.submitAnswerText else nil
	v21.onSubmitAnswerText = v23
	v21.clockBinding = v15.clockBinding
	v21.onPlaytest = v17.onPlaytest
	v21.isPlaytestLoading = v17.isPlaytestLoading
	v21.isHistoryLoading = v15.isHistoryLoading or v12
	v21.scrollingFrameRef = v15.setScrollingFrame
	v21.anchorScrollToInstance = v15.anchorScrollToInstance
	v21.modelPicker = v16
	v21.composerText = v15.composerText
	v21.composerErrorText = v15.composerErrorText
	v21.onComposerChanged = v15.setComposerText
	v21.composerImages = v15.composerImages
	v21.onComposerImagesChanged = v15.setComposerImages
	v21.onRetryComposerImage = v15.retryComposerImage
	v21.composerResourceAttachments = v15.composerResourceAttachments

	local v24 = if FFlagBuildChatPasteAsAttachment then v15.addComposerResourceAttachment else nil
	v21.onAddComposerResourceAttachment = v24

	v21.onRemoveComposerResourceAttachment = v15.removeComposerResourceAttachmentAtIndex
	v21.isComposerSendBlocked = v15.isComposerSendBlocked
	v21.textBoxRef = v15.textBoxRef
	v21.isAssistantResponding = v15.isAssistantResponding
	v21.canStopAssistantResponse = v15.canStopAssistantResponse
	v21.canSendWhileResponding = v15.canSendWhileResponding
	v21.isChatReadOnly = v13
	v21.chatPermissions = v11
	v21.onSend = v15.sendMessage
	v21.onStop = v15.stopAssistantResponse
	v21.onOpenChat = v18
	v21.topBarPillMenuTarget = data.topBarPillMenuTarget
	v21.onComposerSelectionActivated = data.onComposerSelectionActivated
	v21.onComposerCaptureActivated = data.onComposerCaptureActivated
	return v21
end

return useChatSheetViewModel
