local module = require("@luauforge/deferred/fTz")
local module2 = require("@luauforge/deferred/fTB")
local cloudPlayTelemetry = require("@luauforge/deferred/fUx").CloudPlayTelemetry
local module3 = require("@luauforge/deferred/fUU")
require("@luauforge/deferred/fTU")

local module4 = require("@luauforge/deferred/fUW")

local module5 = require("@luauforge/deferred/fUX")

local function displayRestyleDisconnectDialog(object, callback, p2, p3, p4)
	local v5 = p2 and "restyle_time_ended" or "restyle_failed"
	cloudPlayTelemetry.logDisconnectDialogShown(p3, v5, p4)
	local displayDialog = module2.displayDialog

	local v7 = if module4 then object:Format(
		p2 and "Feature.CloudClient.Heading.RobloxRealityTimeEndedV2" or "Feature.CloudClient.Heading.RobloxRealityFailedV2",
		{ productName = module5 }
	) else object:Format(p2 and "Feature.CloudClient.Heading.RobloxRealityTimeEnded" or "Feature.CloudClient.Heading.RobloxRealityFailed")
	local v6 = {
		kind = "dialog",
		title = v7,
		body = object:Format("Feature.CloudClient.Description.RobloxRealityThanks"),
		secondaryActionText = object:Format("CoreScripts.InGameMenu.Leave"),
		onSecondaryActivated = function()
			cloudPlayTelemetry.logDisconnectDialogAction(p3, v5, "leave")
			callback()
		end,
		colorMode = 0
	}

	local v8 = if not module3() then module.Enums.ColorMode.Dark else nil
	v6.colorMode = v8
	displayDialog(v6)
end

return displayRestyleDisconnectDialog
