require("@luauforge/deferred/hjB")
local module = require("@luauforge/deferred/hjs")

return {
	[module.MarketplaceHome] = {
		accountSettingsSurfaceKey = "Client_Marketplace_Home",
		isRolledOut = function(p2)
			local getShowInContextPersonalizedRecommendationsMarketplaceHome = p2.getShowInContextPersonalizedRecommendationsMarketplaceHome
			return getShowInContextPersonalizedRecommendationsMarketplaceHome ~= nil
				and getShowInContextPersonalizedRecommendationsMarketplaceHome()
		end
	},
	[module.SearchMarketplace] = {
		accountSettingsSurfaceKey = "Client_Search_Marketplace",
		isRolledOut = function(p2)
			local getShowInContextPersonalizedRecommendationsSearchMarketplace = p2.getShowInContextPersonalizedRecommendationsSearchMarketplace
			return getShowInContextPersonalizedRecommendationsSearchMarketplace ~= nil
				and getShowInContextPersonalizedRecommendationsSearchMarketplace()
		end
	},
	[module.AvatarCustomize] = {
		accountSettingsSurfaceKey = "Client_Avatar_Customize",
		isRolledOut = function(p2)
			local getShowInContextPersonalizedRecommendationsAvatarCustomize = p2.getShowInContextPersonalizedRecommendationsAvatarCustomize
			return getShowInContextPersonalizedRecommendationsAvatarCustomize ~= nil
				and getShowInContextPersonalizedRecommendationsAvatarCustomize()
		end
	}
}
