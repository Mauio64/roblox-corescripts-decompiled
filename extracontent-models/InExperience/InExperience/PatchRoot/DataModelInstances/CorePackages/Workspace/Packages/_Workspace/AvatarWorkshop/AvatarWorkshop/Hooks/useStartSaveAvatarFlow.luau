local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local SignalsReact = require(parent.SignalsReact)

require(AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore)
local getSaveAvatarFlowStore = require(AvatarWorkshop.Stores.Getters.getSaveAvatarFlowStore)

local useSignalState = SignalsReact.useSignalState

local function useStartSaveAvatarFlow()
	return useSignalState(getSaveAvatarFlowStore).start
end

return useStartSaveAvatarFlow
