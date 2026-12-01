local TelemetryService = game:GetService("TelemetryService")

local module = require("@luauforge/bundled/gxb")

return {
	reportTwoStepVerificationChallengeIDIsNil = function()
		TelemetryService:LogCounter(module.TwoStepVerificationChallengeIDIsNilConfig)
	end
}
