local TelemetryService = game:GetService("TelemetryService")

local module = require("@luauforge/bundled/gJH")

return {
	reportTwoStepVerificationChallengeIDIsNil = function()
		TelemetryService:LogCounter(module.TwoStepVerificationChallengeIDIsNilConfig)
	end
}
