local parent = script:FindFirstAncestor("SearchResults").Parent
require(parent.UniversalAppPolicy)

local SharedFlags = require(parent.SharedFlags)
local FFlagSduiConditionalPropsAppPolicyCondition = SharedFlags.FFlagSduiConditionalPropsAppPolicyCondition

local surface = {
	SearchOmnisearchExperiences = "SearchOmnisearchExperiences",
	SearchPowerSearch = "SearchPowerSearch",
	SearchMarketplace = "SearchMarketplace",
	SearchOmnisearchGameItems = "SearchOmnisearchGameItems",
	HomeRecommendedForYou = "HomeRecommendedForYou"
}

local v = {
	[surface.SearchOmnisearchExperiences] = function(p)
		return p.getShowInContextPersonalizedRecommendationsSearchOmnisearchExperiences()
	end,
	[surface.SearchPowerSearch] = function(p)
		return p.getShowInContextPersonalizedRecommendationsSearchPowerSearch()
	end,
	[surface.SearchMarketplace] = function(p)
		return p.getShowInContextPersonalizedRecommendationsSearchMarketplace()
	end,
	[surface.SearchOmnisearchGameItems] = function(p)
		return p.getShowInContextPersonalizedRecommendationsSearchOmnisearchGameItems()
	end,
	[surface.HomeRecommendedForYou] = function(p)
		return p.getShowInContextPersonalizedRecommendationsHomeRecommendedForYou()
	end
}

return {
	Surface = surface,
	isInContextRecommendationsEnabled = function(p, p2: string)
		local v2 = v[p2]

		if v2 == nil then
			return false
		end

		return FFlagSduiConditionalPropsAppPolicyCondition
			and p.getShowInContextPersonalizedRecommendationsSettings()
			and v2(p)
			or false
	end
}
