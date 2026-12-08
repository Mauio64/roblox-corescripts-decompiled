local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

require(BuildExperience.Chat.chatTypes)
local SharedFlags = require(parent.SharedFlags)
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary

local FFlagBuildExperienceInertResourceAttachmentChip = require(BuildExperience.Flags.FFlagBuildExperienceInertResourceAttachmentChip)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachmentsInComposer = require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local pastedTextAttachment = require(BuildExperience.Chat.pastedTextAttachment)
local pickedTextFileAttachment = require(BuildExperience.Chat.pickedTextFileAttachment)
local PastedTextTile = require(script.Parent.ChatAttachmentTile.PastedTextTile)
local TextFileTile = require(script.Parent.ChatAttachmentTile.TextFileTile)
local ChatTextAttachmentPreviewSheet = require(script.Parent.ChatTextAttachmentPreviewSheet)
local releaseFocusedTextBox = require(BuildExperience.utils.releaseFocusedTextBox)

local Chip = Foundation.Chip
local View = Foundation.View

local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant

local function ChatResourceAttachmentList(props)
	local children = {}
	local testId = props.testId or "ChatResourceAttachmentList"
	local rowalignycentergapsmallautoxy = FFlagBuildChatAttachmentsInComposer and props.isSingleRow == true
	local state, setState

	if FFlagBuildChatPasteAsAttachment then
		state, setState = React.useState(nil)
	else
		setState = nil
	end

	local v

	if FFlagBuildChatPasteAsAttachment then
		v = useLocalization({ pastedTextTitle = LocalizationStrings.CHAT_PASTED_TEXT_TITLE })
	end

	local state2, setState2

	if FFlagBuildChatAttachTextFiles then
		state2, setState2 = React.useState(nil)
	else
		setState2 = nil
	end

	local v2

	if FFlagBuildExperienceInertResourceAttachmentChip then
		v2 = props.onActivateAttachment == nil
	else
		v2 = FFlagBuildExperienceLibrary

		if v2 then
			if props.onRemove == nil then
				v2 = props.onActivateAttachment == nil
			else
				v2 = false
			end
		end
	end

	for k, attachment in props.attachments do
		local onRemove = props.onRemove
		local onActivateAttachment = props.onActivateAttachment
		local text

		if FFlagBuildChatPasteAsAttachment then
			text = pastedTextAttachment.getPastedText(attachment)
		end

		local fileName

		if FFlagBuildChatAttachTextFiles then
			fileName = pickedTextFileAttachment.getFileName(attachment)
		end

		local formatted = `Attachment-{k}`
		local v3

		if FFlagBuildChatPasteAsAttachment and text ~= nil then
			local v4 = text
			v3 = React.createElement(PastedTextTile, {
				LayoutOrder = k,
				text = text,
				onActivated = function()
					releaseFocusedTextBox()
					setState(v4)
				end,
				onRemove = onRemove ~= nil and function()
					onRemove(k)
				end or nil,
				testId = `{testId}.Attachment.{k}`
			})
		elseif FFlagBuildChatAttachTextFiles and fileName ~= nil then
			v3 = React.createElement(TextFileTile, {
				LayoutOrder = k,
				fileName = fileName,
				onActivated = function()
					setState2(attachment)
				end,
				onRemove = onRemove ~= nil and function()
					onRemove(k)
				end or nil,
				testId = `{testId}.Attachment.{k}`
			})
		else
			local createElement = React.createElement
			local v4 = {
				LayoutOrder = k,
				onActivated = not v2 and function()
					if onActivateAttachment ~= nil then
						onActivateAttachment(k)
					elseif onRemove ~= nil then
						onRemove(k)
					end
				end or nil,
				Selectable = not v2 and nil,
				size = ChipSize.Small,
				text = 0,
				trailing = 0,
				variant = 0,
				testId = 0
			}
			local text2

			if attachment.type == "resource_link" then
				text2 = attachment.name
			else
				text2 = attachment.resource.uri
			end

			v4.text = text2
			local trailing

			if onRemove ~= nil then
				if v2 or onActivateAttachment ~= nil then
					trailing = {
						iconName = Foundation.Enums.IconName.X,
						onActivated = function()
							onRemove(k)
						end
					}
				else
					trailing = Foundation.Enums.IconName.X
				end
			end

			v4.trailing = trailing

			v4.variant = ChipVariant.Standard
			v4.testId = `{testId}.Attachment.{k}`
			v3 = createElement(Chip, v4)
		end

		children[formatted] = v3
	end

	local pastedTextPreview

	if FFlagBuildChatPasteAsAttachment and state ~= nil then
		pastedTextPreview = React.createElement(ChatTextAttachmentPreviewSheet, {
			text = state,
			title = v.pastedTextTitle,
			onClose = function()
				setState(nil)
			end,
			testId = `{testId}.PastedTextPreview`
		})
	end

	children.PastedTextPreview = pastedTextPreview

	if FFlagBuildChatAttachTextFiles then
		local onRemovePendingAttachment = props.onRemovePendingAttachment

		for k, v3 in props.pendingAttachments or {} do
			children[`PendingAttachment-{v3.id}`] = React.createElement(TextFileTile, {
				LayoutOrder = #props.attachments + k,
				fileName = v3.name,
				status = v3.status,
				onRemove = onRemovePendingAttachment ~= nil and function()
					onRemovePendingAttachment(v3.id)
				end or nil,
				testId = `{testId}.PendingAttachment.{k}`
			})
		end

		local pickedFilePreview

		if not (state2 == nil or state2.type ~= "resource") then
			pickedFilePreview = React.createElement(ChatTextAttachmentPreviewSheet, {
				text = state2.resource.text,
				title = pickedTextFileAttachment.getFileName(state2),
				onClose = function()
					setState2(nil)
				end,
				testId = `{testId}.PickedFilePreview`
			})
		end

		children.PickedFilePreview = pickedFilePreview
	end

	return React.createElement(View, {
		LayoutOrder = props.LayoutOrder,
		tag = {
			["row wrap gap-small size-full-0 auto-y"] = not rowalignycentergapsmallautoxy,
			["row align-y-center gap-small auto-xy"] = rowalignycentergapsmallautoxy,
			["align-x-right"] = props.alignRight == true
		},
		testId = testId
	}, children)
end

return React.memo(ChatResourceAttachmentList)
