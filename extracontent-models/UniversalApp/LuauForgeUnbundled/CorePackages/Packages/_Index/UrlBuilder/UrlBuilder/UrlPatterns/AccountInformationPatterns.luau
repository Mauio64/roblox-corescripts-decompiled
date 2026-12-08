local module = require("@luauforge/bundled/fOB")

return function(callback)
	return callback(module.fromString("accountinformation:phone")(), "GET")
end
