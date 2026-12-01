return require("@luauforge/deferred/erp").Utils.ImpressionCacheImpl({
	appStorageKey = "FAEUpsellOnAfpImpressionsCount",
	dismissedValue = -1,
	isKeyAvailableInEngine = game:GetEngineFeature("RegisterFAEUpsellOnAfpImpressionsCountKey")
})
