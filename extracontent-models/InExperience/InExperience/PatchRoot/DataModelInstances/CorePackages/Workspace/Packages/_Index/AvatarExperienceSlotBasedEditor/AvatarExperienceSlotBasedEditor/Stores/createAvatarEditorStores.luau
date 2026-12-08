local parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

require(script.Parent.Parent.Stores.createCategoryInventoryStore)
local createInventorySearchStore = require(script.Parent.Parent.Stores.createInventorySearchStore)
local createSortAndFiltersStore = require(script.Parent.Parent.Stores.createSortAndFiltersStore)
require(script.Parent.Parent.Stores.createThumbnailLatencyStore)

local function createAvatarEditorStores()
	local avatarEditorStores = nil

	local function startNewSearches()
		local searchInventoryStores = avatarEditorStores.searchInventoryStores

		if not searchInventoryStores then
			return
		end

		for _, searchInventoryStore in searchInventoryStores do
			searchInventoryStore.startNewSearch()
		end
	end

	local v = {
		categoryInventoryStores = {},
		sortAndFiltersStore = createSortAndFiltersStore(),
		thumbnailLatencyStores = {},
		inventorySearchStore = 0,
		searchInventoryStores = 0
	}
	local inventorySearchStore

	if FFlagAXEnableInventorySearch then
		inventorySearchStore = createInventorySearchStore(startNewSearches)
	end

	v.inventorySearchStore = inventorySearchStore

	v.searchInventoryStores = FFlagAXEnableInventorySearch and {} or nil
	avatarEditorStores = v

	return avatarEditorStores
end

return createAvatarEditorStores
