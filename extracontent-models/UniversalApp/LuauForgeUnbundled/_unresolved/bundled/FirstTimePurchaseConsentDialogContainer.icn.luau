local module = require("@luauforge/bundled/ibq")

local module2 = require("@luauforge/bundled/ico")
local module3 = require("@luauforge/bundled/icr")

local function FirstTimePurchaseConsentDialogContainer(p2)
	local v5 = module3(p2)
	return module.createElement(module2, v5)
end

return FirstTimePurchaseConsentDialogContainer
