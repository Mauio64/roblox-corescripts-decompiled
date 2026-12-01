require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/UniversalAppPolicy")

local fFlagSduiConditionalPropsAppPolicyCondition = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SharedFlags").FFlagSduiConditionalPropsAppPolicyCondition

local v5 = {
	SearchOmnisearchExperiences = "SearchOmnisearchExperiences",
	SearchPowerSearch = "SearchPowerSearch",
	SearchMarketplace = "SearchMarketplace",
	SearchOmnisearchGameItems = "SearchOmnisearchGameItems",
	HomeRecommendedForYou = "HomeRecommendedForYou"
}

local v6 = {
	[v5.SearchOmnisearchExperiences] = function(p2)
		return p2.getShowInContextPersonalizedRecommendationsSearchOmnisearchExperiences()
	end,
	[v5.SearchPowerSearch] = function(p2)
		return p2.getShowInContextPersonalizedRecommendationsSearchPowerSearch()
	end,
	[v5.SearchMarketplace] = function(p2)
		return p2.getShowInContextPersonalizedRecommendationsSearchMarketplace()
	end,
	[v5.SearchOmnisearchGameItems] = function(p2)
		return p2.getShowInContextPersonalizedRecommendationsSearchOmnisearchGameItems()
	end,
	[v5.HomeRecommendedForYou] = function(p2)
		return p2.getShowInContextPersonalizedRecommendationsHomeRecommendedForYou()
	end
}

return {
	Surface = v5,
	isInContextRecommendationsEnabled = function(p2, p3)
		local v7 = v6[p3]

		if v7 == nil then
			return false
		end

		return fFlagSduiConditionalPropsAppPolicyCondition
			and p2.getShowInContextPersonalizedRecommendationsSettings()
			and v7(p2)
			or false
	end
}
