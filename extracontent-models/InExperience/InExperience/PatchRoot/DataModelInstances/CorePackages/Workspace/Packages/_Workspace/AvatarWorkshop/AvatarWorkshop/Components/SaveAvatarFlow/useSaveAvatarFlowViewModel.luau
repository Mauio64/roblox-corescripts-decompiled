local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local useLocalization = Localization.Hooks.useLocalization

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)
require(AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore)
local getSaveAvatarFlowStore = require(AvatarWorkshop.Stores.Getters.getSaveAvatarFlowStore)
local useCanUseCustomOutfitNames = require(AvatarWorkshop.Hooks.useCanUseCustomOutfitNames)
local useDismissToast = require(AvatarWorkshop.Hooks.useDismissToast)
local useShowToast = require(AvatarWorkshop.Hooks.useShowToast)
local SaveAvatarFlowStepEnum = require(AvatarWorkshop.Enums.SaveAvatarFlowStepEnum)
require(script.Parent.SaveAvatarFlowView)

local ButtonVariant = Foundation.Enums.ButtonVariant

local v = {
	OutfitLimitReached = "Feature.Avatar.Message.ReachedMaxOutfits",
	InvalidName = "Feature.Avatar.Message.InvalidName",
	PermissionDenied = "Feature.Avatar.Message.UnknownErrorCreatingOutfit",
	SaveInProgress = "Feature.Avatar.Message.UnknownErrorCreatingOutfit",
	Other = "Feature.Avatar.Message.UnknownErrorCreatingOutfit"
}

local function useSaveAvatarFlowViewModel()
	local v2 = useSignalState(getSaveAvatarFlowStore)

	local step = useSignalState(v2.getStep)
	local v3 = useSignalState(v2.getDuplicateOutfitName)
	local defaultName = useSignalState(v2.getDefaultName)
	local v4 = useSignalState(v2.getSaveFailure)
	local v5 = useSignalState(v2.getCanRetry)
	local v6 = useSignalState(v2.getAddedAvatar)
	local v7 = useCanUseCustomOutfitNames()

	React.useEffect(function()
		return function()
			v2.cancel()
			v2.dismissAddedAvatar()
		end
	end, { v2 })

	local v8 = useLocalization({
		message = not v4 and "Feature.Avatar.Message.UnknownErrorCreatingOutfit" or v[v4],
		tryAgain = "Feature.AvatarWorkshop.Action.TryAgain"
	})

	local v9 = useShowToast()
	local v10 = useDismissToast()
	local retry

	if v5 then
		retry = v2.retry
	else
		retry = nil
	end

	local cancel = v2.cancel
	local dismissFailure = v2.dismissFailure
	local message

	if step == SaveAvatarFlowStepEnum.SaveFailed and v4 then
		message = v8.message
	else
		message = nil
	end

	local tryAgain = v8.tryAgain
	React.useEffect(function()
		if message == nil then
			return function() end
		end

		local v11 = v9({
			title = message,
			actions = retry and {
				{ text = tryAgain, variant = ButtonVariant.Emphasis, onActivated = retry }
			} or nil,
			onDismiss = dismissFailure,
			testId = "avatar-workshop-save-avatar-failed-toast"
		})

		return function()
			v10(v11)
		end
	end, { v9, v10, message, tryAgain, retry, dismissFailure })

	local dismissAddedAvatar = v2.dismissAddedAvatar
	local avatarName = not v6 and "" or v6.name
	local v11 = useLocalization({ name = "CommonUI.Features.Label.Avatar" })

	if avatarName == "" then
		avatarName = v11.name
	end

	local text = useLocalization({
		text = {
			"Feature.AvatarWorkshop.Message.AvatarAdded",
			avatarName = avatarName
		}
	}).text

	React.useEffect(function()
		if v6 == nil then
			return
		end

		v9({ title = text, testId = "avatar-workshop-avatar-added-toast" })
		dismissAddedAvatar()
	end, { v9, dismissAddedAvatar, v6, text })

	local confirmAvatar = v2.confirmAvatar
	local onConfirmAvatar = React.useCallback(function(p)
		confirmAvatar(p, v7)
	end, { confirmAvatar, v7 })

	return {
		step = step,
		duplicateOutfitName = v3 or "",
		defaultName = defaultName,
		onConfirmDuplicate = v2.confirmDuplicate,
		onConfirmAvatar = onConfirmAvatar,
		onConfirmName = v2.confirmName,
		onCancel = cancel
	}
end

return useSaveAvatarFlowViewModel
