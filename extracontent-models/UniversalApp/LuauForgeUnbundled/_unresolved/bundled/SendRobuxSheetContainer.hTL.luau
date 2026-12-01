local module = require("@luauforge/bundled/hRV")

local module2 = require("@luauforge/bundled/hTM")
local module3 = require("@luauforge/bundled/hTO")

local function SendRobuxSheetContainer(p2)
	local v5 = module3(p2)
	return module.createElement(module2, v5)
end

return SendRobuxSheetContainer
