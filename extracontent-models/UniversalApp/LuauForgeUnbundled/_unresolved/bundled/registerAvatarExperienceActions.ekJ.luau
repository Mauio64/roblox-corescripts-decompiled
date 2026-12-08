local fFlagSduiMarketplaceCatalogActions = require("@luauforge/bundled/ekK").FFlagSduiMarketplaceCatalogActions
local fFlagAXFavoritesManagerSdui = require("@luauforge/bundled/ekK").FFlagAXFavoritesManagerSdui
local fFlagAXItemDetailsSduiActions = require("@luauforge/bundled/ekL").FFlagAXItemDetailsSduiActions
local fFlagAXItemDetailsSduiFavorite = require("@luauforge/bundled/ekL").FFlagAXItemDetailsSduiFavorite
local fFlagAXItemDetailsSduiBodyActions = require("@luauforge/bundled/ekL").FFlagAXItemDetailsSduiBodyActions
local fFlagAXOwnMarketplaceTryOnAction = require("@luauforge/bundled/ekK").FFlagAXOwnMarketplaceTryOnAction
local fFlagAXSduiClaimEventItemAction = require("@luauforge/bundled/ekL").FFlagAXSduiClaimEventItemAction

local module = require("@luauforge/bundled/ekM")
local sduiActionType = module.SduiActionType
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry

local function registerAvatarExperienceActions()
	local v5 = {
		[sduiActionType.OpenMarketplaceCatalogFilters] = fFlagSduiMarketplaceCatalogActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ekN")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.SelectMarketplaceCatalogCategory] = fFlagSduiMarketplaceCatalogActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ekR")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.SelectMarketplaceCatalogSubcategory] = fFlagSduiMarketplaceCatalogActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ekU")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenMarketplaceCatalogSeeAll] = fFlagSduiMarketplaceCatalogActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ekV")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.SelectMarketplaceFavoritesCategory] = fFlagAXFavoritesManagerSdui and {
			lazyHandler = function()
				return require("@luauforge/bundled/ekW")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.SelectMarketplaceFavoritesSubcategory] = fFlagAXFavoritesManagerSdui and {
			lazyHandler = function()
				return require("@luauforge/bundled/ekZ")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemDetails] = fFlagAXItemDetailsSduiActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/ela")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenItemInfoRowPrompt] = fFlagAXItemDetailsSduiActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/elG")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.ToggleCatalogItemFavorite] = fFlagAXItemDetailsSduiFavorite and {
			lazyHandler = function()
				return require("@luauforge/bundled/elH")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemCreatorProfile] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/elK")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemOwnership] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/elU")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemExperiences] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/elV")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.PlayCatalogItemAttributionExperience] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/elW")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenCatalogItemResellers] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/elX")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.TryOnCatalogItem] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/elY")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.PurchaseCatalogItemFromStock] = fFlagAXItemDetailsSduiBodyActions and {
			lazyHandler = function()
				return require("@luauforge/bundled/elZ")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.OpenMarketplaceTryOn] = fFlagAXOwnMarketplaceTryOnAction and {
			lazyHandler = function()
				return require("@luauforge/bundled/ekS").getSduiOpenMarketplaceTryOnAction()
			end,
			skipUnifiedLogging = false
		} or nil,
		[sduiActionType.ClaimEventItem] = fFlagAXSduiClaimEventItemAction and {
			lazyHandler = function()
				return require("@luauforge/bundled/ema")
			end,
			skipUnifiedLogging = false
		} or nil
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerAvatarExperienceActions
