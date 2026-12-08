local module = require("@luauforge/bundled/dJI")
local module2 = require("@luauforge/bundled/dPe")
local module3 = require("@luauforge/bundled/fRr")
local module4 = require("@luauforge/bundled/fRt")

return function(p2)
	return function(object)
		local v6 = module4[module3(p2)]

		object:dispatch(module2({
			toastType = module.PurchaseMessage,
			toastMessage = v6
		}))
	end
end
