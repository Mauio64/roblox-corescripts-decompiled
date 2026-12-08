local url = require("@luauforge/bundled/gJv").Url
require("@luauforge/bundled/gJv")

function LUAUWEAVE_MODULE_GLOBALS_gJw_getRequestRecoveryUrl()
	return string.format("%sphone-number-api/v1/phone-prefix-list", url.APIS_URL)
end

return function(callback)
	return callback(LUAUWEAVE_MODULE_GLOBALS_gJw_getRequestRecoveryUrl(), "GET")
end
