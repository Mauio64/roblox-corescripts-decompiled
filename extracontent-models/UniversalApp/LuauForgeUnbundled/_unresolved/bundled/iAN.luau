require("@luauforge/bundled/dSj")

local module = require("@luauforge/bundled/fLm")

return function(p2): boolean
	return module.getEquippedToolId(p2) ~= nil
end
