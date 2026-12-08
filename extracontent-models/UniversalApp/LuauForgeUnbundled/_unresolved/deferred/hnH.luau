local module = require("@luauforge/bundled/ene")

return function(callback)
	return callback(string.format("%sv1/products", module.PREMIUM_FEATURES), "GET")
end
