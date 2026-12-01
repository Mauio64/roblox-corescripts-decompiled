return {
	Api = { autocompleteUnifiedSuggest = require("@luauforge/bundled/fGq") },
	Components = {
		SearchBar = require("@luauforge/bundled/fGv"),
		SearchViewExposureLogger = require("@luauforge/bundled/fGF")
	},
	Features = {
		SearchLandingPage = require("@luauforge/bundled/fGI"),
		useSearchLandingPageProps = require("@luauforge/bundled/fHv")
	},
	Utils = {
		RecentSearchTermsAppStorage = require("@luauforge/bundled/fHz"),
		RecentlyViewedSearchItemsAppStorage = require("@luauforge/bundled/fHe"),
		normalizeKeyword = require("@luauforge/bundled/fHy"),
		getAutocompleteQueryKey = require("@luauforge/bundled/fHA")
	},
	Enums = {
		Counter = require("@luauforge/bundled/fHd"),
		Stat = require("@luauforge/bundled/fHD"),
		SearchLandingPageWidgetEnum = require("@luauforge/bundled/fHa")
	},
	Flags = { GetFFlagAXRecentlyViewedCounters = require("@luauforge/bundled/fHG") }
}
