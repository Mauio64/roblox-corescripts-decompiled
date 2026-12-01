local module = require("@luauforge/bundled/dGD")
local module2 = require("@luauforge/bundled/dMl")
local module3 = require("@luauforge/deferred/fLJ")
local module4 = require("@luauforge/deferred/fLL")

return function(p2)
	return function(object)
		local v6 = module4[module3(p2)]

		object:dispatch(module2({
			toastType = module.PurchaseMessage,
			toastMessage = v6
		}))
	end
end
