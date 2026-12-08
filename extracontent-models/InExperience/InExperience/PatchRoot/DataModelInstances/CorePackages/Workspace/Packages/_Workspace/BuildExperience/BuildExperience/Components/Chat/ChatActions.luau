local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceSingleLineComposer = require(BuildExperience.Flags.FFlagBuildExperienceSingleLineComposer)
local FFlagBuildEnableFTUXChips = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local SharedFlags = require(parent.SharedFlags)
local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceFTUXChipSendGuidance = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachmentMenu = require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachmentsInComposer = require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)
local FIntBuildChatMaxResourceAttachments = require(BuildExperience.Flags.FIntBuildChatMaxResourceAttachments)

local FIntBuildChatMaxFilesSnackbarAutoDismissSeconds = require(BuildExperience.Flags.FIntBuildChatMaxFilesSnackbarAutoDismissSeconds)
local isImageAttachmentSupported = require(BuildExperience.utils.isImageAttachmentSupported)

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local createGalleryCaptureSource = require(parent.Moments.createGalleryCaptureSource)

local chatTypes = require(BuildExperience.Chat.chatTypes)
local pastedTextAttachment = require(BuildExperience.Chat.pastedTextAttachment)
local getRemainingResourceAttachments = require(BuildExperience.Chat.getRemainingResourceAttachments)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local ChatCaptureGalleryContainer = require(script.Parent.ChatCaptureGallery.ChatCaptureGalleryContainer)
local ChatComposer = require(script.Parent.ChatComposer)
local ChatComposerAttachmentRow = require(script.Parent.ChatComposerAttachmentRow)
local ChatImagePreviewList = require(script.Parent.ChatImagePreviewList)
local PromptChipGroup = require(script.Parent.PromptChipGroup)
local ChatResourceAttachmentList = require(script.Parent.ChatResourceAttachmentList)
local usePickedTextFiles = require(script.Parent.usePickedTextFiles)
local AutoDismissSnackbar = require(BuildExperience.Components.AutoDismissSnackbar.AutoDismissSnackbar)

local View = Foundation.View
local Text = Foundation.Text
local IconName = Foundation.Enums.IconName

local function sendNothing(): boolean
	return false
end

