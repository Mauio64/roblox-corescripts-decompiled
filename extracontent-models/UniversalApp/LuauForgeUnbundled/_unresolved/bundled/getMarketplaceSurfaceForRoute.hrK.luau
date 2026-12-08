local avatarScreen = require("@luauforge/bundled/hrJ").Enums.AvatarScreen
local module = require("@luauforge/bundled/hrG")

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
