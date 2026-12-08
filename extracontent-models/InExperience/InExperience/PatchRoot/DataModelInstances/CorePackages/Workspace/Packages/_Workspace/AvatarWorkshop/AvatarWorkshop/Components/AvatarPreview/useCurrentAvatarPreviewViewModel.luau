local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Localization = require(parent.Localization)
local SignalsReact = require(parent.SignalsReact)

require(script.Parent.CurrentAvatarPreviewView)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)

local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

local function useCurrentAvatarPreviewViewModel()
	local v = useSignalState(getAvatarStateStore)
	local avatarState = useSignalState(v.getAvatarState)
	local loadFailed = useSignalState(v.getLoadCurrentAvatarFailed)
	local v2 = useLocalization({
		loadAvatarError = "Feature.Avatar.Message.FailedToLoadAvatar",
		tryAgain = "Feature.AvatarWorkshop.Action.TryAgain"
	})

	return {
		avatarState = avatarState,
		loadFailed = loadFailed,
		loadErrorText = v2.loadAvatarError,
		tryAgainText = v2.tryAgain,
		onTryAgain = v.loadCurrentAvatar
	}
end

return useCurrentAvatarPreviewViewModel
