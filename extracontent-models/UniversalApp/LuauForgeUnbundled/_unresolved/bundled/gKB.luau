local url = require("@luauforge/bundled/gJv").Url
require("@luauforge/bundled/gJv")

function LUAUWEAVE_MODULE_GLOBALS_gKB_getCredentialsToInvalidateUrl(p2)
	return string.format(
		"%saccount-recovery-service/v1/get-credentials-to-invalidate?recoverySessionId=%s",
		url.APIS_URL,
		p2
	)
end

return function(callback, p2)
	return callback(LUAUWEAVE_MODULE_GLOBALS_gKB_getCredentialsToInvalidateUrl(p2), "GET")
end
