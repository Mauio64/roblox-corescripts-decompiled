local module = require("@luauforge/bundled/ene")
local module2 = require("@luauforge/bundled/fOB")

return function(callback)
	return callback(module2.new({
		base = module.USERS_URL,
		path = "users/authenticated/roles"
	})(), "GET")
end
