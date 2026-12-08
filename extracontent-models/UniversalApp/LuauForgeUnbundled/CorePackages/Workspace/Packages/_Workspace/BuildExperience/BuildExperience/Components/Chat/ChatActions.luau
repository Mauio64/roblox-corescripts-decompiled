require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ModelPicker/ModelPickerTypes")
local FFlagBuildExperienceModelPicker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceModelPicker")
local FFlagBuildExperienceSingleLineComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceSingleLineComposer")
local FFlagBuildEnableFTUXChips = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildEnableFTUXChips")
local fFlagBuildExperienceInGameShellComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceFTUXChipSendGuidance = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipSendGuidance")

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipExhaustedTelemetry")
local FFlagBuildFTUXChipInfiniteScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildFTUXChipInfiniteScroll")
local FFlagBuildChatPasteAsAttachment = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatPasteAsAttachment")
local FFlagBuildChatAttachmentMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatAttachmentMenu")
local FFlagBuildChatAttachTextFiles = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatAttachTextFiles")
local FFlagBuildChatAttachmentsInComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatAttachmentsInComposer")
local FIntBuildChatMaxResourceAttachments = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildChatMaxResourceAttachments")

local FIntBuildChatMaxFilesSnackbarAutoDismissSeconds = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildChatMaxFilesSnackbarAutoDismissSeconds")
local isImageAttachmentSupported = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/isImageAttachmentSupported")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization

local createGalleryCaptureSource = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Moments/createGalleryCaptureSource")

local chatTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local pastedTextAttachment = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/pastedTextAttachment")
local getRemainingResourceAttachments = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/getRemainingResourceAttachments")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local ChatCaptureGalleryContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatCaptureGallery/ChatCaptureGalleryContainer")
local ChatComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatComposer")
local ChatComposerAttachmentRow = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatComposerAttachmentRow")
local ChatImagePreviewList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatImagePreviewList")
local PromptChipGroup = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/PromptChipGroup")
local ChatResourceAttachmentList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatResourceAttachmentList")
local usePickedTextFiles = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/usePickedTextFiles")
local AutoDismissSnackbar = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AutoDismissSnackbar/AutoDismissSnackbar")

local view = Foundation.View
local text = Foundation.Text
local iconName = Foundation.Enums.IconName

local function sendNothing(): boolean
	return false
end

