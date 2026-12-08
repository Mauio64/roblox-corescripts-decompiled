local module = require("@luauforge/bundled/ekM")
local getSduiComponentRegistry = module.getSduiComponentRegistry
local sduiComponentType = module.SduiComponentType

local fFlagSduiCatalogVirtualizedFeed = require("@luauforge/bundled/ekK").FFlagSduiCatalogVirtualizedFeed
local fFlagSduiCatalogCategoryMenu = require("@luauforge/bundled/ekK").FFlagSduiCatalogCategoryMenu
local fFlagSduiMarketplaceCatalogSortSupport = require("@luauforge/bundled/ekK").FFlagSduiMarketplaceCatalogSortSupport
local fFlagSduiCatalogItemGrid = require("@luauforge/bundled/ekK").FFlagSduiCatalogItemGrid
local fFlagAXFavoritesManagerSdui = require("@luauforge/bundled/ekK").FFlagAXFavoritesManagerSdui
local fFlagSduiItemMediaHeader = require("@luauforge/bundled/ekK").FFlagSduiItemMediaHeader
local fFlagSduiCatalogItemCard = require("@luauforge/bundled/ekK").FFlagSduiCatalogItemCard

local function registerAvatarExperienceUiComponents()
	local v5 = {
		[sduiComponentType.CatalogCategoryMenu] = fFlagSduiCatalogCategoryMenu and {
			getLazyComponent = function()
				return require("@luauforge/bundled/eme")
			end
		} or nil,
		[sduiComponentType.CatalogVirtualizedFeed] = fFlagSduiCatalogVirtualizedFeed and {
			getLazyComponent = function()
				return require("@luauforge/bundled/emI")
			end
		} or nil,
		[sduiComponentType.CatalogItemCard] = fFlagSduiCatalogItemCard and {
			getLazyComponent = function()
				return require("@luauforge/bundled/emM")
			end
		} or nil,
		[sduiComponentType.CatalogItemGroup] = fFlagSduiMarketplaceCatalogSortSupport and {
			getLazyComponent = function()
				return require("@luauforge/bundled/emP")
			end
		} or nil,
		[sduiComponentType.CatalogItemCarousel] = fFlagSduiMarketplaceCatalogSortSupport and {
			getLazyComponent = function()
				return require("@luauforge/bundled/emV")
			end
		} or nil,
		[sduiComponentType.CatalogItemGrid] = fFlagSduiCatalogItemGrid and {
			getLazyComponent = function()
				return require("@luauforge/bundled/emW")
			end
		} or nil,
		[sduiComponentType.ItemMediaHeader] = fFlagSduiItemMediaHeader and {
			getLazyComponent = function()
				return require("@luauforge/bundled/emX")
			end
		} or nil,
		[sduiComponentType.MarketplaceFavoritesCategoryMenu] = fFlagAXFavoritesManagerSdui and {
			getLazyComponent = function()
				return require("@luauforge/bundled/emY")
			end
		} or nil
	}

	getSduiComponentRegistry().registerComponentDefinitions(v5)
end

return registerAvatarExperienceUiComponents
