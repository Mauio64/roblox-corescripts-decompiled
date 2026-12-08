local module = require("@luauforge/bundled/iwr")

local module2 = require("@luauforge/bundled/iws")

return module.createComputed(function(p2)
	return module2()
end)
