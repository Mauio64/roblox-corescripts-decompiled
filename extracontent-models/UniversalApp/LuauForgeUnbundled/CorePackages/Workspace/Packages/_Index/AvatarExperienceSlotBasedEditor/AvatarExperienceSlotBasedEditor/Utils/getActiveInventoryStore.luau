require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Stores/createAvatarEditorStores")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Stores/createCategoryInventoryStore")

local function getActiveInventoryStore(p2, p3, p4)
	local searchInventoryStores = p2.searchInventoryStores

	if p4 and searchInventoryStores and searchInventoryStores[p3] then
		return searchInventoryStores[p3]
	end

	return p2.categoryInventoryStores[p3]
end

return getActiveInventoryStore
