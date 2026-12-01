local module = require("@luauforge/bundled/dHY")

local module2 = require("@luauforge/bundled/dHX")

return module.createReducer("", {
	[module2.name] = function(p2, p3)
		return p3.countryCode
	end
})
