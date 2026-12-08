local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Localization = require(parent.Localization)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
require(script.Parent.AddAvatarDialogView)

local function useAddAvatarDialogViewModel(p)
	local v = useLocalization({
		title = "Feature.AvatarWorkshop.Heading.AddAvatar",
		body = "Feature.AvatarWorkshop.Description.AddAvatar",
		add = "Feature.Avatar.Label.Add",
		cancel = "Feature.Avatar.Action.Cancel",
		previewFailed = "Feature.Avatar.Message.FailedToLoadAvatar",
		tryAgain = "Feature.AvatarWorkshop.Action.TryAgain"
	})

	local v2 = useSignalState(getAvatarStateStore)
	local avatarState = useSignalState(v2.getAvatarState)
	local hasLoadFailed = useSignalState(v2.getLoadCurrentAvatarFailed)

	local state, setState = React.useState(nil)

	local onBuildFailed = React.useCallback(function(p2)
		setState(p2)
	end, {})

	local onRetryPreview = React.useCallback(function()
		setState(nil)
	end, {})

	local previewProps = React.useMemo(function()
		if avatarState == nil then
			return nil
		end

		return { avatarState = avatarState, onBuildFailed = onBuildFailed }
	end, { avatarState, onBuildFailed })

	local onConfirm = p.onConfirm
	local onConfirm2 = React.useCallback(function()
		if avatarState then
			onConfirm(avatarState)
		end
	end, { avatarState, onConfirm })

	if avatarState ~= nil then
		hasLoadFailed = false
	end

	return {
		previewProps = previewProps,
		hasLoadFailed = hasLoadFailed,
		onRetryLoad = v2.loadCurrentAvatar,
		hasPreviewFailed = avatarState ~= nil and state == avatarState,
		onRetryPreview = onRetryPreview,
		onConfirm = onConfirm2,
		onCancel = p.onCancel,
		titleText = v.title,
		bodyText = v.body,
		addText = v.add,
		cancelText = v.cancel,
		previewFailedText = v.previewFailed,
		tryAgainText = v.tryAgain
	}
end

return useAddAvatarDialogViewModel
