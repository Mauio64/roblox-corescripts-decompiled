local url = require("@luauforge/bundled/gwP").Url
require("@luauforge/bundled/gwP")

function LUAUFORGE_MODULE_GLOBALS_gwQ_getRequestRecoveryUrl()
	return string.format("%sphone-number-api/v1/phone-prefix-list", url.APIS_URL)
end

return function(callback)
	return callback(LUAUFORGE_MODULE_GLOBALS_gwQ_getRequestRecoveryUrl(), "GET")
end
