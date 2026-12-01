local module = require("@luauforge/deferred/hjs")
local module2 = require("@luauforge/deferred/hjt")

return {
	EntryPointSurface = module,
	useIsEntryPointVisible = require("@luauforge/deferred/hjy"),
	useVisibleEntryPointSurface = require("@luauforge/deferred/hjx"),
	getMarketplaceSurfaceForRoute = require("@luauforge/deferred/hjw"),
	usePersonalizedRecommendationsFiltersSettings = module2,
	useShowFilterButtonForPersonalizedRecommendations = require("@luauforge/deferred/hjD"),
	PersonalizedRecommendationsHeader = require("@luauforge/deferred/hjG"),
	PersonalizedRecommendationsMenu = require("@luauforge/deferred/hjI"),
	PersonalizedRecommendationsSettingsRow = require("@luauforge/deferred/hjW")
}
