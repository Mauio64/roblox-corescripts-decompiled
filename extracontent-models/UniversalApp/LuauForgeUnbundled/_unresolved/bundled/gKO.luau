local HttpService = game:GetService("HttpService")
local url = require("@luauforge/bundled/gJv").Url
require("@luauforge/bundled/gJv")

require("@luauforge/bundled/gIZ")

function LUAUWEAVE_MODULE_GLOBALS_gKO_getResendCodeUrl()
	return string.format("%saccount-recovery-service/v1/resend-code", url.APIS_URL)
end

return function(callback, p2)
	local jsonEncode = HttpService:JSONEncode(p2)
	return callback(LUAUWEAVE_MODULE_GLOBALS_gKO_getResendCodeUrl(), "POST", {
		postBody = jsonEncode
	})
end
