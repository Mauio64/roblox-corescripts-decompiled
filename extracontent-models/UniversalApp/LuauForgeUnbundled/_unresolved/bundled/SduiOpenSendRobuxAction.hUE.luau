require("@luauforge/bundled/hSE")

local module = require("@luauforge/bundled/hSj")
local module2 = require("@luauforge/bundled/hSD")

local function SduiOpenSendRobuxAction(p2, p3, p4)
	module2().set(module.PageScopeFieldSendRobuxSheetOpen, true)
end

return SduiOpenSendRobuxAction
