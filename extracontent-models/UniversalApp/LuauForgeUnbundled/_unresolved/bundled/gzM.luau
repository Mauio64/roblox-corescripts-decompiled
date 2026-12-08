local module = require("@luauforge/bundled/fOB")

return function(callback)
	return callback(module.usermoderation.moderationDetail(), "GET")
end
