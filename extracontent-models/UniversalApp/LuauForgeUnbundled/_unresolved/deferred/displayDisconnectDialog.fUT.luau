local module = require("@luauforge/deferred/fTz")
local module2 = require("@luauforge/deferred/fTB")
local cloudPlayTelemetry = require("@luauforge/deferred/fUx").CloudPlayTelemetry
local module3 = require("@luauforge/deferred/fUU")
require("@luauforge/deferred/fTU")

local function displayDisconnectDialog(object, callback, callback2, p2, p3)
	cloudPlayTelemetry.logDisconnectDialogShown(p2, "cloud_play_failed", p3)
	local displayDialog = module2.displayDialog
	local v5 = {
		kind = "dialog",
		title = object:Format("Feature.CloudClient.Heading.CloudPlayStopped"),
		body = object:Format("Feature.CloudClient.Description.CloudPlayStopped"),
		primaryActionText = object:Format("Feature.ExperienceDetails.PlayButtonText.Play"),
		secondaryActionText = object:Format("CoreScripts.InGameMenu.Leave"),
		onPrimaryActivated = function()
			cloudPlayTelemetry.logDisconnectDialogAction(p2, "cloud_play_failed", "play")
			callback()
		end,
		onSecondaryActivated = function()
			cloudPlayTelemetry.logDisconnectDialogAction(p2, "cloud_play_failed", "leave")
			callback2()
		end,
		colorMode = 0
	}

	local v6 = if not module3() then module.Enums.ColorMode.Dark else nil
	v5.colorMode = v6
	displayDialog(v5)
end

return displayDisconnectDialog
