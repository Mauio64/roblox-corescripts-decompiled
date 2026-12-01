local module = require("@luauforge/bundled/ecW")
local module2 = require("@luauforge/bundled/fIS")

return function(callback)
	return callback(module2.new({
		base = module.USERS_URL,
		path = "users/authenticated/roles"
	})(), "GET")
end
