local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local SignalsReact = require(parent.SignalsReact)

local getToastStore = require(AvatarWorkshop.Stores.Getters.getToastStore)

local useSignalState = SignalsReact.useSignalState

local function useDismissToast()
	return useSignalState(getToastStore).dismiss
end

return useDismissToast
