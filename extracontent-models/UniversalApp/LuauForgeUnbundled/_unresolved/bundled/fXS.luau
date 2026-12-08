local module = require("@luauforge/bundled/euh")
local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol")

local fireTelemetry = module.Analytics.FireEvent.fireTelemetry

require("@luauforge/bundled/fXR")
local module3 = require("@luauforge/bundled/fXT")

local v5 = fireTelemetry({ telemetryImpl = LoggingProtocol.default, eventList = module3 })

return function(p2, p3)
	if module3[p2] then
		v5(p2, p3)
	end
end
