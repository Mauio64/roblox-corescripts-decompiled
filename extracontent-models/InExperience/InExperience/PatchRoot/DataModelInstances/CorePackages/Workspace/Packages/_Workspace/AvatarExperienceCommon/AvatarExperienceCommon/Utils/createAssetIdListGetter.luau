local function isNumericId(value: string): boolean -- 1 equivalent call inferred from this helper
	return string.match(value, "^%d+$") ~= nil
end

local function createAssetIdListGetter(callback)
	local v = nil
	local frozen = table.freeze({})
	local v2 = false

	return function()
		local v3 = callback()

		if v3 == v then
			return frozen, v2
		end

		v = v3

		if string.gsub(v3, "^%s*(.-)%s*$", "%1") == "" then
			v2 = false
			frozen = table.freeze({})
			return frozen, v2
		else
			local set = {}

			for _, v4 in string.split(v3, ",") do
				local v5 = string.gsub(v4, "^%s*(.-)%s*$", "%1")

				if v5 == "" then
					continue
				end

				if isNumericId(v5) then -- inferred equivalent call
					set[v5] = true
				else
					v2 = true
					frozen = table.freeze({})
					return frozen, v2
				end
			end

			v2 = false
			frozen = table.freeze(set)
			return frozen, v2
		end
	end
end

return createAssetIdListGetter
