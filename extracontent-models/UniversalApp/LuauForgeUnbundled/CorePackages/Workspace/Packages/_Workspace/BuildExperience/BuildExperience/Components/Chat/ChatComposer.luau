require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ModelPicker/ModelPickerTypes")
local FFlagBuildExperienceModelPicker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceModelPicker")
local FFlagBuildExperienceSingleLineComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceSingleLineComposer")
local fFlagBuildExperienceLibrary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagBuildExperienceLibrary
local fFlagBuildExperienceInGameShellComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceFTUXChipSendGuidance = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipSendGuidance")
local FFlagBuildChatPasteAsAttachment = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatPasteAsAttachment")
local FFlagBuildChatAttachmentMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatAttachmentMenu")
local FFlagBuildChatAttachmentsInComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatAttachmentsInComposer")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Signals")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")

local v5 = if FFlagBuildExperienceModelPicker then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ModelPicker/ModelPickerContainer") else nil

local ChatActionsRow = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatActionsRow")
local ChatAttachmentMenuContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentMenuContainer")
local v6 = if require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceUseCommonTextArea") then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/AppBlox").Composer else require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/FoundationFork/TextArea")
local useReleaseFocusOnDownSwipe = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useReleaseFocusOnDownSwipe")
local splitPastedText = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/splitPastedText")

local iconButton = Foundation.IconButton
local educationalTooltip = Foundation.EducationalTooltip
local view = Foundation.View

local buttonVariant = Foundation.Enums.ButtonVariant
local iconName = Foundation.Enums.IconName
local inputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens

local function trimMessage(value)
	return string.gsub(value, "^%s*(.-)%s*$", "%1")
end

local function releaseFocusThen(p2, callback)
	return function()
		if p2 ~= nil and p2.current ~= nil then
			p2.current.releaseFocus()
		end

		callback()
	end
end

