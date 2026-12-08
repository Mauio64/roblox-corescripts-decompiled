local v5 = {}

local v6 = {}

local v7 = {}

local function add(p2, p3, p4)
	local v8 = p2[p3]

	if not v8 then
		v8 = {}
		p2[p3] = v8
	end

	table.insert(v8, p4)
	return function()
		local index = table.find(v8, p4)

		if index then
			table.remove(v8, index)
		end

		if #v8 == 0 and p2[p3] == v8 then
			p2[p3] = nil
		end
	end
end

local function latest(p2, p3)
	local v8 = if p3 then p2[p3] else nil

	if v8 then
		return v8[#v8]
	end

	return nil
end

local function linkedHandler(p2)
	local v8 = if p2 then v6[p2] else nil

	if not v8 then
		return nil
	end

	for i = #v8, 1, -1 do
		local v9 = v5
		local v10 = v8[i]
		local v11 = if v10 then v9[v10] else nil
		local v12 = if v11 then v11[#v11] else nil

		if v12 then
			return v12
		end
	end

	return nil
end

return {
	register = function(p2, p3)
		local v8 = v5
		local v9 = v8[p2]

		if not v9 then
			v9 = {}
			v8[p2] = v9
		end

		table.insert(v9, p3)
		return function()
			local index = table.find(v9, p3)

			if index then
				table.remove(v9, index)
			end

			if #v9 == 0 and v8[p2] == v9 then
				v8[p2] = nil
			end
		end
	end,
	link = function(p2, p3)
		local v8 = v6
		local v9 = v8[p2]

		if not v9 then
			v9 = {}
			v8[p2] = v9
		end

		table.insert(v9, p3)
		return function()
			local index = table.find(v9, p3)

			if index then
				table.remove(v9, index)
			end

			if #v9 == 0 and v8[p2] == v9 then
				v8[p2] = nil
			end
		end
	end,
	openGroup = function(p2, p3, p4, p5, p6)
		local v8 = v5
		local v9 = if p2 then v8[p2] else nil
		local v10 = if v9 then v9[#v9] else nil

		if not v10 then
			local v11 = if p2 then v6[p2] else nil

			if v11 then
				local flag = true

				for i = #v11, 1, -1 do
					local v12 = v5
					local v13 = v11[i]
					local v14 = if v13 then v12[v13] else nil
					v10 = if v14 then v14[#v14] else nil

					if v10 then
						flag = false
						break
					end
				end

				if flag then
					v10 = nil
				end
			else
				v10 = nil
			end
		end

		if v10 then
			v10(p3, p4, p5, p6)
		end
	end,
	registerExplore = function(p2, p3)
		local v8 = v7
		local v9 = v8[p2]

		if not v9 then
			v9 = {}
			v8[p2] = v9
		end

		table.insert(v9, p3)
		return function()
			local index = table.find(v9, p3)

			if index then
				table.remove(v9, index)
			end

			if #v9 == 0 and v8[p2] == v9 then
				v8[p2] = nil
			end
		end
	end,
	exploreClicked = function(p2)
		local v8 = v7
		local v9 = if p2 then v8[p2] else nil
		local v10 = if v9 then v9[#v9] else nil

		if v10 then
			v10()
		end
	end
}
