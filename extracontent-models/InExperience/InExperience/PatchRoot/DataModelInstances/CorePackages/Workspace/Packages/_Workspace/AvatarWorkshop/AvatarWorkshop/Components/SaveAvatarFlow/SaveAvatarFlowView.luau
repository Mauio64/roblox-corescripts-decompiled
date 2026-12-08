local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)

local AddAvatarDialog = require(AvatarWorkshop.Components.AddAvatarDialog.AddAvatarDialog)
local DuplicateAvatarDialog = require(AvatarWorkshop.Components.DuplicateAvatarDialog.DuplicateAvatarDialog)
local NameAvatarDialog = require(AvatarWorkshop.Components.NameAvatarDialog.NameAvatarDialog)

require(AvatarWorkshop.Stores.AvatarStateTypes)
local SaveAvatarFlowStepEnum = require(AvatarWorkshop.Enums.SaveAvatarFlowStepEnum)

local function SaveAvatarFlowView(props)
	if props.step == SaveAvatarFlowStepEnum.DuplicateNotice then
		return React.createElement(DuplicateAvatarDialog, {
			outfitName = props.duplicateOutfitName,
			onConfirm = props.onConfirmDuplicate,
			onCancel = props.onCancel
		})
	end

	if props.step == SaveAvatarFlowStepEnum.AddAvatar then
		return React.createElement(AddAvatarDialog, {
			onConfirm = props.onConfirmAvatar,
			onCancel = props.onCancel
		})
	end

	if props.step == SaveAvatarFlowStepEnum.NameAvatar then
		return React.createElement(NameAvatarDialog, {
			defaultName = props.defaultName,
			onConfirm = props.onConfirmName,
			onCancel = props.onCancel
		})
	end

	return nil
end

return SaveAvatarFlowView
