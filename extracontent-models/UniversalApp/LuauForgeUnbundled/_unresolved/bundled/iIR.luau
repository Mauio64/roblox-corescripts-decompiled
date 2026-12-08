require("@luauforge/bundled/eaM")

local module = require("@luauforge/bundled/fQU")

return function(p2): boolean
	return module.getEquippedToolId(p2) ~= nil
end
