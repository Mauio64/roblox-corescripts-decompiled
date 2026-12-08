local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Signals = require(parent.Signals)

local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
local Screens = require(AvatarWorkshop.Navigation.Screens)
local createOutfitSaverStore = require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)
local getInventoryPageStore = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)

return Signals.createComputed(function()
	return createOutfitSaverStore({
		onOutfitCreated = function()
			getInventoryPageStore(InventoryPagesData[Screens.Inventory.Avatars]).refresh()
		end
	})
end)
