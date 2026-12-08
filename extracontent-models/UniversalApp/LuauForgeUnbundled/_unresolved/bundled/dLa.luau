local module = require("@luauforge/bundled/dKZ")

local module2 = require("@luauforge/bundled/dKY")

return module.createReducer("", {
	[module2.name] = function(p2, p3)
		return p3.countryCode
	end
})
