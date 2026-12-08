local module = require("@luauforge/bundled/ehk")

return function(object, p2)
	object:sendTelemetryEvent(p2, "catalogToAvatarButton", {
		feature = module.AnalyticsTag
	})
end
