local LocalizationService = game:GetService("LocalizationService")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/Foundation")
local InExperienceLocales = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceLocales")
local TransientUIOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/TransientUIOverlay")
local CloudPlayTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/CloudPlayTelemetry")
local getCloudClientService = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/getCloudClientService")
local FFlagLuaAppCloudClientRobloxRealityNameParam = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/Flags/FFlagLuaAppCloudClientRobloxRealityNameParam")
local FStringLuaAppCloudClientRobloxRealityName = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/Flags/FStringLuaAppCloudClientRobloxRealityName")

local defineFastInt = game:DefineFastInt("CloudPlayUnsupportedFeatureSnackbarSeconds", 4)

local v5 = {
	Captures = "Feature.CloudClient.Label.CaptureUnavailableCloudPlay",
	SelfView = "Feature.CloudClient.Label.SelfViewUnavailableCloudPlay"
}

local v6 = {
	Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxReality",
	SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxReality"
}

local v7 = {
	Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxRealityV2",
	SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxRealityV2"
}

local v8 = { Captures = "capture", SelfView = "self_view" }

local function showUnsupportedFeatureSnackbar(p2)
	local v9 = getCloudClientService()
	local v10 = if v9 and v9.IsRobloxRealityEnvironment then v6 else v5

	local localization = InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)

	local displaySnackbar = TransientUIOverlay.displaySnackbar

	local v12 = if FFlagLuaAppCloudClientRobloxRealityNameParam and v10 == v6 then localization:Format(v7[p2], {
		productName = FStringLuaAppCloudClientRobloxRealityName
	}) else localization:Format(v10[p2])
	displaySnackbar(
		{
			kind = "snackbar",
			title = v12,
			icon = Foundation.Enums.IconName.TriangleExclamation
		},
		defineFastInt
	)

	CloudPlayTelemetry.logUnsupportedFeatureShown(v8[p2])
end

return showUnsupportedFeatureSnackbar
