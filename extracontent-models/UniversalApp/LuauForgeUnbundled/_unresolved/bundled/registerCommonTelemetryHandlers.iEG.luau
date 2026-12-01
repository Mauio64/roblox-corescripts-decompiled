local module = require("@luauforge/bundled/iEb")

local function registerCommonTelemetryHandlers()
	local module2 = require("@luauforge/bundled/iEd")
	module2.registerDiscoveryImpressions()
	require("@luauforge/bundled/iEB").registerPromptsImpressions()
	module2.registerDiscoveryActionTelemetryHandlers()

	local module3 = require("@luauforge/bundled/iEe")

	if module3.FFlagSduiCreateSocialTelemetryRegistries then
		module3.registerSocialImpressions()
		module3.registerSocialActionTelemetryHandlers()
	end

	if module.FFlagEnableBuyRobuxSdui then
		local module4 = require("@luauforge/bundled/iEE")
		module4.registerBuyRobuxSduiTelemetryHandlers()
		module4.registerBuyRobuxSduiImpressions()
	end
end

return registerCommonTelemetryHandlers
