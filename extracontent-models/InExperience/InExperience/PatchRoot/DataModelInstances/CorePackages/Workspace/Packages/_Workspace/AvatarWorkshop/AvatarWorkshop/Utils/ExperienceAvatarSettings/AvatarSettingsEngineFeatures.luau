local AvatarSettingsEngineFeatures = {}

function AvatarSettingsEngineFeatures.isPlaceAvatarRulesSupported()
	return game:GetEngineFeature("AvatarSettingsPlaceAvatarRules")
end

function AvatarSettingsEngineFeatures.isOverridesSchemaSupported()
	return game:GetEngineFeature("AvatarSettingsApiCleanup")
end

function AvatarSettingsEngineFeatures.isClothingOverrideRenamesSupported()
	return game:GetEngineFeature("AvatarSettingsClothingOverrideRenames")
end

return AvatarSettingsEngineFeatures
