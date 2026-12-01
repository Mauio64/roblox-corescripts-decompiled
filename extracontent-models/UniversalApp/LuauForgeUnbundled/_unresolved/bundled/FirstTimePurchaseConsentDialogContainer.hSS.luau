local module = require("@luauforge/bundled/hRV")

local module2 = require("@luauforge/bundled/hST")
local module3 = require("@luauforge/bundled/hSW")

local function FirstTimePurchaseConsentDialogContainer(p2)
	local v5 = module3(p2)
	return module.createElement(module2, v5)
end

return FirstTimePurchaseConsentDialogContainer
