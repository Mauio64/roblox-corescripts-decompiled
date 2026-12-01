local formFactor = require("@luauforge/bundled/dNM").Enums.FormFactor
local module = require("@luauforge/bundled/dRI")
local setTabBarVisibleFromChat = require("@luauforge/bundled/dGP").Thunks.SetTabBarVisibleFromChat

return function(p2, p3)
	return function(object)
		object:dispatch(module(p2, {
			onClose = function()
				if object:getState().FormFactor == formFactor.WIDE then
					object:dispatch(setTabBarVisibleFromChat(true))
				end
			end,
			referralSource = p3
		}))
	end
end
