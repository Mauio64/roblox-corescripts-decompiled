local function foldSearchText(value: string)
	if utf8.len(value) == nil then
		return string.lower(value)
	end

	return string.lower(utf8.nfdnormalize(value))
end

return foldSearchText
