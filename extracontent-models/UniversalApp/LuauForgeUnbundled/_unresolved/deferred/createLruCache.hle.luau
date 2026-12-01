local function createLruCache(p2, callback)
	local v5 = {}

	local v6 = {}

	local function touch(p3)
		local index = table.find(v6, p3)

		if index then
			table.remove(v6, index)
		end

		table.insert(v6, p3)
	end

	return {
		get = function(p3)
			local v7 = v5[p3]

			if v7 == nil then
				return nil
			end

			local index = table.find(v6, p3)

			if index then
				table.remove(v6, index)
			end

			table.insert(v6, p3)

			return v7
		end,
		set = function(p3, p4)
			local v7 = v5[p3]

			if v7 ~= nil and v7 ~= p4 and callback then
				callback(v7)
			end

			v5[p3] = p4
			local index = table.find(v6, p3)

			if index then
				table.remove(v6, index)
			end

			table.insert(v6, p3)

			while #v6 > math.max(p2, 0) do
				local v8 = table.remove(v6, 1)
				local v9 = v5[v8]
				v5[v8] = nil

				if v9 ~= nil and callback then
					callback(v9)
				end
			end
		end
	}
end

return createLruCache
