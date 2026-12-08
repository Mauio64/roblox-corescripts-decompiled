local MarketplaceQueryNormalizer = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/MarketplaceQueryNormalizer")

local function getAutocompleteQueryKey(value)
	local v5 = value:gsub("￼", "")
	return MarketplaceQueryNormalizer.canonicalizeMarketplaceQuery(v5)
end

return getAutocompleteQueryKey
