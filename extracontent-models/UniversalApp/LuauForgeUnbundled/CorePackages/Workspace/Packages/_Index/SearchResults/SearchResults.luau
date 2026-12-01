return {
	isInContextRecommendationsEnabled = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/isInContextRecommendationsEnabled"),
	SduiSearchResultsPage = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/SduiSearchResultsPage"),
	navigateToSearchResults = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/navigateToSearchResults"),
	getSearchResultsPageConfigKey = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/getSearchResultsPageConfigKey"),
	prewarmSearchResultsTemplates = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/prewarmSearchResultsTemplates"),
	createSearchResultsVideoAutoplayWinnerLine = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/createSearchResultsVideoAutoplayWinnerLine"),
	SduiSearchAutocomplete = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/SduiSearchAutocomplete"),
	fetchSearchAutocompleteIfNeeded = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/fetchSearchAutocompleteIfNeeded"),
	SearchAutocompleteInputDataIdentifier = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/SearchAutocompleteInputDataIdentifier"),
	getClickedSuggestion = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/getClickedSuggestion"),
	getSearchAutocompleteConfigKey = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/getSearchAutocompleteConfigKey"),
	createSearchAutocompleteRequestContext = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/createSearchAutocompleteRequestContext"),
	prewarmSearchAutocompleteTemplates = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/prewarmSearchAutocompleteTemplates"),
	toLegacyAutocompleteSuggestion = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/toLegacyAutocompleteSuggestion"),
	searchGuidedPillRequest = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/GuidedPill/searchGuidedPillRequest")
}
