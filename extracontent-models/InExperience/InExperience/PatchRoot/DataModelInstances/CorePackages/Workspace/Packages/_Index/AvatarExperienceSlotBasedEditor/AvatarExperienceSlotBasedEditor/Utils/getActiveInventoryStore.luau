require(script.Parent.Parent.Stores.createAvatarEditorStores)
require(script.Parent.Parent.Stores.createCategoryInventoryStore)

local function getActiveInventoryStore(p, p2: string, flag: boolean)
	local searchInventoryStores = p.searchInventoryStores

	if flag and searchInventoryStores and searchInventoryStores[p2] then
		return searchInventoryStores[p2]
	end

	return p.categoryInventoryStores[p2]
end

return getActiveInventoryStore
