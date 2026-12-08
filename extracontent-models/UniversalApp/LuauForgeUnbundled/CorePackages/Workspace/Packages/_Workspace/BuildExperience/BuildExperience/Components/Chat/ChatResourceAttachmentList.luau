local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local fFlagBuildExperienceLibrary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagBuildExperienceLibrary

local FFlagBuildExperienceInertResourceAttachmentChip = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceInertResourceAttachmentChip")
local FFlagBuildChatPasteAsAttachment = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatPasteAsAttachment")
local FFlagBuildChatAttachmentsInComposer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatAttachmentsInComposer")
local FFlagBuildChatAttachTextFiles = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildChatAttachTextFiles")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local pastedTextAttachment = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/pastedTextAttachment")
local pickedTextFileAttachment = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/pickedTextFileAttachment")
local PastedTextTile = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/PastedTextTile")
local TextFileTile = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/TextFileTile")
local ChatTextAttachmentPreviewSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatTextAttachmentPreviewSheet")
local releaseFocusedTextBox = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/releaseFocusedTextBox")

local chip = Foundation.Chip
local view = Foundation.View

local chipSize = Foundation.Enums.ChipSize
local chipVariant = Foundation.Enums.ChipVariant

local function ChatResourceAttachmentList(props)
	local children = {}
	local testId = props.testId or "ChatResourceAttachmentList"
	local v5 = FFlagBuildChatAttachmentsInComposer and props.isSingleRow == true
	local state, setState

	if FFlagBuildChatPasteAsAttachment then
		state, setState = React.useState(nil)
	else
		setState = nil
	end

	local v6

	if FFlagBuildChatPasteAsAttachment then
		v6 = useLocalization({ pastedTextTitle = LocalizationStrings.CHAT_PASTED_TEXT_TITLE })
	end

	local state2, setState2

	if FFlagBuildChatAttachTextFiles then
		state2, setState2 = React.useState(nil)
	else
		setState2 = nil
	end

	local v7

	if FFlagBuildExperienceInertResourceAttachmentChip then
		v7 = props.onActivateAttachment == nil
	else
		v7 = fFlagBuildExperienceLibrary

		if v7 then
			v7 = props.onRemove == nil and props.onActivateAttachment == nil
		end
	end

	for k, attachment in props.attachments do
		local onRemove = props.onRemove
		local onActivateAttachment = props.onActivateAttachment

		local v8 = if FFlagBuildChatPasteAsAttachment then pastedTextAttachment.getPastedText(attachment) else nil

		local v9 = if FFlagBuildChatAttachTextFiles then pickedTextFileAttachment.getFileName(attachment) else nil

		local formatted = `Attachment-{k}`
		local v10

		if FFlagBuildChatPasteAsAttachment and v8 ~= nil then
			local v11 = v8
			v10 = React.createElement(PastedTextTile, {
				LayoutOrder = k,
				text = v8,
				onActivated = function()
					releaseFocusedTextBox()
					setState(v11)
				end,
				onRemove = onRemove ~= nil and function()
					onRemove(k)
				end or nil,
				testId = `{testId}.Attachment.{k}`
			})
		elseif FFlagBuildChatAttachTextFiles and v9 ~= nil then
			v10 = React.createElement(TextFileTile, {
				LayoutOrder = k,
				fileName = v9,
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
			local v12 = {
				LayoutOrder = k,
				onActivated = not v7 and function()
					if onActivateAttachment ~= nil then
						onActivateAttachment(k)
					elseif onRemove ~= nil then
						onRemove(k)
					end
				end or nil,
				Selectable = if v7 then false else nil,
				size = chipSize.Small,
				text = 0,
				trailing = 0,
				variant = 0,
				testId = 0
			}
			local v14 = if attachment.type == "resource_link" then attachment.name else attachment.resource.uri
			v12.text = v14
			local v15

			if onRemove ~= nil then
				if v7 or onActivateAttachment ~= nil then
					v15 = {
						iconName = Foundation.Enums.IconName.X,
						onActivated = function()
							onRemove(k)
						end
					}
				else
					v15 = Foundation.Enums.IconName.X
				end
			end

			v12.trailing = v15

			v12.variant = chipVariant.Standard
			v12.testId = `{testId}.Attachment.{k}`
			v10 = createElement(chip, v12)
		end

		children[formatted] = v10
	end

	local v8

	if FFlagBuildChatPasteAsAttachment and state ~= nil then
		v8 = React.createElement(ChatTextAttachmentPreviewSheet, {
			text = state,
			title = v6.pastedTextTitle,
			onClose = function()
				setState(nil)
			end,
			testId = `{testId}.PastedTextPreview`
		})
	end

	children.PastedTextPreview = v8

	if FFlagBuildChatAttachTextFiles then
		local onRemovePendingAttachment = props.onRemovePendingAttachment

		for k, v9 in props.pendingAttachments or {} do
			children[`PendingAttachment-{v9.id}`] = React.createElement(TextFileTile, {
				LayoutOrder = #props.attachments + k,
				fileName = v9.name,
				status = v9.status,
				onRemove = onRemovePendingAttachment ~= nil and function()
					onRemovePendingAttachment(v9.id)
				end or nil,
				testId = `{testId}.PendingAttachment.{k}`
			})
		end

		local v9

		if not (state2 == nil or state2.type ~= "resource") then
			v9 = React.createElement(ChatTextAttachmentPreviewSheet, {
				text = state2.resource.text,
				title = pickedTextFileAttachment.getFileName(state2),
				onClose = function()
					setState2(nil)
				end,
				testId = `{testId}.PickedFilePreview`
			})
		end

		children.PickedFilePreview = v9
	end

	return React.createElement(view, {
		LayoutOrder = props.LayoutOrder,
		tag = {
			["row wrap gap-small size-full-0 auto-y"] = not v5,
			["row align-y-center gap-small auto-xy"] = v5,
			["align-x-right"] = props.alignRight == true
		},
		testId = testId
	}, children)
end

return React.memo(ChatResourceAttachmentList)
