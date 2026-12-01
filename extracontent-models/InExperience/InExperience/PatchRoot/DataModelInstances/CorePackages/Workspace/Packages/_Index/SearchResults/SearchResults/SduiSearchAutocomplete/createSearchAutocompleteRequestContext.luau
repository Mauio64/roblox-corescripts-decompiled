local getSearchAutocompleteConfigKey = require(script.Parent.getSearchAutocompleteConfigKey)

local function createSearchAutocompleteRequestContext(p: string, p2: string, callback)
	local searchAutocompleteConfigKey = getSearchAutocompleteConfigKey(p)
	local function isResponseCurrent()
		local v, v2, v3 = callback()

		if v then
			if v2 == p and v3 == p2 then
				return getSearchAutocompleteConfigKey(p) == searchAutocompleteConfigKey
			end

			return false
		end

		return v
	end

	return searchAutocompleteConfigKey, isResponseCurrent
end

return createSearchAutocompleteRequestContext
