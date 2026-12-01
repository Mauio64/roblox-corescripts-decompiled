local module = require("@luauforge/bundled/dDy")
local module2 = require("@luauforge/bundled/dDA")

return function(options, p2)
	local v5 = options or {}

	return {
		SearchesInGamesStatus = module2(v5.SearchesInGamesStatus, p2),
		OmniRecommendationsMetadataRetrievalStatus = module(v5.OmniRecommendationsMetadataRetrievalStatus, p2)
	}
end