local function ChatComposer(props)
	local v7 = useTokens()
	local ref = React.useRef(nil)
	local v8 = React.useMemo(function()
		local value = props.text:getValue()
		local v9 = string.gsub(value, "^%s*(.-)%s*$", "%1") == ""

		local signal, v10 = Signals.createSignal(v9)
		return { getIsComposerEmpty = signal, setIsComposerEmpty = v10 }
	end, { props.text })

	local v9 = props.isAssistantResponding and props.canSendWhileResponding ~= true
	local v10

	if fFlagBuildExperienceLibrary and props.allowsTypingWhileResponding == true then
		v10 = v9
		v9 = false
	else
		v10 = false
	end

	local modelPicker = if FFlagBuildExperienceModelPicker then props.modelPicker else nil
	local isReadOnly = props.isReadOnly == true

	local v12 = props.composerErrorText ~= nil
	local v13 = props.images ~= nil and #props.images > 0 or FFlagBuildChatPasteAsAttachment and props.hasSendableAttachments
	local v14

	if FFlagBuildChatAttachmentMenu then
		v14 = #props.attachmentMenuItems > 0
	else
		v14 = props.isAttachmentSupported and props.onOpenCaptureGallery ~= nil
	end

	local state, v15

	if FFlagBuildExperienceFTUXChipSendGuidance then
		local setState
		state, setState = React.useState(false)
		v15 = setState

		React.useEffect(function()
			if props.isFtuxSendGated ~= true then
				v15(false)
			end
		end, { props.isFtuxSendGated })
	else
		v15 = function(p2) end

		state = false
	end

	local v16

	if FFlagBuildChatPasteAsAttachment then
		v16 = React.useCallback(function(value)
			if
				props.onTextPasted ~= nil
				and props.textBoxRef ~= nil
				and props.textBoxRef.current ~= nil
			then
				local current = props.textBoxRef.current

				local value2 = props.text:getValue()

				local v17 = splitPastedText(value2, value, current.getCursorPosition() or -1)

				if v17 ~= nil then
					props.onTextPasted(v17.pastedText)

					task.defer(function()
						props.onChanged(value2)

						current.setCursorPosition(v17.cursorPosition)
					end)
					return
				end
			end

			v8.setIsComposerEmpty(string.gsub(value, "^%s*(.-)%s*$", "%1") == "")
			props.onChanged(value)
		end, { props.onChanged, v8, props.onTextPasted, props.text, props.textBoxRef })
	else
		v16 = React.useCallback(function(value)
			v8.setIsComposerEmpty(string.gsub(value, "^%s*(.-)%s*$", "%1") == "")
			props.onChanged(value)
		end, { props.onChanged, v8 })
	end

	local useCallback = React.useCallback
	local function fn()
		if v10 then
			return
		end

		if FFlagBuildExperienceFTUXChipSendGuidance and props.isFtuxSendGated == true then
			if not isReadOnly and (FFlagBuildExperienceModelPicker or not v12) and props.isSendBlocked ~= true then
				local value = props.text:getValue()

				if string.gsub(value, "^%s*(.-)%s*$", "%1") ~= "" or v13 then
					v15(true)
				end
			end
		else
			if FFlagBuildExperienceFTUXChipSendGuidance then
				v15(false)
			end

			if props.onSend() then
				local setIsComposerEmpty = v8.setIsComposerEmpty
				local v17

				if FFlagBuildExperienceModelPicker then
					local value = props.text:getValue()
					v17 = string.gsub(value, "^%s*(.-)%s*$", "%1") == ""
				else
					v17 = true
				end

				setIsComposerEmpty(v17)
			end
		end
	end

	local v17

	if FFlagBuildExperienceFTUXChipSendGuidance then
		v17 = {
			props.onSend,
			v8,
			v10,
			isReadOnly,
			v12,
			props.isSendBlocked,
			props.isFtuxSendGated,
			v13,
			props.text
		}
	else
		v17 = { nil, nil, nil, nil }
		local onSend = props.onSend

		local v19 = if FFlagBuildExperienceModelPicker then props.text else nil
		v17[1], v17[2], v17[3], v17[4] = onSend, v8, v10, v19
	end

	local v18 = useCallback(fn, v17)

	local v19 = React.useCallback(function()
		if props.textBoxRef ~= nil and props.textBoxRef.current ~= nil then
			props.textBoxRef.current.releaseFocus()
		end

		if props.onOpenCaptureGallery ~= nil then
			props.onOpenCaptureGallery()
		end
	end, { props.textBoxRef, props.onOpenCaptureGallery })

	if FFlagBuildExperienceModelPicker then
		React.useEffect(function()
			local function updateEmptyState(value)
				v8.setIsComposerEmpty(string.gsub(value, "^%s*(.-)%s*$", "%1") == "")
			end
			local __subscribeToBinding = React.__subscribeToBinding(props.text, updateEmptyState)
			local value = props.text:getValue()
			v8.setIsComposerEmpty(string.gsub(value, "^%s*(.-)%s*$", "%1") == "")

			return __subscribeToBinding
		end, { props.text, v8 })
	elseif fFlagBuildExperienceLibrary then
		React.useEffect(function()
			if not props.tracksExternalText then
				return nil
			end

			local function updateEmptyState(value)
				v8.setIsComposerEmpty(string.gsub(value, "^%s*(.-)%s*$", "%1") == "")
			end
			local __subscribeToBinding = React.__subscribeToBinding(props.text, updateEmptyState)
			local value = props.text:getValue()
			v8.setIsComposerEmpty(string.gsub(value, "^%s*(.-)%s*$", "%1") == "")

			return __subscribeToBinding
		end, { props.tracksExternalText, props.text, v8 })
	end

	useReleaseFocusOnDownSwipe(ref, props.textBoxRef)

	local v20 = if FFlagBuildExperienceSingleLineComposer then FFlagBuildExperienceModelPicker and props.isSingleLine ~= true else FFlagBuildExperienceModelPicker

	local v21 = v7.Size.Size_100
	local v22, v23, v24

	if v20 then
		v21 = v7.Padding.Small - v7.Stroke.Standard
		v22 = "row align-y-center gap-small auto-xy"
		v23 = 1
		v24 = 3
	else
		v22 = "auto-xy"
	end

	local v25

	if v14 or modelPicker ~= nil then
		local createElement = React.createElement
		local v27 = {
			padding = {
				top = UDim.new(0, v7.Size.Size_200),
				bottom = UDim.new(0, v7.Size.Size_200 - 1),
				left = UDim.new(0, v21)
			},
			tag = v22
		}
		local v29

		if FFlagBuildChatAttachmentMenu then
			if v14 then
				v29 = React.createElement(ChatAttachmentMenuContainer, {
					items = props.attachmentMenuItems,
					isDisabled = props.isAssistantResponding or isReadOnly,
					LayoutOrder = v23,
					testId = "ChatComposer.AttachImage"
				})
			end
		elseif v14 then
			v29 = React.createElement(iconButton, {
				LayoutOrder = v23,
				icon = iconName.PlusSmall,
				isCircular = true,
				isDisabled = props.isAssistantResponding or isReadOnly,
				onActivated = v19,
				size = inputSize.Small,
				variant = buttonVariant.Standard,
				testId = "ChatComposer.AttachImage"
			})
		end

		local v30 = if modelPicker ~= nil then React.createElement(v5, {
			LayoutOrder = 2,
			internalTesting = modelPicker.internalTesting,
			data = modelPicker.data,
			selectedId = modelPicker.selectedId,
			onSelect = modelPicker.onSelect,
			isDisabled = props.isAssistantResponding or isReadOnly or modelPicker.isDisabled == true
		}) else nil
		v25 = createElement(view, v27, { Attach = v29, Picker = v30 })
	end

	local v26 = fFlagBuildExperienceInGameShellComposer
		and (props.onSelectionActivated ~= nil or props.onCaptureActivated ~= nil)
	local createElement = React.createElement
	local v28 = {
		LayoutOrder = v24,
		padding = {
			top = UDim.new(0, v7.Size.Size_200),
			bottom = UDim.new(0, v7.Size.Size_200 - 1),
			left = UDim.new(0, 0),
			right = UDim.new(0, v21)
		},
		tag = { ["auto-xy"] = true, ["row align-y-center gap-xsmall"] = v26 }
	}
	local v30

	if fFlagBuildExperienceInGameShellComposer and props.onSelectionActivated ~= nil then
		local createElement2 = React.createElement
		local v32 = {
			LayoutOrder = 1,
			icon = iconName.CursorStars,
			isCircular = true,
			isDisabled = props.isAssistantResponding or isReadOnly,
			onActivated = 0,
			size = 0,
			variant = 0,
			testId = "ChatComposer.Select"
		}
		local textBoxRef = props.textBoxRef
		local onSelectionActivated = props.onSelectionActivated

		function v32.onActivated()
			if textBoxRef ~= nil and textBoxRef.current ~= nil then
				textBoxRef.current.releaseFocus()
			end

			onSelectionActivated()
		end
		v32.size = inputSize.Small
		v32.variant = buttonVariant.Utility
		v30 = createElement2(iconButton, v32)
	end

	local v31

	if fFlagBuildExperienceInGameShellComposer and props.onCaptureActivated ~= nil then
		local createElement2 = React.createElement
		local v33 = {
			LayoutOrder = 2,
			icon = iconName.FrameCameraCenter,
			isCircular = true,
			isDisabled = props.isAssistantResponding or isReadOnly,
			onActivated = 0,
			size = 0,
			variant = 0,
			testId = "ChatComposer.Capture"
		}
		local textBoxRef = props.textBoxRef
		local onCaptureActivated = props.onCaptureActivated

		function v33.onActivated()
			if textBoxRef ~= nil and textBoxRef.current ~= nil then
				textBoxRef.current.releaseFocus()
			end

			onCaptureActivated()
		end
		v33.size = inputSize.Small
		v33.variant = buttonVariant.Utility
		v31 = createElement2(iconButton, v33)
	end

	local createElement2 = React.createElement
	local v33 = {
		LayoutOrder = v26 and 3 or nil,
		isAssistantResponding = props.isAssistantResponding,
		canStopAssistantResponse = props.canStopAssistantResponse,
		canSendWhileResponding = props.canSendWhileResponding,
		getIsComposerEmpty = v8.getIsComposerEmpty,
		hasAttachments = v13,
		isSendDisabled = 0,
		isFtuxSendGated = 0,
		isStopDisabled = 0,
		onSend = 0,
		onStop = 0
	}

	local v34 = if FFlagBuildExperienceModelPicker or not v12 then props.isSendBlocked == true or isReadOnly else v12
	v33.isSendDisabled = v34

	local v35 = if FFlagBuildExperienceFTUXChipSendGuidance then props.isFtuxSendGated else nil
	v33.isFtuxSendGated = v35
	v33.isStopDisabled = isReadOnly
	v33.onSend = v18
	v33.onStop = props.onStop
	local v36 = createElement(view, v28, {
		Select = v30,
		Capture = v31,
		Actions = createElement2(ChatActionsRow, v33)
	})

	if FFlagBuildExperienceFTUXChipSendGuidance and props.isFtuxSendGated == true then
		v36 = React.createElement(educationalTooltip, {
			LayoutOrder = v24,
			align = Foundation.Enums.PopoverAlign.End,
			hasActions = false,
			hasSecondaryButtons = false,
			isOpen = state,
			onPressedOutside = function()
				v15(false)
			end,
			showSteps = false,
			side = Foundation.Enums.PopoverSide.Top,
			text = "Pick a chip, or edit the prompt yourself, to send",
			title = ""
		}, { Anchor = v36 })
	end

	local v37

	if v20 then
		v37 = React.createElement(view, {
			tag = "row align-y-center size-full-0 auto-y"
		}, {
			Leading = v25,
			Spacer = React.createElement(view, { LayoutOrder = 2, tag = "fill" }),
			Trailing = v36
		})
	end

	local createElement3 = React.createElement
	local v39 = {
		text = props.text,
		onChanged = v16,
		label = "",
		hint = props.composerErrorText,
		hasError = v12,
		placeholder = props.placeholder or "",
		width = UDim.new(1, 0),
		size = inputSize.Large,
		maxLines = props.maxLines or 5,
		isDisabled = isReadOnly and true or v9,
		onReturnPressed = v18,
		textBoxRef = props.textBoxRef,
		ref = ref,
		composerDebug = props.composerDebug,
		LayoutOrder = props.LayoutOrder,
		leadingElement = 0,
		trailingElement = 0,
		footerElement = 0,
		headerElement = 0
	}

	if v20 then
		v25 = nil
	end

	v39.leadingElement = v25

	if v20 then
		v36 = nil
	end

	v39.trailingElement = v36
	v39.footerElement = v37
	local v40 = if FFlagBuildChatAttachmentsInComposer then props.attachmentRow else nil
	v39.headerElement = v40
	return createElement3(v6, v39)
end

return ChatComposer
