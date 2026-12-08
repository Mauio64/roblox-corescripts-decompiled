local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Signals = require(parent.Signals)

local createSaveAvatarFlowStore = require(AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore)
local getWornOutfitStore = require(AvatarWorkshop.Stores.Getters.getWornOutfitStore)
local getOutfitSaverStore = require(AvatarWorkshop.Stores.Getters.getOutfitSaverStore)

return Signals.createComputed(function()
	return createSaveAvatarFlowStore({
		outfitSaverStore = getOutfitSaverStore(false),
		wornOutfitStore = getWornOutfitStore(false)
	})
end)
