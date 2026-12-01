local module = require("@luauforge/bundled/imx")

local module2 = require("@luauforge/bundled/imy")

return module.createComputed(function(p2)
	return module2()
end)
