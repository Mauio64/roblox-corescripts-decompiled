local HttpService = game:GetService("HttpService")
local url = require("@luauforge/bundled/gwP").Url
require("@luauforge/bundled/gwP")

require("@luauforge/bundled/gwt")

function LUAUFORGE_MODULE_GLOBALS_gwZ_getResetPasswordUrl()
	return string.format("%sv2/passwords/reset", url.AUTH_URL)
end

return function(callback, p2)
	local jsonEncode = HttpService:JSONEncode(p2)
	return callback(LUAUFORGE_MODULE_GLOBALS_gwZ_getResetPasswordUrl(), "POST", {
		postBody = jsonEncode
	})
end
