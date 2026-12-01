require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ModelPicker/ModelPickerTypes")
local FFlagBuildExperienceModelPicker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceModelPicker")
local FFlagBuildExperienceSingleLineComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceSingleLineComposer")
local FFlagBuildEnableFTUXChips = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildEnableFTUXChips")
local FFlagBuildExperienceFTUXChipSendGuidance = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipSendGuidance")

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipExhaustedTelemetry")
local FFlagBuildFTUXChipInfiniteScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildFTUXChipInfiniteScroll")
local isImageAttachmentSupported = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/isImageAttachmentSupported")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local createGalleryCaptureSource = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Moments/createGalleryCaptureSource")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local ChatCaptureGalleryContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatCaptureGallery/ChatCaptureGalleryContainer")
local ChatComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatComposer")
local ChatImagePreviewList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatImagePreviewList")
local PromptChipGroup = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/PromptChipGroup")
local ChatResourceAttachmentList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatResourceAttachmentList")

local view = Foundation.View
local text = Foundation.Text

local function ChatActions(props)
	local images = props.images or {}
	local resourceAttachments = props.resourceAttachments or {}
	local promptChips = props.promptChips or {}
	local v5 = #images > 0
	local v6 = #resourceAttachments > 0
	local v7 = FFlagBuildEnableFTUXChips and (#promptChips > 0 or props.isPromptChipsLoading == true)

	local v8 = FFlagBuildExperienceFTUXChipSendGuidance and v7 and props.ftuxGuidanceText ~= nil
	local v9 = v6 and (v5 and 3 or 2) or v5 and 2 or 1
	local state, setState = React.useState("unmounted")
	local ref = React.useRef(nil)
	local ref2 = React.useRef(false)
	local v10 = not (props.allowImageAttachments == false) and isImageAttachmentSupported()

	local function setCapturedImages(items)
		if props.onImagesChanged == nil then
			return
		end

		local v11 = {}

		for k, item in items do
			local v12 = nil

			for k2, image in images do
				if image.capture == item then
					v12 = image
					break
				end
			end

			table.insert(v11, v12 or { capture = item })
		end

		props.onImagesChanged(v11)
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

	local captures = {}

	for k, image in images do
		if image.capture ~= nil then
			table.insert(captures, image.capture)
		end
	end

	local createElement = React.createElement
	local v12 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-small size-full-0 auto-y"
	}

	local v14 = if v6 then React.createElement(ChatResourceAttachmentList, {
		LayoutOrder = 1,
		attachments = resourceAttachments,
		onRemove = props.onRemoveResourceAttachment,
		onActivateAttachment = props.onActivateResourceAttachment,
		testId = "ChatActions.ResourceAttachments"
	}) else nil

	local v15 = if v5 then React.createElement(ChatImagePreviewList, {
		LayoutOrder = v6 and 2 or 1,
		images = images,
		onRemove = removeImage,
		onRetry = props.onRetryImage,
		testId = "ChatActions.Images"
	}) else nil

	local createElement2 = React.createElement

	local v18 = if FFlagBuildExperienceModelPicker then props.modelPicker else nil
	local v17 = {
		LayoutOrder = v9,
		modelPicker = v18,
		text = props.composerText,
		composerErrorText = props.composerErrorText,
		onChanged = props.onComposerChanged,
		placeholder = props.placeholder,
		textBoxRef = props.textBoxRef,
		isAssistantResponding = props.isAssistantResponding,
		canStopAssistantResponse = props.canStopAssistantResponse,
		canSendWhileResponding = props.canSendWhileResponding,
		allowsTypingWhileResponding = props.allowsTypingWhileResponding,
		images = images,
		isSendBlocked = props.isSendBlocked,
		isFtuxSendGated = 0,
		isReadOnly = 0,
		tracksExternalText = 0,
		isAttachmentSupported = 0,
		onOpenCaptureGallery = 0,
		onSend = 0,
		onStop = 0,
		maxLines = 0,
		isSingleLine = 0,
		composerDebug = 0
	}
	local v19 = if FFlagBuildExperienceFTUXChipSendGuidance then props.isFtuxSendGated else nil
	v17.isFtuxSendGated = v19
	v17.isReadOnly = props.isReadOnly
	v17.tracksExternalText = props.tracksExternalText
	v17.isAttachmentSupported = v10

	if not v10 then
		openCaptureGallery = nil
	end

	v17.onOpenCaptureGallery = openCaptureGallery
	v17.onSend = props.onSend
	v17.onStop = props.onStop
	v17.maxLines = props.maxLines
	local v20 = if FFlagBuildExperienceSingleLineComposer then props.isSingleLine else nil
	v17.isSingleLine = v20
	v17.composerDebug = props.composerDebug
	local v13 = {
		ResourceAttachments = v14,
		Images = v15,
		Composer = createElement2(ChatComposer, v17),
		PromptChips = 0,
		FtuxGuidance = 0,
		Gallery = 0
	}
	local v21

	if v7 then
		local createElement3 = React.createElement
		local v23 = {
			LayoutOrder = v9 + (v8 and 2 or 1),
			promptChips = promptChips,
			isLoading = props.isPromptChipsLoading,
			onActivated = props.onPromptChipActivated,
			onExhausted = 0
		}

		local v24 = if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then props.onPromptChipExhausted else nil
		v23.onExhausted = v24
		v21 = createElement3(PromptChipGroup, v23)
	end

	v13.PromptChips = v21

	local v22 = if v8 then React.createElement(text, {
		LayoutOrder = v9 + 1,
		Text = props.ftuxGuidanceText,
		tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted"
	}) else nil
	v13.FtuxGuidance = v22

	local v23 = if state ~= "unmounted" and ref ~= nil and ref.current ~= nil then React.createElement(ChatCaptureGalleryContainer, {
		captureSource = ref.current,
		initialCaptures = captures,
		isOpen = state == "open",
		maxSelections = 2,
		onClose = handleCaptureGalleryClosed,
		onConfirm = confirmCaptureGallery,
		shouldProgressivelyLoad = ref2.current
	}) else nil
	v13.Gallery = v23
	return createElement(view, v12, v13)
end

return ChatActions
