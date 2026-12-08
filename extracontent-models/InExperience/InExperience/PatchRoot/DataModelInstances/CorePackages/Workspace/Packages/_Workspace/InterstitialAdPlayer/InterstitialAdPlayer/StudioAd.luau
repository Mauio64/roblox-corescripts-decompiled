local parent = script.Parent

require(parent.types)

return {
	createStudioAd = function(skipAfterSeconds: number)
		return {
			video = "StudioPrerollAdPlaceholder",
			creativeAssetId = "StudioPrerollAd",
			skipAfterSeconds = skipAfterSeconds,
			advertiserName = "Roblox Studio",
			trackingData = {
				encryptedAdTrackingData = "StudioPrerollAd",
				encryptionMetadata = "StudioPrerollAd"
			}
		}
	end
}
