local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local SignalsReact = require(parent.SignalsReact)

local getToastStore = require(AvatarWorkshop.Stores.Getters.getToastStore)

local useSignalState = SignalsReact.useSignalState

local function useShowToast()
	return useSignalState(getToastStore).show
end

return useShowToast
