local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Localization = require(parent.Localization)
local React = require(parent.React)
local useLocalization = Localization.Hooks.useLocalization

local isOutfitNameValid = require(AvatarWorkshop.Utils.isOutfitNameValid)
require(script.Parent.NameAvatarDialogView)

local function validateName(value: string) -- 2 equivalent calls inferred from this helper
	local v = not string.find(value, "%S") and "" or string.match(value, "^%s*(.*%S)")
	local v2

	if value == "" then
		v2 = false
	else
		v2 = not isOutfitNameValid(v)
	end

	return v, v2, value ~= "" and not v2
end

local function useNameAvatarDialogViewModel(data)
	local v = useLocalization({
		title = "Feature.Avatar.Title.NameAvatarOutfit",
		add = "Feature.Avatar.Label.Add",
		cancel = "CommonUI.Controls.Action.Cancel",
		invalidName = "Feature.Avatar.Message.InvalidName",
		defaultAvatarName = "Feature.AvatarWorkshop.Label.DefaultAvatarName"
	})

	local state, setState = React.useState(data.defaultName or v.defaultAvatarName)

	local ref = React.useRef(state)
	local _, hasNameError, canConfirm = validateName(state) -- inferred equivalent call
	local onNameChanged = React.useCallback(function(current: string)
		ref.current = current
		setState(current)
	end, {})

	local onConfirm = data.onConfirm
	local onConfirm2 = React.useCallback(function()
		local v2, _, v3 = validateName(ref.current) -- inferred equivalent call

		if v3 then
			onConfirm(v2)
		end
	end, { onConfirm })

	local v2 = {
		title = v.title,
		addText = v.add,
		cancelText = v.cancel,
		name = state,
		hasNameError = hasNameError,
		nameHint = 0,
		canConfirm = 0,
		onNameChanged = 0,
		onConfirm = 0,
		onCancel = 0
	}
	local nameHint

	if hasNameError then
		nameHint = v.invalidName
	end

	v2.nameHint = nameHint
	v2.canConfirm = canConfirm
	v2.onNameChanged = onNameChanged
	v2.onConfirm = onConfirm2
	v2.onCancel = data.onCancel
	return v2
end

return useNameAvatarDialogViewModel
