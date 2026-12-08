local getFIntAttributeJoinLinkFailureCounterThrottle = require("@luauforge/bundled/fYD").GetFIntAttributeJoinLinkFailureCounterThrottle
return {
	eventName = "attributeJoinLinkFailure",
	backends = { require("@luauforge/bundled/fYA").TelemetryBackends.Counter },
	throttlingPercentage = getFIntAttributeJoinLinkFailureCounterThrottle(),
	lastUpdated = { 24, 10, 21 },
	description = "Counter to track failed Attribute ID generation on Lua Apps."
}
