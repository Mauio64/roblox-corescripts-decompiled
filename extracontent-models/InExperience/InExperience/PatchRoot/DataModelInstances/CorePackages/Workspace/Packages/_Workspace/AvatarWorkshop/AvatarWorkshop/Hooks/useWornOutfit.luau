local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

require(parent.DataHydration.AvatarInventory)
local SignalsReact = require(parent.SignalsReact)

local getWornOutfitStore = require(AvatarWorkshop.Stores.Getters.getWornOutfitStore)

local useSignalState = SignalsReact.useSignalState

local function useWornOutfit()
	return useSignalState(useSignalState(getWornOutfitStore).getWornOutfit)
end

return useWornOutfit
