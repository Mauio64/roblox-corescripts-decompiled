local url = require("@luauforge/bundled/gvU").Url

function LUAUWEAVE_MODULE_GLOBALS_gwa_getStartAuthenticationUrl()
	return string.format("%sv1/passkey/StartAuthentication", url.AUTH_URL)
end

return function(callback)
	return callback(LUAUWEAVE_MODULE_GLOBALS_gwa_getStartAuthenticationUrl(), "POST")
end
