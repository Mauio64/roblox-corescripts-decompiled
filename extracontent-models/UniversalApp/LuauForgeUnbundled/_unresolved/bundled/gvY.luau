local HttpService = game:GetService("HttpService")
local url = require("@luauforge/bundled/gvU").Url

require("@luauforge/bundled/gvV")

function LUAUWEAVE_MODULE_GLOBALS_gvY_getStartAuthenticationByUserUrl()
	return string.format("%sv1/passkey/start-authentication-by-user", url.AUTH_URL)
end

return function(callback, p2)
	local jsonEncode = HttpService:JSONEncode(p2)
	return callback(LUAUWEAVE_MODULE_GLOBALS_gvY_getStartAuthenticationByUserUrl(), "POST", {
		postBody = jsonEncode
	})
end
