local module = require("@luauforge/bundled/eqw")
local module2 = require("@luauforge/bundled/fMl")
local module3 = require("@luauforge/bundled/dXd")

return function()
	local v5 = module(module2)
	return function(p2)
		v5.sendCounter(module3.Counter.PREFIX .. p2)
	end
end
