local v5 = {}

local v6 = {}

local function add(p2, p3, p4)
	local v7 = p2[p3]

	if not v7 then
		v7 = {}
		p2[p3] = v7
	end

	table.insert(v7, p4)
	return function()
		local index = table.find(v7, p4)

		if index then
			table.remove(v7, index)
		end

		if #v7 == 0 and p2[p3] == v7 then
			p2[p3] = nil
		end
	end
end

local function latest(p2, p3)
	local v7 = if p3 then p2[p3] else nil

	if v7 then
		return v7[#v7]
	end

	return nil
end

local function linkedHandler(p2)
	local v7 = if p2 then v6[p2] else nil

	if not v7 then
		return nil
	end

	for i = #v7, 1, -1 do
		local v8 = v5
		local v9 = v7[i]
		local v10 = if v9 then v8[v9] else nil
		local v11 = if v10 then v10[#v10] else nil

		if v11 then
			return v11
		end
	end

	return nil
end

return {
	register = function(p2, p3)
		local v7 = v5
		local v8 = v7[p2]

		if not v8 then
			v8 = {}
			v7[p2] = v8
		end

		table.insert(v8, p3)
		return function()
			local index = table.find(v8, p3)

			if index then
				table.remove(v8, index)
			end

			if #v8 == 0 and v7[p2] == v8 then
				v7[p2] = nil
			end
		end
	end,
	link = function(p2, p3)
		local v7 = v6
		local v8 = v7[p2]

		if not v8 then
			v8 = {}
			v7[p2] = v8
		end

		table.insert(v8, p3)
		return function()
			local index = table.find(v8, p3)

			if index then
				table.remove(v8, index)
			end

			if #v8 == 0 and v7[p2] == v8 then
				v7[p2] = nil
			end
		end
	end,
	openGroup = function(p2, p3, p4, p5, p6)
		local v7 = v5
		local v8 = if p2 then v7[p2] else nil
		local v9 = if v8 then v8[#v8] else nil

		if not v9 then
			local v10 = if p2 then v6[p2] else nil

			if v10 then
				local flag = true

				for i = #v10, 1, -1 do
					local v11 = v5
					local v12 = v10[i]
					local v13 = if v12 then v11[v12] else nil
					v9 = if v13 then v13[#v13] else nil

					if v9 then
						flag = false
						break
					end
				end

				if flag then
					v9 = nil
				end
			else
				v9 = nil
			end
		end

		if v9 then
			v9(p3, p4, p5, p6)
		end
	end
}
