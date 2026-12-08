local function normalizeKeyword(value: string, flag: boolean?)
	local keyword = value:gsub("￼", ""):gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")

	if flag then
		keyword = keyword:lower()
	end

	return keyword
end

return normalizeKeyword
