local appPage = require("@luauforge/bundled/hRP").AppPage
local module = require("@luauforge/bundled/hSE")

local function getBuyRobuxPageScope()
	return module.getSduiClientPageScope(appPage.BuyRobux)
end

return getBuyRobuxPageScope
