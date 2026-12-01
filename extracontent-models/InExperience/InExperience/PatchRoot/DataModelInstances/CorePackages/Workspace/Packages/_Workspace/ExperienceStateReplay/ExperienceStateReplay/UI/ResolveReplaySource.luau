return {
	resolve = function(guid: string)
		if string.sub(guid, 1, 4) == "RWS;" then
			return { kind = "rws", dir = string.sub(guid, 5) }
		end

		if string.sub(guid, 1, 5) ~= "FILE;" then
			return { kind = "guid", guid = guid }
		end

		local v = string.sub(guid, 6)
		local dir, v2 = string.match(v, "^(.*);(%-?%d+)$")
		local sliceCount

		if v2 then
			sliceCount = tonumber(v2)
		end

		if dir == nil or sliceCount == nil then
			return {
				kind = "file",
				dir = dir or v,
				sliceCount = nil
			}
		end

		return { kind = "file", dir = dir, sliceCount = sliceCount }
	end
}
