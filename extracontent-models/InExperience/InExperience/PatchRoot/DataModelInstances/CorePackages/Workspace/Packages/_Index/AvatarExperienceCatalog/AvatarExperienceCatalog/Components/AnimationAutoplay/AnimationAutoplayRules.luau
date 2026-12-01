require(script.Parent.Types)
local AnimationAutoplayRules = {}

function AnimationAutoplayRules.groupIntoRows(items)
	local v = {}
	local groupIds = {}

	for _, item in items do
		local v2 = v[item.groupId]

		if v2 == nil then
			v2 = {}
			v[item.groupId] = v2
			table.insert(groupIds, item.groupId)
		end

		table.insert(v2, item)
	end

	local result = {}

	for _, v2 in groupIds do
		local v3 = v[v2]
		table.sort(v3, function(a, b): boolean
			if a.y == b.y then
				return a.x < b.x
			end

			return a.y < b.y
		end)

		local v4 = {}
		local v5 = -1e999

		for _, v6 in v3 do
			if v6.isCarousel and #v4 > 0 then
				table.insert(v4[#v4], v6)
			elseif v6.y > v5 + v6.height / 2 then
				v5 = v6.y
				table.insert(v4, { v6 })
			else
				table.insert(v4[#v4], v6)
			end
		end

		for _, list in v4 do
			table.sort(list, function(a, b): boolean
				return a.x < b.x
			end)

			local v6 = { keys = {}, top = 1e999, isFullyVisible = true, visibleHeight = 0 }

			for _, item in list do
				table.insert(v6.keys, item.key)
				v6.top = math.min(v6.top, item.y)
				v6.visibleHeight = math.max(v6.visibleHeight, item.visibleHeight)

				if item.visibleHeight < item.height - 1 then
					v6.isFullyVisible = false
				end
			end

			table.insert(result, v6)
		end
	end

	table.sort(result, function(a, b): boolean
		return a.top < b.top
	end)

	return result
end

function AnimationAutoplayRules.pickRow(items)
	local v = nil

	for _, item in items do
		if item.isFullyVisible then
			return item
		end

		if v == nil or item.visibleHeight > v.visibleHeight then
			v = item
		end
	end

	return v
end

function AnimationAutoplayRules.nextInRow(list, p: string?)
	if #list == 0 then
		return nil
	end

	local index

	if p then
		index = table.find(list, p)
	end

	if index == nil then
		return list[1]
	end

	return list[index % #list + 1]
end

function AnimationAutoplayRules.chooseActiveKey(data)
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

return AnimationAutoplayRules
