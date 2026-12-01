require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceCatalog/AvatarExperienceCatalog/Components/AnimationAutoplay/Types")

return {
	groupIntoRows = function(items)
		local v5 = {}
		local groupIds = {}

		for k, item in items do
			local v6 = v5[item.groupId]

			if v6 == nil then
				v6 = {}
				v5[item.groupId] = v6
				table.insert(groupIds, item.groupId)
			end

			table.insert(v6, item)
		end

		local result = {}

		for k, v6 in groupIds do
			local v7 = v5[v6]
			table.sort(v7, function(a, b): boolean
				if a.y == b.y then
					return a.x < b.x
				end

				return a.y < b.y
			end)

			local v8 = {}
			local v9 = -1e999

			for k2, v10 in v7 do
				if v10.isCarousel and #v8 > 0 then
					table.insert(v8[#v8], v10)
				elseif v10.y > v9 + v10.height / 2 then
					v9 = v10.y
					table.insert(v8, { v10 })
				else
					table.insert(v8[#v8], v10)
				end
			end

			for k2, list in v8 do
				table.sort(list, function(a, b): boolean
					return a.x < b.x
				end)

				local v10 = {
					keys = {},
					top = 1e999,
					isFullyVisible = true,
					visibleHeight = 0
				}

				for k3, item in list do
					table.insert(v10.keys, item.key)
					v10.top = math.min(v10.top, item.y)
					v10.visibleHeight = math.max(v10.visibleHeight, item.visibleHeight)

					if item.visibleHeight < item.height - 1 then
						v10.isFullyVisible = false
					end
				end

				table.insert(result, v10)
			end
		end

		table.sort(result, function(a, b): boolean
			return a.top < b.top
		end)

		return result
	end,
	pickRow = function(items)
		local v5 = nil

		for k, item in items do
			if item.isFullyVisible then
				return item
			end

			if v5 == nil or item.visibleHeight > v5.visibleHeight then
				v5 = item
			end
		end

		return v5
	end,
	nextInRow = function(list, p2)
		if #list == 0 then
			return nil
		end

		local index = if p2 then table.find(list, p2) else nil

		if index == nil then
			return list[1]
		end

		return list[index % #list + 1]
	end,
	chooseActiveKey = function(data)
		if data.inputMode ~= "Touch" then
			return nil, nil
		end

		if data.selectedKey then
			return data.selectedKey, "Selected"
		end

		local row = data.row

		if row == nil or #row == 0 then
			return nil, nil
		end

		if data.rowCurrentKey and table.find(row, data.rowCurrentKey) then
			return data.rowCurrentKey, "Row"
		end

		return row[1], "Row"
	end
}
