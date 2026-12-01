local fFlagSduiMarketplaceCatalogActions = require("@luauforge/bundled/eaE").FFlagSduiMarketplaceCatalogActions
local fFlagAXFavoritesManagerSdui = require("@luauforge/bundled/eaE").FFlagAXFavoritesManagerSdui
local fFlagAXItemDetailsSduiActions = require("@luauforge/bundled/eaF").FFlagAXItemDetailsSduiActions
local fFlagAXItemDetailsSduiFavorite = require("@luauforge/bundled/eaF").FFlagAXItemDetailsSduiFavorite
local fFlagAXItemDetailsSduiBodyActions = require("@luauforge/bundled/eaF").FFlagAXItemDetailsSduiBodyActions
local fFlagAXOwnMarketplaceTryOnAction = require("@luauforge/bundled/eaE").FFlagAXOwnMarketplaceTryOnAction
local fFlagAXSduiClaimEventItemAction = require("@luauforge/bundled/eaF").FFlagAXSduiClaimEventItemAction

local module = require("@luauforge/bundled/eaG")
local sduiActionType = module.SduiActionType
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry

local function registerAvatarExperienceActions()
	local v5 = {
		[sduiActionType.OpenMarketplaceCatalogFilters] = fFlagSduiMarketplaceCatalogActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/eaH")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.SelectMarketplaceCatalogCategory] = fFlagSduiMarketplaceCatalogActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/eaL")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.SelectMarketplaceCatalogSubcategory] = fFlagSduiMarketplaceCatalogActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/eaO")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenMarketplaceCatalogSeeAll] = fFlagSduiMarketplaceCatalogActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/eaP")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.SelectMarketplaceFavoritesCategory] = fFlagAXFavoritesManagerSdui and {
			lazyHandler = function()
				return require("@luauforge/bundled/eaQ")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.SelectMarketplaceFavoritesSubcategory] = fFlagAXFavoritesManagerSdui and {
			lazyHandler = function()
				return require("@luauforge/bundled/eaT")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemDetails] = fFlagAXItemDetailsSduiActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/eaU")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenItemInfoRowPrompt] = fFlagAXItemDetailsSduiActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebA")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.ToggleCatalogItemFavorite] = fFlagAXItemDetailsSduiFavorite and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebB")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemCreatorProfile] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebE")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemOwnership] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebO")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemExperiences] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebP")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.PlayCatalogItemAttributionExperience] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebQ")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemResellers] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebR")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.TryOnCatalogItem] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebS")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.PurchaseCatalogItemFromStock] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebT")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenMarketplaceTryOn] = fFlagAXOwnMarketplaceTryOnAction and {
			lazyHandler = function()
				return require("@luauforge/bundled/eaM").getSduiOpenMarketplaceTryOnAction()
			end,
			skipUnifiedLogging = false
		} or nil,
		[sduiActionType.ClaimEventItem] = fFlagAXSduiClaimEventItemAction and {
			lazyHandler = function()
				return require("@luauforge/bundled/ebU")
			end,
			skipUnifiedLogging = false
		} or nil
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerAvatarExperienceActions
