local module = require("@luauforge/bundled/dGy")
local module2 = require("@luauforge/bundled/dIO")

return function(options, data)
	local v5 = options or {}

	if data.type == module2.name then
		v5 = module.Set(v5, data.userId, data.robux)
	end

	return v5
end
