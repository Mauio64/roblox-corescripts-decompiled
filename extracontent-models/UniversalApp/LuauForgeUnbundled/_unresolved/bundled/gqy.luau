local module = require("@luauforge/bundled/epD")

local module2 = require("@luauforge/bundled/epE")

return function()
	return function(object)
		if object:getState().CentralOverlay.OverlayType == module.AccountAuthenticationFailureOverlay then
			object:dispatch(module2())
		end
	end
end
