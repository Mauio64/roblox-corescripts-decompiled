require("@luauforge/bundled/eaM")

local module = require("@luauforge/bundled/iIT")

local module2 = require("@luauforge/bundled/iIU")

return function(p2)
	if module(p2) then
		return true
	end

	return module2(p2)
end
