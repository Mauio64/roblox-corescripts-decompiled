local url = require("@luauforge/bundled/goU").Url

function LUAUFORGE_MODULE_GLOBALS_gpa_getStartAuthenticationUrl()
	return string.format("%sv1/passkey/StartAuthentication", url.AUTH_URL)
end

return function(callback)
	return callback(LUAUFORGE_MODULE_GLOBALS_gpa_getStartAuthenticationUrl(), "POST")
end
