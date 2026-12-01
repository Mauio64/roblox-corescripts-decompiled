local module = require("@luauforge/bundled/fIS")

return function(callback)
	return callback(module.fromString("accountinformation:phone")(), "GET")
end
