local module = require("@luauforge/bundled/ene")

return function(callback)
	return callback(string.format("%sv1/account/pin", module.AUTH_URL), "GET")
end
