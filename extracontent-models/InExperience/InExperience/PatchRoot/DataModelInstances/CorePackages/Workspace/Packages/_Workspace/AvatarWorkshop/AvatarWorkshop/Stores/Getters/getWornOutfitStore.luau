local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Signals = require(parent.Signals)

local createWornOutfitStore = require(AvatarWorkshop.Stores.Creators.createWornOutfitStore)

return Signals.createComputed(function()
	return createWornOutfitStore()
end)
