local inventoryItemType = require("@luauforge/bundled/fLv").Enums.InventoryItemType

require("@luauforge/deferred/hnO")

local function appendUnownedPlusExclusiveItems(items, callback)
	local v5, v6 = callback()

	if v6 then
		return items
	end

	local itemIdSet = {}

	for k, item in items do
		if item.itemId then
			itemIdSet[tostring(item.itemId)] = true
		end
	end

	local v7 = {}

	for k in v5 do
		if not itemIdSet[k] then
			table.insert(v7, k)
		end
	end

	if #v7 == 0 then
		return items
	end

	table.sort(v7)

	local clone = table.clone(items)

	for k, v8 in v7 do
		table.insert(clone, {
			itemId = v8,
			inventoryItemType = inventoryItemType.Asset,
			isPlusExclusive = true
		})
	end

	return clone
end

return appendUnownedPlusExclusiveItems
