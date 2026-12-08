local module = require("@luauforge/bundled/hnd")

local function logPlusReferralCounter(p2)
	module.default:logRobloxTelemetryCounter(p2, 1)
end

return logPlusReferralCounter
