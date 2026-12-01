local module = require("@luauforge/bundled/fIS")

return function(callback)
	return callback(module.usermoderation.accessDetail(), "GET")
end
