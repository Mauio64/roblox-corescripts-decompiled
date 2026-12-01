local function deepEqual(item, items): boolean
	if item == items then
		return true
	end

	if type(item) ~= "table" or type(items) ~= "table" then
		return false
	end

	for k, item2 in item do
		if not deepEqual(item2, items[k]) then
			return false
		end
	end

	for k in items do
		if item[k] == nil then
			return false
		end
	end

	return true
end

return deepEqual
