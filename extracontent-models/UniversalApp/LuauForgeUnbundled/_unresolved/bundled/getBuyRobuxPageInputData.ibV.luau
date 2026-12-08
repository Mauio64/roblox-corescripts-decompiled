local appPage = require("@luauforge/bundled/ibk").AppPage
local getSduiApiStore = require("@luauforge/bundled/ibt").getSduiApiStore

local module = require("@luauforge/bundled/ibE")

local function getBuyRobuxPageInputData()
	return getSduiApiStore().getInputData(appPage.BuyRobux, module.PageEntryIdentifier)
end

return getBuyRobuxPageInputData
