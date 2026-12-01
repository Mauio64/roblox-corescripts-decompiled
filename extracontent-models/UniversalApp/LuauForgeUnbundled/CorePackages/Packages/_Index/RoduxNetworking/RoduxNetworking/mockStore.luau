local module = require("@luauforge/deferred/gUN")
local module2 = require("@luauforge/bundled/dZn")

return function()
	return function(object)
		object:dispatch(module2((module(object:getState()))))
	end
end
