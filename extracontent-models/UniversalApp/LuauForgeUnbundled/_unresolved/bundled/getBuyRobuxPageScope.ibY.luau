local appPage = require("@luauforge/bundled/ibk").AppPage
local module = require("@luauforge/bundled/ibZ")

local function getBuyRobuxPageScope()
	return module.getSduiClientPageScope(appPage.BuyRobux)
end

return getBuyRobuxPageScope
