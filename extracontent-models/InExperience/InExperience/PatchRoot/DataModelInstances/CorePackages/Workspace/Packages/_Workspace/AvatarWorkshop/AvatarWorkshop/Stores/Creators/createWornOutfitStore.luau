local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local AvatarInventory = require(parent.DataHydration.AvatarInventory)
local Signals = require(parent.Signals)
local createComputed = Signals.createComputed

local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
local Screens = require(AvatarWorkshop.Navigation.Screens)
require(AvatarWorkshop.Stores.Creators.createAvatarStateStore)
require(AvatarWorkshop.Stores.Creators.createInventoryPageStore)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getInventoryPageStore = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)
local getOutfitAvatarState = require(AvatarWorkshop.Utils.getOutfitAvatarState)
local getOutfitKind = require(AvatarWorkshop.Utils.getOutfitKind)
local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)

local function createWornOutfitStore(options)
	local v = options or {}
	local avatarStateStore = v.avatarStateStore or getAvatarStateStore(false)
	local avatarsPageStore = v.avatarsPageStore or getInventoryPageStore(InventoryPagesData[Screens.Inventory.Avatars])
	local inventoryStore = v.inventoryStore or AvatarInventory.getAvatarInventoryStore(false)

	return {
		getWornOutfit = createComputed(function(p)
			local avatarState = avatarStateStore.getAvatarState(p)

			if avatarState == nil then
				return nil
			end

			for _, v2 in avatarsPageStore.getEntries(p) do
				local data = inventoryStore.getOutfit(v2.itemId).data(p)

				if
					data
					and data.outfitDetail
					and isWearingOutfit(
						getOutfitAvatarState(v2.itemId, data.outfitDetail),
						getOutfitKind(data.itemCategory.itemSubType, data.outfitDetail),
						avatarState
					)
				then
					return data
				end
			end

			return nil
		end),
		getIsSearchComplete = createComputed(function(p)
			return avatarsPageStore.getLastPageReached(p)
		end)
	}
end

return createWornOutfitStore
