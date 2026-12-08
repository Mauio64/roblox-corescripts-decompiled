local module = require("@luauforge/bundled/eAF")
local module2 = require("@luauforge/bundled/fRU")
local module3 = require("@luauforge/bundled/ehk")

return function()
	local v5 = module(module2)
	return function(p2)
		v5.sendCounter(module3.Counter.PREFIX .. p2)
	end
end
