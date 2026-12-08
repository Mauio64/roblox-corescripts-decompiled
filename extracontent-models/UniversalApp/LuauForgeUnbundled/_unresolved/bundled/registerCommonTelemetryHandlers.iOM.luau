local module = require("@luauforge/bundled/iMi")

local function registerCommonTelemetryHandlers()
	local module2 = require("@luauforge/bundled/iMk")
	module2.registerDiscoveryImpressions()
	require("@luauforge/bundled/iOG").registerPromptsImpressions()
	module2.registerDiscoveryActionTelemetryHandlers()

	local module3 = require("@luauforge/bundled/iMl")

	if module3.FFlagSduiCreateSocialTelemetryRegistries then
		module3.registerSocialImpressions()
		module3.registerSocialActionTelemetryHandlers()
	end

	if module.FFlagEnableBuyRobuxSdui then
		local module4 = require("@luauforge/bundled/iOK")
		module4.registerBuyRobuxSduiTelemetryHandlers()
		module4.registerBuyRobuxSduiImpressions()
	end
end

return registerCommonTelemetryHandlers
