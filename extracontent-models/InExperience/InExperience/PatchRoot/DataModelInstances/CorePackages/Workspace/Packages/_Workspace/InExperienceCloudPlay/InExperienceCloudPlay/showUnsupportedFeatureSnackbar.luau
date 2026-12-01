local LocalizationService = game:GetService("LocalizationService")

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local parent = InExperienceCloudPlay.Parent

local Foundation = require(parent.Foundation)
local InExperienceLocales = require(parent.InExperienceLocales)
local TransientUIOverlay = require(parent.TransientUIOverlay)
local CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)
local FFlagLuaAppCloudClientRobloxRealityNameParam = require(InExperienceCloudPlay.Flags.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityName = require(InExperienceCloudPlay.Flags.FStringLuaAppCloudClientRobloxRealityName)

local defineFastInt = game:DefineFastInt("CloudPlayUnsupportedFeatureSnackbarSeconds", 4)

local v = {
	Captures = "Feature.CloudClient.Label.CaptureUnavailableCloudPlay",
	SelfView = "Feature.CloudClient.Label.SelfViewUnavailableCloudPlay"
}

local v2 = {
	Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxReality",
	SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxReality"
}

local v3 = {
	Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxRealityV2",
	SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxRealityV2"
}

local v4 = { Captures = "capture", SelfView = "self_view" }

local function showUnsupportedFeatureSnackbar(p: string)
	local cloudClientService = getCloudClientService()
	local v5

	if cloudClientService and cloudClientService.IsRobloxRealityEnvironment then
		v5 = v2
	else
		v5 = v
	end

	local localization = InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)

	local displaySnackbar = TransientUIOverlay.displaySnackbar
	local title

	if FFlagLuaAppCloudClientRobloxRealityNameParam and v5 == v2 then
		title = localization:Format(v3[p], {
			productName = FStringLuaAppCloudClientRobloxRealityName
		})
	else
		title = localization:Format(v5[p])
	end

	displaySnackbar(
		{ kind = "snackbar", title = title, icon = Foundation.Enums.IconName.TriangleExclamation },
		defineFastInt
	)

	CloudPlayTelemetry.logUnsupportedFeatureShown(v4[p])
end

return showUnsupportedFeatureSnackbar
