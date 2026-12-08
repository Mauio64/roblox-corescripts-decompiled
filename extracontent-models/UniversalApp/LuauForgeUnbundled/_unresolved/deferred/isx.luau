local module = require("@luauforge/bundled/ene")

return function(callback)
	return callback(
		module.APIS_URL .. "identity-verification-service/v1/vietnam/start-verification-form",
		"GET"
	)
end
