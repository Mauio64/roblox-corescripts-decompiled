local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local useCanUseCustomOutfitNames = require(AvatarWorkshop.Hooks.useCanUseCustomOutfitNames)
local escapeRichText = require(AvatarWorkshop.Utils.escapeRichText)
require(script.Parent.DuplicateAvatarDialogView)

local function useDuplicateAvatarDialogViewModel(data)
	local v = useLocalization({
		title = "Feature.Avatar.Label.Title.DuplicateAvatar",
		body = useCanUseCustomOutfitNames() and data.outfitName ~= "" and {
			"Feature.Avatar.Message.AddAvatarAgain",
			prevAvatar = escapeRichText(data.outfitName)
		} or "Feature.Avatar.Label.Message.DuplicateAvatar",
		add = "Feature.Avatar.Label.Add",
		cancel = "Feature.Avatar.Action.Cancel"
	})

	return {
		title = v.title,
		body = v.body,
		addText = v.add,
		cancelText = v.cancel,
		onConfirm = data.onConfirm,
		onCancel = data.onCancel
	}
end

return useDuplicateAvatarDialogViewModel
