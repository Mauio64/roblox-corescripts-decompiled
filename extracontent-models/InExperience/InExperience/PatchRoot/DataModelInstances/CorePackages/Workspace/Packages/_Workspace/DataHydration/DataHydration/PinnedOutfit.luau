local PinnedOutfitStoreTypes = require(script.PinnedOutfitStoreTypes)

return {
	createPinnedOutfitStore = require(script.createPinnedOutfitStore),
	fetchPinnedOutfit = require(script.fetchPinnedOutfit),
	getPinnedOutfitStore = require(script.getPinnedOutfitStore),
	pinOutfit = require(script.pinOutfit),
	unpinOutfit = require(script.unpinOutfit),
	PinnedOutfitStoreTypes = PinnedOutfitStoreTypes
}
