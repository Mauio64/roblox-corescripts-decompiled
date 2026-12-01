local module = require("@luauforge/bundled/epD")
local module2 = require("@luauforge/bundled/epE")
local module3 = require("@luauforge/bundled/dMt")
local module4 = require("@luauforge/bundled/dRK")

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
