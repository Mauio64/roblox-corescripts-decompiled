local module = require("@luauforge/bundled/ene")

return function(callback)
	return callback(("%s/v1/user/currency"):format(module.ECONOMY_URL), "GET")
end
