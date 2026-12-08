local module = require("@luauforge/bundled/dJD")
local module2 = require("@luauforge/bundled/dLh")

return function(options, data)
	local v5 = options or {}
	assert(v5, "")

	if data.type == module2.name then
		v5 = module.Set(v5, data.universeId, data.socialLinks)
	end

	return v5
end
