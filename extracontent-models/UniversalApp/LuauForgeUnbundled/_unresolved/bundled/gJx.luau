local getFIntAccountRecoverySecondsBetweenResends = require("@luauforge/bundled/gJy").GetFIntAccountRecoverySecondsBetweenResends
local module = require("@luauforge/bundled/gJz")

return {
	UnknownErrorKey = "Authentication.AccountRecovery.MessageUnknownError",
	SecondsBetweenResends = getFIntAccountRecoverySecondsBetweenResends(),
	VerificationCodeLength = 6,
	BackupCodeLength = 9,
	ContentMaxWidth = module()
}
