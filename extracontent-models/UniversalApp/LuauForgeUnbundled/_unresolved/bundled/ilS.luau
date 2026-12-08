local module = require("@luauforge/bundled/ezM")
local module2 = require("@luauforge/bundled/ezN")

return function(p2, p3)
	return function(object)
		object:dispatch(module2(module.ConfirmSignOut, { continueFunc = p2, theme = p3 }))
	end
end
