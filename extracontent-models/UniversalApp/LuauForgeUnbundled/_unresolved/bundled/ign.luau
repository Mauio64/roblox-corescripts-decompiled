local module = require("@luauforge/bundled/ezM")
local module2 = require("@luauforge/bundled/ezN")

return function(p2)
	return function(object)
		object:dispatch(module2(module.AgreeToPhoneNumberVerification, p2))
	end
end
