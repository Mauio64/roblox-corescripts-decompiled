local module = require("@luauforge/bundled/hRV")

local module2 = require("@luauforge/bundled/hSt")

local module3 = require("@luauforge/bundled/hSv")

local function PendingTransfersSheetContainer(p2)
	local v5 = module3(p2)
	return module.createElement(module2, v5)
end

return PendingTransfersSheetContainer
