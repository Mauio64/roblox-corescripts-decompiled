local module = require("@luauforge/bundled/dGO")
local module2 = require("@luauforge/bundled/dXd")

return function(object, p2)
	module.isType(p2, "string", "moreMenuToCatalogButton event expects eventContext")

	object:sendTelemetryEvent(p2, "moreMenuToCatalogButton", {
		feature = module2.AnalyticsTag
	})
end
