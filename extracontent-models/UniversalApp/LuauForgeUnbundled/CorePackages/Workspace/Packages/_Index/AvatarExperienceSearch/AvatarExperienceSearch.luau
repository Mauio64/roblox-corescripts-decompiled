return {
	Api = { autocompleteUnifiedSuggest = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Api/AutocompleteUnifiedSuggest/autocompleteUnifiedSuggest") },
	Components = {
		SearchBar = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/SearchBar"),
		SearchViewExposureLogger = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/SearchViewExposureLogger")
	},
	Features = {
		SearchLandingPage = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/SearchLandingPage/SearchLandingPage"),
		useSearchLandingPageProps = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/SearchLandingPage/useSearchLandingPageProps"),
		InventorySearchLandingPage = {
			View = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/InventorySearchLandingPage/InventorySearchLandingPageView"),
			useViewModel = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/InventorySearchLandingPage/useInventorySearchLandingPageViewModel")
		}
	},
	Utils = {
		RecentSearchTermsAppStorage = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/RecentSearchTermsAppStorage"),
		RecentlyViewedSearchItemsAppStorage = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/RecentlyViewedSearchItemsAppStorage"),
		normalizeKeyword = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/normalizeKeyword"),
		getAutocompleteQueryKey = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/getAutocompleteQueryKey")
	},
	Enums = {
		Counter = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Enums/Counter"),
		Stat = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Enums/Stat"),
		SearchLandingPageWidgetEnum = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Enums/SearchLandingPageWidgetEnum")
	},
	Flags = { GetFFlagAXRecentlyViewedCounters = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Flags/GetFFlagAXRecentlyViewedCounters") }
}
