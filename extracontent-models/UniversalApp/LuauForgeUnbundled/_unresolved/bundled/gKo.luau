local HttpService = game:GetService("HttpService")
local url = require("@luauforge/bundled/gJv").Url
require("@luauforge/bundled/gJv")

require("@luauforge/bundled/gIZ")

function LUAUWEAVE_MODULE_GLOBALS_gKo_getSetEmailUrl()
	return string.format("%saccount-recovery-service/v1/set-email", url.APIS_URL)
end

return function(callback, p2)
	local jsonEncode = HttpService:JSONEncode(p2)
	return callback(LUAUWEAVE_MODULE_GLOBALS_gKo_getSetEmailUrl(), "POST", {
		postBody = jsonEncode
	})
end
