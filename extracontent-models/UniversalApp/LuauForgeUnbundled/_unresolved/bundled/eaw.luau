local module = require("@luauforge/bundled/eax")
local module2 = require("@luauforge/bundled/eaz")

return {
	SduiAvatarExperienceRegister = require("@luauforge/bundled/eaC"),
	registerAvatarExperienceActions = require("@luauforge/bundled/eaD"),
	registerAvatarExperienceUiComponents = require("@luauforge/bundled/ebX"),
	MarketplaceCatalogSduiSelectionBridge = module,
	useCatalogSelectionReader = require("@luauforge/bundled/ecd"),
	Context = {
		SduiWidgetTTITileLatencyContext = require("@luauforge/bundled/ecN"),
		CatalogSelectionReaderContext = module2
	},
	System = {
		FavoritesActiveTabStore = require("@luauforge/bundled/eaR"),
		resolveFavoritesDefaultLeafId = require("@luauforge/bundled/eaS"),
		getFavoritesSelectedCameraCategoryInfo = require("@luauforge/bundled/ecT")
	}
}
