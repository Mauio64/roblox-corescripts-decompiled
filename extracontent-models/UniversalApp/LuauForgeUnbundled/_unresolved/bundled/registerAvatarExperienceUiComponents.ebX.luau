local module = require("@luauforge/bundled/eaG")
local getSduiComponentRegistry = module.getSduiComponentRegistry
local sduiComponentType = module.SduiComponentType

local fFlagSduiCatalogVirtualizedFeed = require("@luauforge/bundled/eaE").FFlagSduiCatalogVirtualizedFeed
local fFlagSduiCatalogCategoryMenu = require("@luauforge/bundled/eaE").FFlagSduiCatalogCategoryMenu
local fFlagSduiMarketplaceCatalogSortSupport = require("@luauforge/bundled/eaE").FFlagSduiMarketplaceCatalogSortSupport
local fFlagSduiCatalogItemGrid = require("@luauforge/bundled/eaE").FFlagSduiCatalogItemGrid
local fFlagAXFavoritesManagerSdui = require("@luauforge/bundled/eaE").FFlagAXFavoritesManagerSdui
local fFlagSduiItemMediaHeader = require("@luauforge/bundled/eaE").FFlagSduiItemMediaHeader
local fFlagSduiCatalogItemCard = require("@luauforge/bundled/eaE").FFlagSduiCatalogItemCard

local function registerAvatarExperienceUiComponents()
	local v5 = {
		[sduiComponentType.CatalogCategoryMenu] = fFlagSduiCatalogCategoryMenu and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ebY")
			end
		} or nil,
		[sduiComponentType.CatalogVirtualizedFeed] = fFlagSduiCatalogVirtualizedFeed and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ecB")
			end
		} or nil,
		[sduiComponentType.CatalogItemCard] = fFlagSduiCatalogItemCard and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ecF")
			end
		} or nil,
		[sduiComponentType.CatalogItemGroup] = fFlagSduiMarketplaceCatalogSortSupport and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ecI")
			end
		} or nil,
		[sduiComponentType.CatalogItemCarousel] = fFlagSduiMarketplaceCatalogSortSupport and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ecO")
			end
		} or nil,
		[sduiComponentType.CatalogItemGrid] = fFlagSduiCatalogItemGrid and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ecP")
			end
		} or nil,
		[sduiComponentType.ItemMediaHeader] = fFlagSduiItemMediaHeader and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ecQ")
			end
		} or nil,
		[sduiComponentType.MarketplaceFavoritesCategoryMenu] = fFlagAXFavoritesManagerSdui and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ecR")
			end
		} or nil
	}

	getSduiComponentRegistry().registerComponentDefinitions(v5)
end

return registerAvatarExperienceUiComponents
