local createRecentSearchTermsStorage = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/createRecentSearchTermsStorage")

local engineFeature = game:GetEngineFeature("AXInventoryRecentSearchesStorageKey")

return createRecentSearchTermsStorage("AXInventoryRecentSearches", {
	useMemoryStorage = game:DefineFastFlag("AXInventoryRecentSearchesUseMemStorageDev", false) or not engineFeature
})
