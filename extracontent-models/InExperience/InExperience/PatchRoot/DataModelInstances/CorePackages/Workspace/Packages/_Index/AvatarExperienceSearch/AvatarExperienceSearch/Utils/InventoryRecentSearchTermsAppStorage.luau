local createRecentSearchTermsStorage = require(script.Parent.createRecentSearchTermsStorage)

local engineFeature = game:GetEngineFeature("AXInventoryRecentSearchesStorageKey")

return createRecentSearchTermsStorage("AXInventoryRecentSearches", {
	useMemoryStorage = game:DefineFastFlag("AXInventoryRecentSearchesUseMemStorageDev", false) or not engineFeature
})
