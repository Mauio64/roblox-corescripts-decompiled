local fFlagAXEnableInventorySearch = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/AvatarExperienceFlags").FFlagAXEnableInventorySearch

require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Stores/createCategoryInventoryStore")
local createInventorySearchStore = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Stores/createInventorySearchStore")
local createSortAndFiltersStore = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Stores/createSortAndFiltersStore")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Stores/createThumbnailLatencyStore")

local function createAvatarEditorStores()
	local avatarEditorStores = nil

	local function startNewSearches()
		local searchInventoryStores = avatarEditorStores.searchInventoryStores

		if not searchInventoryStores then
			return
		end

		for k, searchInventoryStore in searchInventoryStores do
			searchInventoryStore.startNewSearch()
		end
	end

	local v5 = {
		categoryInventoryStores = {},
		sortAndFiltersStore = createSortAndFiltersStore(),
		thumbnailLatencyStores = {},
		inventorySearchStore = 0,
		searchInventoryStores = 0
	}

	local v6 = if fFlagAXEnableInventorySearch then createInventorySearchStore(startNewSearches) else nil
	v5.inventorySearchStore = v6

	v5.searchInventoryStores = fFlagAXEnableInventorySearch and {} or nil
	avatarEditorStores = v5

	return avatarEditorStores
end

return createAvatarEditorStores