local function ChatActions(props)
	local images = props.images or {}
	local resourceAttachments = props.resourceAttachments or {}
	local promptChips = props.promptChips or {}
	local v

	if FFlagBuildChatAttachTextFiles then
		v = usePickedTextFiles({
			resourceAttachments = resourceAttachments,
			onAddResourceAttachment = props.onAddResourceAttachment
		})
	end

	local v2 = FFlagBuildChatAttachTextFiles and #v.pendingAttachments > 0
	local v3 = #images > 0
	local v4 = #resourceAttachments > 0 or v2
	local v5 = FFlagBuildEnableFTUXChips and (#promptChips > 0 or props.isPromptChipsLoading == true)

	local v6 = FFlagBuildExperienceFTUXChipSendGuidance and v5 and props.ftuxGuidanceText ~= nil
	local layoutOrder = v4 and (v3 and 3 or 2) or v3 and 2 or 1
	local state, setState = React.useState("unmounted")
	local ref = React.useRef(nil)
	local ref2 = React.useRef(false)
	local v7

	if props.allowImageAttachments == false then
		v7 = false
	else
		v7 = isImageAttachmentSupported()
	end

	local v8

	if FFlagBuildChatAttachmentMenu then
		local v9 = {
			captures = LocalizationStrings.CHAT_ATTACHMENT_MENU_CAPTURES,
			files = 0,
			maxFiles = 0
		}
		local files

		if FFlagBuildChatAttachTextFiles then
			files = LocalizationStrings.CHAT_ATTACHMENT_MENU_FILES
		end

		v9.files = files
		v9.maxFiles = FFlagBuildChatAttachTextFiles and {
			LocalizationStrings.CHAT_ATTACHMENT_MAX_FILES,
			limit = FIntBuildChatMaxResourceAttachments
		} or nil
		v8 = useLocalization(v9)
	end

	local function setCapturedImages(items)
		if props.onImagesChanged == nil then
			return
		end

		local v9 = {}

		for _, item in items do
			local v10 = nil

			for _, image in images do
				if image.capture == item then
					v10 = image
					break
				end
			end

			table.insert(v9, v10 or { capture = item })
		end

		props.onImagesChanged(v9)
	end

	local function openCaptureGallery()
		ref2.current = true
		ref.current = createGalleryCaptureSource(nil, nil, { Enum.CaptureType.Screenshot })
		setState("open")
	end

	local function requestCloseCaptureGallery() -- 1 equivalent call inferred from this helper
		setState("closing")
	end

	local function confirmCaptureGallery(p)
		setCapturedImages(p)
		requestCloseCaptureGallery() -- inferred equivalent call
	end

	local function handleCaptureGalleryClosed()
		setState("unmounted")
	end

	local function removeImage(p: number)
		if props.onImagesChanged == nil then
			return
		end

		local clone = table.clone(images)
		table.remove(clone, p)
		props.onImagesChanged(clone)
	end

	local onTextPasted

	if FFlagBuildChatPasteAsAttachment then
		onTextPasted = React.useMemo(function()
			local onAddResourceAttachment = props.onAddResourceAttachment

			if onAddResourceAttachment == nil then
				return nil
			end

			return function(p: string)
				onAddResourceAttachment(pastedTextAttachment.create(p))
			end
		end, { props.onAddResourceAttachment })
	end

	local captures = {}

	for _, image in images do
		if image.capture ~= nil then
			table.insert(captures, image.capture)
		end
	end

	local attachmentMenuItems = FFlagBuildChatAttachmentMenu and {} or nil

	if FFlagBuildChatAttachTextFiles and v.pickFiles ~= nil then
		table.insert(attachmentMenuItems, {
			id = "files",
			text = v8.files,
			icon = IconName.Page,
			onActivated = v.pickFiles
		})
	end

	if FFlagBuildChatAttachmentMenu and v7 then
		table.insert(attachmentMenuItems, {
			id = "captures",
			text = v8.captures,
			icon = IconName.FrameCamera,
			onActivated = openCaptureGallery
		})
	end

	local resourceList

	if v4 then
		local createElement = React.createElement
		local v9 = {
			LayoutOrder = 1,
			attachments = resourceAttachments,
			onRemove = props.onRemoveResourceAttachment,
			onActivateAttachment = props.onActivateResourceAttachment,
			pendingAttachments = 0,
			onRemovePendingAttachment = 0,
			isSingleRow = 0,
			testId = "ChatActions.ResourceAttachments"
		}
		local pendingAttachments

		if FFlagBuildChatAttachTextFiles then
			pendingAttachments = v.pendingAttachments
		end

		v9.pendingAttachments = pendingAttachments
		local onRemovePendingAttachment

		if FFlagBuildChatAttachTextFiles then
			onRemovePendingAttachment = v.removePendingAttachment
		end

		v9.onRemovePendingAttachment = onRemovePendingAttachment

		v9.isSingleRow = FFlagBuildChatAttachmentsInComposer and true or nil
		resourceList = createElement(ChatResourceAttachmentList, v9)
	end

	local createElement = React.createElement
	local v9 = { LayoutOrder = props.LayoutOrder, tag = "col gap-small size-full-0 auto-y" }
	local maxFilesSnackbar

	if FFlagBuildChatAttachTextFiles and v.maxFilesMessageCount ~= nil then
		maxFilesSnackbar = React.createElement(React.Fragment, nil, {
			[`Shown{v.maxFilesMessageCount}`] = React.createElement(AutoDismissSnackbar, {
				title = v8.maxFiles,
				onClose = v.dismissMaxFilesMessage,
				autoDismissSeconds = FIntBuildChatMaxFilesSnackbarAutoDismissSeconds,
				testId = "ChatActions.MaxFilesSnackbar"
			})
		})
	end

	local resourceAttachments2

	if not FFlagBuildChatAttachmentsInComposer then
		resourceAttachments2 = resourceList
	end

	local images2

	if not (FFlagBuildChatAttachmentsInComposer or not v3) then
		images2 = React.createElement(ChatImagePreviewList, {
			LayoutOrder = v4 and 2 or 1,
			images = images,
			onRemove = removeImage,
			onRetry = props.onRetryImage,
			testId = "ChatActions.Images"
		})
	end

	local createElement2 = React.createElement
	local modelPicker

	if FFlagBuildExperienceModelPicker then
		modelPicker = props.modelPicker
	end

	local v10 = {
		LayoutOrder = layoutOrder,
		modelPicker = modelPicker,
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
	local composerErrorText

	if FFlagBuildChatAttachTextFiles then
		composerErrorText = props.composerErrorText or v.errorText
	else
		composerErrorText = props.composerErrorText
	end

	v10.composerErrorText = composerErrorText

	v10.onChanged = props.onComposerChanged
	v10.placeholder = props.placeholder
	v10.textBoxRef = props.textBoxRef
	v10.isAssistantResponding = props.isAssistantResponding
	v10.canStopAssistantResponse = props.canStopAssistantResponse
	v10.canSendWhileResponding = props.canSendWhileResponding
	v10.allowsTypingWhileResponding = props.allowsTypingWhileResponding
	v10.images = images
	v10.isSendBlocked = props.isSendBlocked or v2
	local isFtuxSendGated

	if FFlagBuildExperienceFTUXChipSendGuidance then
		isFtuxSendGated = props.isFtuxSendGated
	end

	v10.isFtuxSendGated = isFtuxSendGated
	v10.isReadOnly = props.isReadOnly
	v10.tracksExternalText = props.tracksExternalText
	local isAttachmentSupported

	if not FFlagBuildChatAttachmentMenu then
		isAttachmentSupported = v7
	end

	v10.isAttachmentSupported = isAttachmentSupported

	if FFlagBuildChatAttachmentMenu then
		openCaptureGallery = nil
	elseif not v7 then
		openCaptureGallery = nil
	end

	v10.onOpenCaptureGallery = openCaptureGallery

	v10.attachmentMenuItems = attachmentMenuItems
	local attachmentRow

	if FFlagBuildChatAttachmentsInComposer and (v4 or v3) then
		attachmentRow = React.createElement(ChatComposerAttachmentRow, {
			resourceList = resourceList,
			images = images,
			onRemoveImage = removeImage,
			onRetryImage = props.onRetryImage,
			testId = "ChatActions.Attachments"
		})
	end

	v10.attachmentRow = attachmentRow

	if FFlagBuildChatPasteAsAttachment and not props.isAssistantResponding then
		if not (getRemainingResourceAttachments(
			resourceAttachments,
			FFlagBuildChatAttachTextFiles and #v.pendingAttachments or 0
		) > 0) then
			onTextPasted = nil
		end
	else
		onTextPasted = nil
	end

	v10.onTextPasted = onTextPasted
	local hasSendableAttachments

	if FFlagBuildChatPasteAsAttachment then
		if FFlagBuildChatAttachTextFiles then
			hasSendableAttachments = chatTypes.hasEmbeddedResourceAttachment(resourceAttachments)
		else
			hasSendableAttachments = pastedTextAttachment.hasPastedText(resourceAttachments)
		end
	end

	v10.hasSendableAttachments = hasSendableAttachments
	local onSelectionActivated

	if FFlagBuildExperienceInGameShellComposer then
		onSelectionActivated = props.onSelectionActivated
	end

	v10.onSelectionActivated = onSelectionActivated
	local onCaptureActivated

	if FFlagBuildExperienceInGameShellComposer then
		onCaptureActivated = props.onCaptureActivated
	end

	v10.onCaptureActivated = onCaptureActivated

	local onSend = if v2 then sendNothing else props.onSend
	v10.onSend = onSend
	v10.onStop = props.onStop
	v10.maxLines = props.maxLines
	local isSingleLine

	if FFlagBuildExperienceSingleLineComposer then
		isSingleLine = props.isSingleLine
	end

	v10.isSingleLine = isSingleLine
	v10.composerDebug = props.composerDebug
	local v11 = {
		MaxFilesSnackbar = maxFilesSnackbar,
		ResourceAttachments = resourceAttachments2,
		Images = images2,
		Composer = createElement2(ChatComposer, v10),
		PromptChips = 0,
		FtuxGuidance = 0,
		Gallery = 0
	}
	local promptChips2

	if v5 then
		local createElement3 = React.createElement
		local v12 = {
			LayoutOrder = layoutOrder + (v6 and 2 or 1),
			promptChips = promptChips,
			isLoading = props.isPromptChipsLoading,
			onActivated = props.onPromptChipActivated,
			onExhausted = 0
		}
		local onExhausted

		if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then
			onExhausted = props.onPromptChipExhausted
		end

		v12.onExhausted = onExhausted
		promptChips2 = createElement3(PromptChipGroup, v12)
	end

	v11.PromptChips = promptChips2
	local ftuxGuidance

	if v6 then
		ftuxGuidance = React.createElement(Text, {
			LayoutOrder = layoutOrder + 1,
			Text = props.ftuxGuidanceText,
			tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted"
		})
	end

	v11.FtuxGuidance = ftuxGuidance
	local gallery

	if not (state == "unmounted" or ref == nil or ref.current == nil) then
		gallery = React.createElement(ChatCaptureGalleryContainer, {
			captureSource = ref.current,
			initialCaptures = captures,
			isOpen = state == "open",
			maxSelections = 2,
			onClose = handleCaptureGalleryClosed,
			onConfirm = confirmCaptureGallery,
			shouldProgressivelyLoad = ref2.current
		})
	end

	v11.Gallery = gallery
	return createElement(View, v9, v11)
end

return ChatActions
