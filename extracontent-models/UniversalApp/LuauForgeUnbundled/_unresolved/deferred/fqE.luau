local module = require("@luauforge/deferred/fqF")
local module2 = require("@luauforge/deferred/fqD")

local defineFastInt = game:DefineFastInt("SchoolsAnalyticsThrottlingThousandths", 10000)

return module2.Telemetry.createEmitter({
	telemetryImpl = module.default,
	defaultTelemetryConfig = { throttlingThousandths = defineFastInt, links = "" },
	getSharedInfo = function()
		return {}
	end
})
