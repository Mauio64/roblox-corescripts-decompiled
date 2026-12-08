local MarketplaceQueryNormalizer = require(script.Parent.MarketplaceQueryNormalizer)

local function getAutocompleteQueryKey(value: string)
	local v = value:gsub("￼", "")
	return MarketplaceQueryNormalizer.canonicalizeMarketplaceQuery(v)
end

return getAutocompleteQueryKey
