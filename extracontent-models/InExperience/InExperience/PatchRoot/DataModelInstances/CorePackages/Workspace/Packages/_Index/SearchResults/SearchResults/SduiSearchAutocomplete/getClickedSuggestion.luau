local function getClickedSuggestion(p, callback, p2: string, p3: string, p4: number)
	if p == nil or p.prefix ~= p2 then
		return nil
	end

	local v = callback(p)

	if v == nil then
		return nil
	end

	local entry = v.entries[p4]

	if entry == nil or entry.searchQuery ~= p3 then
		return nil
	end

	return { entries = v.entries, entry = entry }
end

return getClickedSuggestion
