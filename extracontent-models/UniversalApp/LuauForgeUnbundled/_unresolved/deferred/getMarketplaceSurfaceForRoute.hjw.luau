local avatarScreen = require("@luauforge/deferred/hjv").Enums.AvatarScreen
local module = require("@luauforge/deferred/hjs")

local function getMarketplaceSurfaceForRoute(p2)
	if p2 == avatarScreen.CatalogSearch then
		return module.SearchMarketplace
	end

	if p2 == avatarScreen.Catalog then
		return module.MarketplaceHome
	end

	return nil
end

return getMarketplaceSurfaceForRoute
