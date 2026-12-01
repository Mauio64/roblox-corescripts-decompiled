require("@luauforge/bundled/dSj")

local module = require("@luauforge/bundled/iAP")

local module2 = require("@luauforge/bundled/iAQ")

return function(p2)
	if module(p2) then
		return true
	end

	return module2(p2)
end
