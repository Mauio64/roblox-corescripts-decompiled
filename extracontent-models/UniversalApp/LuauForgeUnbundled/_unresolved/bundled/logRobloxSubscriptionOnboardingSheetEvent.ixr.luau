local module = require("@luauforge/bundled/ixp")

require("@luauforge/bundled/iwZ")
local module2 = require("@luauforge/bundled/ixo")
local module3 = require("@luauforge/bundled/ixl")
require("@luauforge/bundled/ixs")

local function logRobloxSubscriptionOnboardingSheetEvent(p2, p3, data)
	local v5 = { event_name = p2 }

	if p3 then
		v5.themeKey = p3.themeKey
		v5.frameAssetId = p3.frameAssetId
	end

	local v6 = module3.get().getOriginalLook(false) or p3

	if v6 then
		v5.originalThemeKey = v6.themeKey
		v5.originalFrameAssetId = v6.frameAssetId
	end

	if data then
		v5.exitReason = data.exitReason
		v5.showsThemes = data.showsThemes
		v5.showsFrames = data.showsFrames
	end

	module.default:logRobloxTelemetryEvent(
		module2.RobloxSubscriptionOnboardingSheetUiEvent,
		{ module.StandardizedFields.addSessionId },
		v5
	)
end

return logRobloxSubscriptionOnboardingSheetEvent
