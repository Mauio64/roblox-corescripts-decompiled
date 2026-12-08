local module = require("@luauforge/bundled/ibq")

local module2 = require("@luauforge/bundled/icw")

local module3 = require("@luauforge/bundled/icx")

local function PurchaseDisabledDialogContainer(p2)
	local v5 = module3(p2)
	return module.createElement(module2, v5)
end

return PurchaseDisabledDialogContainer
