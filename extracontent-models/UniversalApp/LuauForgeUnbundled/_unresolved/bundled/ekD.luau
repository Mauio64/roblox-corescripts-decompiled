local module = require("@luauforge/bundled/ekE")
local module2 = require("@luauforge/bundled/ekG")

return {
	registerAvatarExperienceActions = require("@luauforge/bundled/ekJ"),
	registerAvatarExperienceUiComponents = require("@luauforge/bundled/emd"),
	MarketplaceCatalogSduiSelectionBridge = module,
	useCatalogSelectionReader = require("@luauforge/bundled/emj"),
	Context = {
		SduiWidgetTTITileLatencyContext = require("@luauforge/bundled/emU"),
		CatalogSelectionReaderContext = module2
	},
	System = {
		FavoritesActiveTabStore = require("@luauforge/bundled/ekX"),
		resolveFavoritesDefaultLeafId = require("@luauforge/bundled/ekY"),
		getFavoritesSelectedCameraCategoryInfo = require("@luauforge/bundled/ena")
	}
}
