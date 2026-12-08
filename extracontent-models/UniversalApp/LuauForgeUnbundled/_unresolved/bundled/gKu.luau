local url = require("@luauforge/bundled/gJv").Url
require("@luauforge/bundled/gJv")

function LUAUWEAVE_MODULE_GLOBALS_gKu_getCurrentTwoStepMethodUrl(p2)
	return string.format(
		"%saccount-recovery-service/v1/get-current-two-step-method?recoverySessionId=%s",
		url.APIS_URL,
		p2
	)
end

return function(callback, p2)
	return callback(LUAUWEAVE_MODULE_GLOBALS_gKu_getCurrentTwoStepMethodUrl(p2), "GET")
end
