require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/createCloudClientOffer")

local FIntLuaAppCloudClientRobloxRealityDemoMinutes = require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/Flags/FIntLuaAppCloudClientRobloxRealityDemoMinutes")

local FStringLuaAppCloudClientRobloxRealityName = require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/Flags/FStringLuaAppCloudClientRobloxRealityName")

return {
	RobloxReality = {
		title = {
			"Feature.CloudClient.Heading.RobloxRealityOffer",
			productName = FStringLuaAppCloudClientRobloxRealityName
		},
		body = {
			"Feature.CloudClient.Description.RobloxRealityOffer",
			productName = FStringLuaAppCloudClientRobloxRealityName
		},
		features = {
			{
				"Feature.CloudClient.Label.RobloxRealityDemoLength",
				minutes = FIntLuaAppCloudClientRobloxRealityDemoMinutes
			},
			"Feature.CloudClient.Label.RobloxRealityGraphics",
			"Feature.CloudClient.Label.RobloxRealityPlusOnly"
		},
		accept = {
			"Feature.CloudClient.Action.TryRobloxReality",
			productName = FStringLuaAppCloudClientRobloxRealityName
		},
		decline = {
			"Feature.CloudClient.Action.PlayWithoutRobloxReality",
			productName = FStringLuaAppCloudClientRobloxRealityName
		}
	},
	CloudPlay = {
		title = "Feature.CloudClient.Heading.CloudPlayOffer",
		body = "Feature.CloudClient.Description.CloudPlayOffer",
		features = {},
		accept = "Feature.ExperienceDetails.PlayButtonText.Play",
		decline = "Feature.CloudClient.Action.PlayWithoutCloudPlay"
	}
}