local function ChatActions(props)
	local images = props.images or {}
	local resourceAttachments = props.resourceAttachments or {}
	local promptChips = props.promptChips or {}
	local v5

	if FFlagBuildChatAttachTextFiles then
		v5 = usePickedTextFiles({
			resourceAttachments = resourceAttachments,
			onAddResourceAttachment = props.onAddResourceAttachment
		})
	end

	local v6 = FFlagBuildChatAttachTextFiles and #v5.pendingAttachments > 0
	local v7 = #images > 0
	local v8 = #resourceAttachments > 0 or v6
	local v9 = FFlagBuildEnableFTUXChips and (#promptChips > 0 or props.isPromptChipsLoading == true)

	local v10 = FFlagBuildExperienceFTUXChipSendGuidance and v9 and props.ftuxGuidanceText ~= nil
	local v11 = v8 and (v7 and 3 or 2) or v7 and 2 or 1
	local state, setState = React.useState("unmounted")
	local ref = React.useRef(nil)
	local ref2 = React.useRef(false)
	local v12 = not (props.allowImageAttachments == false) and isImageAttachmentSupported()
	local v13

	if FFlagBuildChatAttachmentMenu then
		local v15 = {
			captures = LocalizationStrings.CHAT_ATTACHMENT_MENU_CAPTURES,
			files = 0,
			maxFiles = 0
		}
		local v16 = if FFlagBuildChatAttachTextFiles then LocalizationStrings.CHAT_ATTACHMENT_MENU_FILES else nil
		v15.files = v16
		v15.maxFiles = FFlagBuildChatAttachTextFiles and {
			LocalizationStrings.CHAT_ATTACHMENT_MAX_FILES,
			limit = FIntBuildChatMaxResourceAttachments
		} or nil
		v13 = useLocalization(v15)
	end

	local function setCapturedImages(items)
		if props.onImagesChanged == nil then
			return
		end

		local v14 = {}

		for k, item in items do
			local v15 = nil

			for k2, image in images do
				if image.capture == item then
					v15 = image
					break
				end
			end

			table.insert(v14, v15 or { capture = item })
		end

		props.onImagesChanged(v14)
	end

	local function openCaptureGallery()
		ref2.current = true
		ref.current = createGalleryCaptureSource(nil, nil, { Enum.CaptureType.Screenshot })
		setState("open")
	end

	local function requestCloseCaptureGallery()
		setState("closing")
	end

	local function confirmCaptureGallery(p2)
		setCapturedImages(p2)
		setState("closing")
	end

	local function handleCaptureGalleryClosed()
		setState("unmounted")
	end

	local function removeImage(p2)
		if props.onImagesChanged == nil then
			return
		end

		local clone = table.clone(images)
		table.remove(clone, p2)
		props.onImagesChanged(clone)
	end

	local v14

	if FFlagBuildChatPasteAsAttachment then
		v14 = React.useMemo(function()
			local onAddResourceAttachment = props.onAddResourceAttachment

			if onAddResourceAttachment == nil then
				return nil
			end

			return function(p2)
				onAddResourceAttachment(pastedTextAttachment.create(p2))
			end
		end, { props.onAddResourceAttachment })
	end

	local captures = {}

	for k, image in images do
		if image.capture ~= nil then
			table.insert(captures, image.capture)
		end
	end

	local v15 = FFlagBuildChatAttachmentMenu and {} or nil

	if FFlagBuildChatAttachTextFiles and v5.pickFiles ~= nil then
		table.insert(v15, {
			id = "files",
			text = v13.files,
			icon = iconName.Page,
			onActivated = v5.pickFiles
		})
	end

	if FFlagBuildChatAttachmentMenu and v12 then
		table.insert(v15, {
			id = "captures",
			text = v13.captures,
			icon = iconName.FrameCamera,
			onActivated = openCaptureGallery
		})
	end

	local v16

	if v8 then
		local createElement = React.createElement
		local v18 = {
			LayoutOrder = 1,
			attachments = resourceAttachments,
			onRemove = props.onRemoveResourceAttachment,
			onActivateAttachment = props.onActivateResourceAttachment,
			pendingAttachments = 0,
			onRemovePendingAttachment = 0,
			isSingleRow = 0,
			testId = "ChatActions.ResourceAttachments"
		}
		local v19 = if FFlagBuildChatAttachTextFiles then v5.pendingAttachments else nil
		v18.pendingAttachments = v19

		local v20 = if FFlagBuildChatAttachTextFiles then v5.removePendingAttachment else nil
		v18.onRemovePendingAttachment = v20

		v18.isSingleRow = FFlagBuildChatAttachmentsInComposer and true or nil
		v16 = createElement(ChatResourceAttachmentList, v18)
	end

	local createElement = React.createElement
	local v18 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-small size-full-0 auto-y"
	}
	local v20

	if FFlagBuildChatAttachTextFiles and v5.maxFilesMessageCount ~= nil then
		v20 = React.createElement(React.Fragment, nil, {
			[`Shown{v5.maxFilesMessageCount}`] = React.createElement(AutoDismissSnackbar, {
				title = v13.maxFiles,
				onClose = v5.dismissMaxFilesMessage,
				autoDismissSeconds = FIntBuildChatMaxFilesSnackbarAutoDismissSeconds,
				testId = "ChatActions.MaxFilesSnackbar"
			})
		})
	end

	local v19 = {
		MaxFilesSnackbar = v20,
		ResourceAttachments = if not FFlagBuildChatAttachmentsInComposer then v16 else nil,
		Images = 0,
		Composer = 0,
		PromptChips = 0,
		FtuxGuidance = 0,
		Gallery = 0
	}

	local v22 = if not (FFlagBuildChatAttachmentsInComposer or not v7) then React.createElement(ChatImagePreviewList, {
		LayoutOrder = v8 and 2 or 1,
		images = images,
		onRemove = removeImage,
		onRetry = props.onRetryImage,
		testId = "ChatActions.Images"
	}) else nil
	v19.Images = v22

	local createElement2 = React.createElement

	local v25 = if FFlagBuildExperienceModelPicker then props.modelPicker else nil
	local v24 = {
		LayoutOrder = v11,
		modelPicker = v25,
		text = props.composerText,
		composerErrorText = 0,
		onChanged = 0,
		placeholder = 0,
		textBoxRef = 0,
		isAssistantResponding = 0,
		canStopAssistantResponse = 0,
		canSendWhileResponding = 0,
		allowsTypingWhileResponding = 0,
		images = 0,
		isSendBlocked = 0,
		isFtuxSendGated = 0,
		isReadOnly = 0,
		tracksExternalText = 0,
		isAttachmentSupported = 0,
		onOpenCaptureGallery = 0,
		attachmentMenuItems = 0,
		attachmentRow = 0,
		onTextPasted = 0,
		hasSendableAttachments = 0,
		onSelectionActivated = 0,
		onCaptureActivated = 0,
		onSend = 0,
		onStop = 0,
		maxLines = 0,
		isSingleLine = 0,
		composerDebug = 0
	}

	local v26 = if FFlagBuildChatAttachTextFiles then props.composerErrorText or v5.errorText else props.composerErrorText
	v24.composerErrorText = v26

	v24.onChanged = props.onComposerChanged
	v24.placeholder = props.placeholder
	v24.textBoxRef = props.textBoxRef
	v24.isAssistantResponding = props.isAssistantResponding
	v24.canStopAssistantResponse = props.canStopAssistantResponse
	v24.canSendWhileResponding = props.canSendWhileResponding
	v24.allowsTypingWhileResponding = props.allowsTypingWhileResponding
	v24.images = images
	v24.isSendBlocked = props.isSendBlocked or v6
	local v27 = if FFlagBuildExperienceFTUXChipSendGuidance then props.isFtuxSendGated else nil
	v24.isFtuxSendGated = v27
	v24.isReadOnly = props.isReadOnly
	v24.tracksExternalText = props.tracksExternalText
	v24.isAttachmentSupported = if not FFlagBuildChatAttachmentMenu then v12 else nil

	if FFlagBuildChatAttachmentMenu then
		openCaptureGallery = nil
	elseif not v12 then
		openCaptureGallery = nil
	end

	v24.onOpenCaptureGallery = openCaptureGallery

	v24.attachmentMenuItems = v15

	local v29 = if FFlagBuildChatAttachmentsInComposer and (v8 or v7) then React.createElement(ChatComposerAttachmentRow, {
		resourceList = v16,
		images = images,
		onRemoveImage = removeImage,
		onRetryImage = props.onRetryImage,
		testId = "ChatActions.Attachments"
	}) else nil
	v24.attachmentRow = v29

	if FFlagBuildChatPasteAsAttachment and not props.isAssistantResponding then
		if not (getRemainingResourceAttachments(resourceAttachments, FFlagBuildChatAttachTextFiles and #v5.pendingAttachments or 0) > 0) then
			v14 = nil
		end
	else
		v14 = nil
	end

	v24.onTextPasted = v14
	local v30

	if FFlagBuildChatPasteAsAttachment then
		if FFlagBuildChatAttachTextFiles then
			v30 = chatTypes.hasEmbeddedResourceAttachment(resourceAttachments)
		else
			v30 = pastedTextAttachment.hasPastedText(resourceAttachments)
		end
	end

	v24.hasSendableAttachments = v30

	local v31 = if fFlagBuildExperienceInGameShellComposer then props.onSelectionActivated else nil
	v24.onSelectionActivated = v31
	local v32 = if fFlagBuildExperienceInGameShellComposer then props.onCaptureActivated else nil
	v24.onCaptureActivated = v32

	local v33 = if v6 then sendNothing else props.onSend
	v24.onSend = v33
	v24.onStop = props.onStop
	v24.maxLines = props.maxLines
	local v34 = if FFlagBuildExperienceSingleLineComposer then props.isSingleLine else nil
	v24.isSingleLine = v34
	v24.composerDebug = props.composerDebug
	v19.Composer = createElement2(ChatComposer, v24)
	local v35

	if v9 then
		local createElement3 = React.createElement
		local v37 = {
			LayoutOrder = v11 + (v10 and 2 or 1),
			promptChips = promptChips,
			isLoading = props.isPromptChipsLoading,
			onActivated = props.onPromptChipActivated,
			onExhausted = 0
		}

		local v38 = if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then props.onPromptChipExhausted else nil
		v37.onExhausted = v38
		v35 = createElement3(PromptChipGroup, v37)
	end

	v19.PromptChips = v35

	local v36 = if v10 then React.createElement(text, {
		LayoutOrder = v11 + 1,
		Text = props.ftuxGuidanceText,
		tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted"
	}) else nil
	v19.FtuxGuidance = v36

	local v37 = if state ~= "unmounted" and ref ~= nil and ref.current ~= nil then React.createElement(ChatCaptureGalleryContainer, {
		captureSource = ref.current,
		initialCaptures = captures,
		isOpen = state == "open",
		maxSelections = 2,
		onClose = handleCaptureGalleryClosed,
		onConfirm = confirmCaptureGallery,
		shouldProgressivelyLoad = ref2.current
	}) else nil
	v19.Gallery = v37
	return createElement(view, v18, v19)
end

return ChatActions
