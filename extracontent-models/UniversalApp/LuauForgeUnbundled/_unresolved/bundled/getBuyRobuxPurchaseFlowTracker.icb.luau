local appPage = require("@luauforge/bundled/ibk").AppPage
local module = require("@luauforge/bundled/ibZ")

local module2 = require("@luauforge/bundled/icc")
require("@luauforge/bundled/ice")

local function getBuyRobuxPurchaseFlowTracker(p2)
	local dependencies = module.getSduiServiceDependenciesStore().getDependencies(appPage.BuyRobux)
	return module2.get(p2, dependencies and dependencies.eventIngest)
end

return getBuyRobuxPurchaseFlowTracker
