local module = require("@luauforge/bundled/hsa")
require("@luauforge/bundled/hrJ")

local marketplaceUnifiedAction = module.UnifiedEventLogEnums.MarketplaceUnifiedAction
local getUnifiedLoggingSurfaceForRoute = module.Utils.getUnifiedLoggingSurfaceForRoute

local function logClick(p2, p3)
	local v5 = {
		action = marketplaceUnifiedAction.UI_ELEMENT_CLICK,
		surface = getUnifiedLoggingSurfaceForRoute(p2),
		elementName = p3
	}

	module.sendUnifiedEventLog(v5)
end

return logClick
