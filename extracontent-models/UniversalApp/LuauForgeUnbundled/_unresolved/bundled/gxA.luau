local module = require("@luauforge/bundled/ezM")
local module2 = require("@luauforge/bundled/ezN")
local module3 = require("@luauforge/bundled/dPm")
local module4 = require("@luauforge/bundled/dZS")

return function(object, onActivated)
	object:dispatch(module4({
		{ name = module3.Landing }
	}))
	object:dispatch(module2(module.AccountAuthenticationFailureOverlay, {
		onActivated = onActivated
	}, {
		DisableBackButtonClose = true
	}))
end
