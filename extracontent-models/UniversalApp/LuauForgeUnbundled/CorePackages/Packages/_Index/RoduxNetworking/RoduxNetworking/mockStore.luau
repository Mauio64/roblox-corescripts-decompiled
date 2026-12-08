local module = require("@luauforge/bundled/hcY")
local module2 = require("@luauforge/bundled/eju")

return function()
	return function(object)
		object:dispatch(module2((module(object:getState()))))
	end
end
