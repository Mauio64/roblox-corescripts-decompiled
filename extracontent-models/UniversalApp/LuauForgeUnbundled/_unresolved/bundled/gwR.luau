local getFIntAccountRecoverySecondsBetweenResends = require("@luauforge/bundled/gwS").GetFIntAccountRecoverySecondsBetweenResends
local module = require("@luauforge/bundled/gwT")

return {
	UnknownErrorKey = "Authentication.AccountRecovery.MessageUnknownError",
	SecondsBetweenResends = getFIntAccountRecoverySecondsBetweenResends(),
	VerificationCodeLength = 6,
	BackupCodeLength = 9,
	ContentMaxWidth = module()
}
