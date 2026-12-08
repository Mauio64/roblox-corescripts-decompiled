local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

require(parent.DataHydration.AvatarInventory)

local function pinEquippedItems(list, list2)
	local result = table.create(#list2 + #list)
	local set = {}

	for _, item in list2 do
		if set[item] then
			continue
		end

		set[item] = true
		table.insert(result, { itemType = "Asset", itemId = item })
	end

	for _, item in list do
		if item.itemType ~= "Asset" or not set[item.itemId] then
			table.insert(result, item)
		end
	end

	return result
end

return pinEquippedItems
