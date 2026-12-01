local module = require("@luauforge/bundled/ejZ")
local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol")

local fireTelemetry = module.Analytics.FireEvent.fireTelemetry

require("@luauforge/bundled/fSg")
local module3 = require("@luauforge/bundled/fSi")

local v5 = fireTelemetry({ telemetryImpl = LoggingProtocol.default, eventList = module3 })

return function(p2, p3)
	if module3[p2] then
		v5(p2, p3)
	end
end
