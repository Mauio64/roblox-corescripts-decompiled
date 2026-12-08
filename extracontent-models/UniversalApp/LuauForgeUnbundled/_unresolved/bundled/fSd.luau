local module = require("@luauforge/bundled/dJT")
local module2 = require("@luauforge/bundled/ehk")

return function(object, p2, p3, p4)
	module.isType(p3, "string", "closeItemDetailPage event expects itemId")
	module.isType(p4, "string", "closeItemDetailPage event expects itemType")

	object:sendTelemetryEvent(p2, "swipeDownItemDetailPage", {
		feature = module2.AnalyticsTag,
		itemID = p3,
		itemType = p4
	})
end
