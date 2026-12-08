local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local SignalsReact = require(parent.SignalsReact)

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)
local getOutfitSaverStore = require(AvatarWorkshop.Stores.Getters.getOutfitSaverStore)

local useSignalState = SignalsReact.useSignalState

local function useSaveAvatarAsOutfit()
	local v = useSignalState(getOutfitSaverStore)
	local isSaving = useSignalState(v.getIsSaving)

	return { saveAvatarAsOutfit = v.saveAvatarAsOutfit, isSaving = isSaving }
end

return useSaveAvatarAsOutfit
